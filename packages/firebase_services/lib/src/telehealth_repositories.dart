import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_models/shared_models.dart';

import 'firebase_bootstrapper.dart';
import 'firebase_options.dart';

final firebaseBootstrapperProvider = Provider<FirebaseBootstrapper>(
  (ref) => const TelehealthFirebaseBootstrapper(),
);

final firebaseInitializedProvider = FutureProvider<bool>((ref) {
  return ref.watch(firebaseBootstrapperProvider).initialize();
});

final firebaseCollectionsProvider = Provider<FirebaseCollectionNames>(
  (ref) => const FirebaseCollectionNames(),
);

bool get _firebaseReady {
  return TelehealthFirebaseOptions.isConfigured && Firebase.apps.isNotEmpty;
}

final authRepositoryProvider = Provider<TelehealthAuthRepository>((ref) {
  if (_firebaseReady) {
    return FirebaseTelehealthAuthRepository(
      firebase_auth.FirebaseAuth.instance,
      FirebaseFirestore.instance,
      ref.watch(firebaseCollectionsProvider),
    );
  }
  return LocalTelehealthStore.instance;
});

final doctorRepositoryProvider = Provider<DoctorRepository>((ref) {
  if (_firebaseReady) {
    return FirebaseDoctorRepository(
      FirebaseFirestore.instance,
      ref.watch(firebaseCollectionsProvider),
    );
  }
  return LocalTelehealthStore.instance;
});

final appointmentRepositoryProvider = Provider<AppointmentRepository>((ref) {
  if (_firebaseReady) {
    return FirebaseAppointmentRepository(
      FirebaseFirestore.instance,
      ref.watch(firebaseCollectionsProvider),
    );
  }
  return LocalTelehealthStore.instance;
});

final adminRepositoryProvider = Provider<AdminRepository>((ref) {
  if (_firebaseReady) {
    return FirebaseAdminRepository(
      FirebaseFirestore.instance,
      ref.watch(firebaseCollectionsProvider),
    );
  }
  return LocalTelehealthStore.instance;
});

abstract interface class TelehealthAuthRepository {
  Stream<AppUser?> authStateChanges();
  Future<AppUser> register({
    required String email,
    required String password,
    required String displayName,
    required UserRole role,
  });
  Future<AppUser> signIn({required String email, required String password});
  Future<void> signOut();
  Future<void> savePatientProfile(PatientProfile profile);
  Future<void> saveDoctorProfile(Doctor doctor);
}

abstract interface class DoctorRepository {
  Stream<List<Doctor>> watchDoctors({bool onlyVerified = true});
  Stream<List<Doctor>> watchPendingDoctors();
  Future<void> saveDoctorProfile(Doctor doctor);
  Future<void> updateDoctorVerification({
    required String doctorId,
    required VerificationStatus status,
  });
}

abstract interface class AppointmentRepository {
  Stream<List<Appointment>> watchPatientAppointments(String patientId);
  Stream<List<Appointment>> watchDoctorAppointments(String doctorId);
  Stream<List<Appointment>> watchAllAppointments();
  Future<Appointment> bookAppointment(Appointment appointment);
  Future<void> updateAppointmentStatus({
    required String appointmentId,
    required AppointmentStatus status,
  });
}

abstract interface class AdminRepository {
  Stream<AnalyticsSummary> watchAnalytics();
  Stream<List<AppUser>> watchUsers();
  Stream<List<Doctor>> watchPendingDoctors();
}

class FirebaseTelehealthAuthRepository implements TelehealthAuthRepository {
  FirebaseTelehealthAuthRepository(this._auth, this._db, this._collections);

  final firebase_auth.FirebaseAuth _auth;
  final FirebaseFirestore _db;
  final FirebaseCollectionNames _collections;

  @override
  Stream<AppUser?> authStateChanges() {
    return _auth.authStateChanges().asyncMap((user) async {
      if (user == null) return null;
      final snap = await _db.collection(_collections.users).doc(user.uid).get();
      final data = snap.data();
      if (data == null) return null;
      return AppUser.fromMap(data, id: snap.id);
    });
  }

  @override
  Future<AppUser> register({
    required String email,
    required String password,
    required String displayName,
    required UserRole role,
  }) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    final uid = credential.user!.uid;
    final user = AppUser(
      id: uid,
      email: email,
      displayName: displayName,
      role: role,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    await _db.collection(_collections.users).doc(uid).set({
      ...user.toMap(),
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
    return user;
  }

  @override
  Future<AppUser> signIn({
    required String email,
    required String password,
  }) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    final snap = await _db
        .collection(_collections.users)
        .doc(credential.user!.uid)
        .get();
    return AppUser.fromMap(snap.data() ?? const {}, id: snap.id);
  }

  @override
  Future<void> signOut() => _auth.signOut();

  @override
  Future<void> savePatientProfile(PatientProfile profile) {
    return _db.collection(_collections.patients).doc(profile.userId).set({
      ...profile.toMap(),
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  @override
  Future<void> saveDoctorProfile(Doctor doctor) {
    return _db.collection(_collections.doctors).doc(doctor.userId).set({
      ...doctor.toMap(),
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }
}

class FirebaseDoctorRepository implements DoctorRepository {
  FirebaseDoctorRepository(this._db, this._collections);

  final FirebaseFirestore _db;
  final FirebaseCollectionNames _collections;

  @override
  Stream<List<Doctor>> watchDoctors({bool onlyVerified = true}) {
    Query<Map<String, dynamic>> query = _db.collection(_collections.doctors);
    if (onlyVerified) {
      query = query
          .where(
            'verificationStatus',
            isEqualTo: VerificationStatus.approved.name,
          )
          .where('available', isEqualTo: true);
    }
    return query.snapshots().map(
      (snap) => snap.docs
          .map((doc) => Doctor.fromMap(doc.data(), id: doc.id))
          .toList(),
    );
  }

  @override
  Stream<List<Doctor>> watchPendingDoctors() {
    return _db
        .collection(_collections.doctors)
        .where('verificationStatus', isEqualTo: VerificationStatus.pending.name)
        .snapshots()
        .map(
          (snap) => snap.docs
              .map((doc) => Doctor.fromMap(doc.data(), id: doc.id))
              .toList(),
        );
  }

  @override
  Future<void> saveDoctorProfile(Doctor doctor) {
    return _db.collection(_collections.doctors).doc(doctor.userId).set({
      ...doctor.toMap(),
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  @override
  Future<void> updateDoctorVerification({
    required String doctorId,
    required VerificationStatus status,
  }) {
    return _db.collection(_collections.doctors).doc(doctorId).set({
      'verificationStatus': status.name,
      'verified': status == VerificationStatus.approved,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }
}

class FirebaseAppointmentRepository implements AppointmentRepository {
  FirebaseAppointmentRepository(this._db, this._collections);

  final FirebaseFirestore _db;
  final FirebaseCollectionNames _collections;

  @override
  Stream<List<Appointment>> watchPatientAppointments(String patientId) {
    return _db
        .collection(_collections.appointments)
        .where('patientId', isEqualTo: patientId)
        .orderBy('slotStart', descending: true)
        .snapshots()
        .map(_appointmentsFromSnapshot);
  }

  @override
  Stream<List<Appointment>> watchDoctorAppointments(String doctorId) {
    return _db
        .collection(_collections.appointments)
        .where('doctorId', isEqualTo: doctorId)
        .orderBy('slotStart', descending: true)
        .snapshots()
        .map(_appointmentsFromSnapshot);
  }

  @override
  Stream<List<Appointment>> watchAllAppointments() {
    return _db
        .collection(_collections.appointments)
        .orderBy('slotStart', descending: true)
        .snapshots()
        .map(_appointmentsFromSnapshot);
  }

  @override
  Future<Appointment> bookAppointment(Appointment appointment) async {
    final doc = _db.collection(_collections.appointments).doc();
    final saved = Appointment(
      id: doc.id,
      patientId: appointment.patientId,
      doctorId: appointment.doctorId,
      doctorName: appointment.doctorName,
      patientName: appointment.patientName,
      slotStart: appointment.slotStart,
      type: appointment.type,
      status: appointment.status,
      fee: appointment.fee,
      symptomsNote: appointment.symptomsNote,
      queueToken: appointment.queueToken,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    await doc.set({
      ...saved.toMap(),
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
    return saved;
  }

  @override
  Future<void> updateAppointmentStatus({
    required String appointmentId,
    required AppointmentStatus status,
  }) {
    return _db.collection(_collections.appointments).doc(appointmentId).set({
      'status': status.name,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  List<Appointment> _appointmentsFromSnapshot(
    QuerySnapshot<Map<String, dynamic>> snap,
  ) {
    return snap.docs
        .map((doc) => Appointment.fromMap(doc.data(), id: doc.id))
        .toList();
  }
}

class FirebaseAdminRepository implements AdminRepository {
  FirebaseAdminRepository(this._db, this._collections);

  final FirebaseFirestore _db;
  final FirebaseCollectionNames _collections;

  @override
  Stream<AnalyticsSummary> watchAnalytics() {
    return _db
        .collection(_collections.analytics)
        .doc('summary')
        .snapshots()
        .map((snap) => AnalyticsSummary.fromMap(snap.data() ?? const {}));
  }

  @override
  Stream<List<AppUser>> watchUsers() {
    return _db
        .collection(_collections.users)
        .snapshots()
        .map(
          (snap) => snap.docs
              .map((doc) => AppUser.fromMap(doc.data(), id: doc.id))
              .toList(),
        );
  }

  @override
  Stream<List<Doctor>> watchPendingDoctors() {
    return FirebaseDoctorRepository(_db, _collections).watchPendingDoctors();
  }
}

class LocalTelehealthStore
    implements
        TelehealthAuthRepository,
        DoctorRepository,
        AppointmentRepository,
        AdminRepository {
  LocalTelehealthStore._();

  static final LocalTelehealthStore instance = LocalTelehealthStore._();

  final _auth = StreamController<AppUser?>.broadcast();
  final _doctors = StreamController<List<Doctor>>.broadcast();
  final _appointments = StreamController<List<Appointment>>.broadcast();
  final _users = StreamController<List<AppUser>>.broadcast();

  AppUser? _currentUser;
  List<Doctor> _doctorState = seedDoctorsForLocalMode();
  List<Appointment> _appointmentState = [];
  List<AppUser> _userState = [];

  @override
  Stream<AppUser?> authStateChanges() async* {
    yield _currentUser;
    yield* _auth.stream;
  }

  @override
  Future<AppUser> register({
    required String email,
    required String password,
    required String displayName,
    required UserRole role,
  }) async {
    final user = AppUser(
      id: 'local_${DateTime.now().microsecondsSinceEpoch}',
      email: email,
      displayName: displayName,
      role: role,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    _currentUser = user;
    _userState = [..._userState, user];
    _auth.add(user);
    _users.add(_userState);
    return user;
  }

  @override
  Future<AppUser> signIn({
    required String email,
    required String password,
  }) async {
    final role = email.contains('doctor')
        ? UserRole.doctor
        : email.contains('admin')
        ? UserRole.admin
        : UserRole.patient;
    final matches = _userState.where((user) => user.email == email);
    final user = matches.isNotEmpty
        ? matches.first
        : AppUser(
            id: 'local_${DateTime.now().microsecondsSinceEpoch}',
            email: email,
            displayName: email.split('@').first,
            role: role,
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          );
    _currentUser = user;
    if (matches.isEmpty) {
      _userState = [..._userState, user];
      _users.add(_userState);
    }
    _auth.add(user);
    return user;
  }

  @override
  Future<void> signOut() async {
    _currentUser = null;
    _auth.add(null);
  }

  @override
  Future<void> savePatientProfile(PatientProfile profile) async {}

  @override
  Future<void> saveDoctorProfile(Doctor doctor) async {
    _doctorState = [
      for (final current in _doctorState)
        if (current.id == doctor.id || current.userId == doctor.userId)
          doctor
        else
          current,
      if (!_doctorState.any(
        (current) => current.id == doctor.id || current.userId == doctor.userId,
      ))
        doctor,
    ];
    _doctors.add(_doctorState);
  }

  @override
  Stream<List<Doctor>> watchDoctors({bool onlyVerified = true}) async* {
    yield onlyVerified
        ? _doctorState.where((doctor) => doctor.verified).toList()
        : _doctorState;
    yield* _doctors.stream.map(
      (items) => onlyVerified
          ? items.where((doctor) => doctor.verified).toList()
          : items,
    );
  }

  @override
  Stream<List<Doctor>> watchPendingDoctors() async* {
    yield _doctorState
        .where((doctor) => doctor.verificationStatus == 'pending')
        .toList();
    yield* _doctors.stream.map(
      (items) => items
          .where((doctor) => doctor.verificationStatus == 'pending')
          .toList(),
    );
  }

  @override
  Future<void> updateDoctorVerification({
    required String doctorId,
    required VerificationStatus status,
  }) async {
    _doctorState = [
      for (final doctor in _doctorState)
        if (doctor.id == doctorId)
          doctor.copyWith(
            verificationStatus: status.name,
            verified: status == VerificationStatus.approved,
          )
        else
          doctor,
    ];
    _doctors.add(_doctorState);
  }

  @override
  Stream<List<Appointment>> watchPatientAppointments(String patientId) async* {
    yield _appointmentState
        .where((appointment) => appointment.patientId == patientId)
        .toList();
    yield* _appointments.stream.map(
      (items) => items
          .where((appointment) => appointment.patientId == patientId)
          .toList(),
    );
  }

  @override
  Stream<List<Appointment>> watchDoctorAppointments(String doctorId) async* {
    yield _appointmentState
        .where((appointment) => appointment.doctorId == doctorId)
        .toList();
    yield* _appointments.stream.map(
      (items) => items
          .where((appointment) => appointment.doctorId == doctorId)
          .toList(),
    );
  }

  @override
  Stream<List<Appointment>> watchAllAppointments() async* {
    yield _appointmentState;
    yield* _appointments.stream;
  }

  @override
  Future<Appointment> bookAppointment(Appointment appointment) async {
    final saved = Appointment(
      id: appointment.id.isEmpty
          ? 'appointment_${DateTime.now().microsecondsSinceEpoch}'
          : appointment.id,
      patientId: appointment.patientId,
      doctorId: appointment.doctorId,
      doctorName: appointment.doctorName,
      patientName: appointment.patientName,
      slotStart: appointment.slotStart,
      type: appointment.type,
      status: AppointmentStatus.confirmed,
      fee: appointment.fee,
      symptomsNote: appointment.symptomsNote,
      queueToken: appointment.queueToken ?? 'V-${_appointmentState.length + 1}',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    _appointmentState = [..._appointmentState, saved];
    _appointments.add(_appointmentState);
    return saved;
  }

  @override
  Future<void> updateAppointmentStatus({
    required String appointmentId,
    required AppointmentStatus status,
  }) async {
    _appointmentState = [
      for (final appointment in _appointmentState)
        if (appointment.id == appointmentId)
          Appointment(
            id: appointment.id,
            patientId: appointment.patientId,
            doctorId: appointment.doctorId,
            doctorName: appointment.doctorName,
            patientName: appointment.patientName,
            slotStart: appointment.slotStart,
            type: appointment.type,
            status: status,
            fee: appointment.fee,
            symptomsNote: appointment.symptomsNote,
            queueToken: appointment.queueToken,
            createdAt: appointment.createdAt,
            updatedAt: DateTime.now(),
          )
        else
          appointment,
    ];
    _appointments.add(_appointmentState);
  }

  @override
  Stream<AnalyticsSummary> watchAnalytics() async* {
    yield AnalyticsSummary(
      totalPatients: _userState
          .where((user) => user.role == UserRole.patient)
          .length,
      totalDoctors: _doctorState.length,
      appointmentsToday: _appointmentState.length,
      revenueToday: _appointmentState.fold<int>(
        0,
        (total, appointment) => total + appointment.fee,
      ),
      pendingDoctorVerifications: _doctorState
          .where((doctor) => doctor.verificationStatus == 'pending')
          .length,
    );
  }

  @override
  Stream<List<AppUser>> watchUsers() async* {
    yield _userState;
    yield* _users.stream;
  }
}
