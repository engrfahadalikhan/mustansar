import 'doctor.dart';

enum UserRole { patient, doctor, admin }

enum AppointmentStatus { pending, confirmed, inProgress, completed, cancelled }

enum ConsultationType { video, clinic }

enum VerificationStatus { draft, pending, approved, rejected, suspended }

enum PrescriptionStatus { draft, issued, cancelled }

enum NotificationChannel { push, email, sms, inApp }

DateTime? readDateTime(Object? value) {
  if (value == null) return null;
  if (value is DateTime) return value;
  final dynamic candidate = value;
  final dynamic seconds = candidate.seconds;
  if (seconds is int) {
    return DateTime.fromMillisecondsSinceEpoch(seconds * 1000);
  }
  if (value is String) return DateTime.tryParse(value);
  return null;
}

T enumByName<T extends Enum>(List<T> values, String? name, T fallback) {
  if (name == null) return fallback;
  for (final value in values) {
    if (value.name == name) return value;
  }
  return fallback;
}

class AppUser {
  const AppUser({
    required this.id,
    required this.email,
    required this.displayName,
    required this.role,
    this.phoneNumber,
    this.photoUrl,
    this.disabled = false,
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final String email;
  final String displayName;
  final UserRole role;
  final String? phoneNumber;
  final String? photoUrl;
  final bool disabled;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  factory AppUser.fromMap(Map<String, dynamic> data, {String id = ''}) {
    return AppUser(
      id: id,
      email: data['email'] as String? ?? '',
      displayName: data['displayName'] as String? ?? '',
      role: enumByName(
        UserRole.values,
        data['role'] as String?,
        UserRole.patient,
      ),
      phoneNumber: data['phoneNumber'] as String?,
      photoUrl: data['photoUrl'] as String?,
      disabled: data['disabled'] as bool? ?? false,
      createdAt: readDateTime(data['createdAt']),
      updatedAt: readDateTime(data['updatedAt']),
    );
  }

  Map<String, dynamic> toMap() => {
    'email': email,
    'displayName': displayName,
    'role': role.name,
    'phoneNumber': phoneNumber,
    'photoUrl': photoUrl,
    'disabled': disabled,
    'createdAt': createdAt,
    'updatedAt': updatedAt,
  };
}

class PatientProfile {
  const PatientProfile({
    required this.id,
    required this.userId,
    required this.fullName,
    required this.city,
    this.cnicOrPassport,
    this.age,
    this.gender,
    this.bloodGroup,
    this.allergies = const [],
    this.chronicConditions = const [],
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final String userId;
  final String fullName;
  final String city;
  final String? cnicOrPassport;
  final int? age;
  final String? gender;
  final String? bloodGroup;
  final List<String> allergies;
  final List<String> chronicConditions;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  factory PatientProfile.fromMap(Map<String, dynamic> data, {String id = ''}) {
    return PatientProfile(
      id: id,
      userId: data['userId'] as String? ?? '',
      fullName: data['fullName'] as String? ?? '',
      city: data['city'] as String? ?? '',
      cnicOrPassport: data['cnicOrPassport'] as String?,
      age: (data['age'] as num?)?.toInt(),
      gender: data['gender'] as String?,
      bloodGroup: data['bloodGroup'] as String?,
      allergies: List<String>.from(data['allergies'] as List? ?? const []),
      chronicConditions: List<String>.from(
        data['chronicConditions'] as List? ?? const [],
      ),
      createdAt: readDateTime(data['createdAt']),
      updatedAt: readDateTime(data['updatedAt']),
    );
  }

  Map<String, dynamic> toMap() => {
    'userId': userId,
    'fullName': fullName,
    'city': city,
    'cnicOrPassport': cnicOrPassport,
    'age': age,
    'gender': gender,
    'bloodGroup': bloodGroup,
    'allergies': allergies,
    'chronicConditions': chronicConditions,
    'createdAt': createdAt,
    'updatedAt': updatedAt,
  };
}

class Appointment {
  const Appointment({
    required this.id,
    required this.patientId,
    required this.doctorId,
    required this.doctorName,
    required this.patientName,
    required this.slotStart,
    required this.type,
    required this.status,
    required this.fee,
    this.symptomsNote = '',
    this.queueToken,
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final String patientId;
  final String doctorId;
  final String doctorName;
  final String patientName;
  final DateTime slotStart;
  final ConsultationType type;
  final AppointmentStatus status;
  final int fee;
  final String symptomsNote;
  final String? queueToken;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  factory Appointment.fromMap(Map<String, dynamic> data, {String id = ''}) {
    return Appointment(
      id: id,
      patientId: data['patientId'] as String? ?? '',
      doctorId: data['doctorId'] as String? ?? '',
      doctorName: data['doctorName'] as String? ?? '',
      patientName: data['patientName'] as String? ?? '',
      slotStart: readDateTime(data['slotStart']) ?? DateTime.now(),
      type: enumByName(
        ConsultationType.values,
        data['type'] as String?,
        ConsultationType.video,
      ),
      status: enumByName(
        AppointmentStatus.values,
        data['status'] as String?,
        AppointmentStatus.pending,
      ),
      fee: (data['fee'] as num?)?.toInt() ?? 0,
      symptomsNote: data['symptomsNote'] as String? ?? '',
      queueToken: data['queueToken'] as String?,
      createdAt: readDateTime(data['createdAt']),
      updatedAt: readDateTime(data['updatedAt']),
    );
  }

  Map<String, dynamic> toMap() => {
    'patientId': patientId,
    'doctorId': doctorId,
    'doctorName': doctorName,
    'patientName': patientName,
    'slotStart': slotStart,
    'type': type.name,
    'status': status.name,
    'fee': fee,
    'symptomsNote': symptomsNote,
    'queueToken': queueToken,
    'createdAt': createdAt,
    'updatedAt': updatedAt,
  };
}

class AvailabilitySlot {
  const AvailabilitySlot({
    required this.id,
    required this.doctorId,
    required this.startsAt,
    required this.endsAt,
    this.booked = false,
    this.type = ConsultationType.video,
  });

  final String id;
  final String doctorId;
  final DateTime startsAt;
  final DateTime endsAt;
  final bool booked;
  final ConsultationType type;

  factory AvailabilitySlot.fromMap(
    Map<String, dynamic> data, {
    String id = '',
  }) {
    return AvailabilitySlot(
      id: id,
      doctorId: data['doctorId'] as String? ?? '',
      startsAt: readDateTime(data['startsAt']) ?? DateTime.now(),
      endsAt: readDateTime(data['endsAt']) ?? DateTime.now(),
      booked: data['booked'] as bool? ?? false,
      type: enumByName(
        ConsultationType.values,
        data['type'] as String?,
        ConsultationType.video,
      ),
    );
  }

  Map<String, dynamic> toMap() => {
    'doctorId': doctorId,
    'startsAt': startsAt,
    'endsAt': endsAt,
    'booked': booked,
    'type': type.name,
  };
}

class Prescription {
  const Prescription({
    required this.id,
    required this.appointmentId,
    required this.patientId,
    required this.doctorId,
    required this.medicines,
    required this.advice,
    this.status = PrescriptionStatus.draft,
    this.createdAt,
  });

  final String id;
  final String appointmentId;
  final String patientId;
  final String doctorId;
  final List<String> medicines;
  final String advice;
  final PrescriptionStatus status;
  final DateTime? createdAt;

  factory Prescription.fromMap(Map<String, dynamic> data, {String id = ''}) {
    return Prescription(
      id: id,
      appointmentId: data['appointmentId'] as String? ?? '',
      patientId: data['patientId'] as String? ?? '',
      doctorId: data['doctorId'] as String? ?? '',
      medicines: List<String>.from(data['medicines'] as List? ?? const []),
      advice: data['advice'] as String? ?? '',
      status: enumByName(
        PrescriptionStatus.values,
        data['status'] as String?,
        PrescriptionStatus.draft,
      ),
      createdAt: readDateTime(data['createdAt']),
    );
  }

  Map<String, dynamic> toMap() => {
    'appointmentId': appointmentId,
    'patientId': patientId,
    'doctorId': doctorId,
    'medicines': medicines,
    'advice': advice,
    'status': status.name,
    'createdAt': createdAt,
  };
}

class MedicalRecord {
  const MedicalRecord({
    required this.id,
    required this.patientId,
    required this.title,
    required this.type,
    this.fileUrl,
    this.summary,
    this.createdAt,
  });

  final String id;
  final String patientId;
  final String title;
  final String type;
  final String? fileUrl;
  final String? summary;
  final DateTime? createdAt;

  factory MedicalRecord.fromMap(Map<String, dynamic> data, {String id = ''}) {
    return MedicalRecord(
      id: id,
      patientId: data['patientId'] as String? ?? '',
      title: data['title'] as String? ?? '',
      type: data['type'] as String? ?? '',
      fileUrl: data['fileUrl'] as String?,
      summary: data['summary'] as String?,
      createdAt: readDateTime(data['createdAt']),
    );
  }

  Map<String, dynamic> toMap() => {
    'patientId': patientId,
    'title': title,
    'type': type,
    'fileUrl': fileUrl,
    'summary': summary,
    'createdAt': createdAt,
  };
}

class ChatConversation {
  const ChatConversation({
    required this.id,
    required this.participantIds,
    required this.participantNames,
    this.lastMessage = '',
    this.updatedAt,
  });

  final String id;
  final List<String> participantIds;
  final Map<String, String> participantNames;
  final String lastMessage;
  final DateTime? updatedAt;

  factory ChatConversation.fromMap(
    Map<String, dynamic> data, {
    String id = '',
  }) {
    return ChatConversation(
      id: id,
      participantIds: List<String>.from(
        data['participantIds'] as List? ?? const [],
      ),
      participantNames: Map<String, String>.from(
        data['participantNames'] as Map? ?? const {},
      ),
      lastMessage: data['lastMessage'] as String? ?? '',
      updatedAt: readDateTime(data['updatedAt']),
    );
  }

  Map<String, dynamic> toMap() => {
    'participantIds': participantIds,
    'participantNames': participantNames,
    'lastMessage': lastMessage,
    'updatedAt': updatedAt,
  };
}

class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.conversationId,
    required this.senderId,
    required this.text,
    this.attachmentUrl,
    this.createdAt,
    this.readBy = const [],
  });

  final String id;
  final String conversationId;
  final String senderId;
  final String text;
  final String? attachmentUrl;
  final DateTime? createdAt;
  final List<String> readBy;

  factory ChatMessage.fromMap(Map<String, dynamic> data, {String id = ''}) {
    return ChatMessage(
      id: id,
      conversationId: data['conversationId'] as String? ?? '',
      senderId: data['senderId'] as String? ?? '',
      text: data['text'] as String? ?? '',
      attachmentUrl: data['attachmentUrl'] as String?,
      createdAt: readDateTime(data['createdAt']),
      readBy: List<String>.from(data['readBy'] as List? ?? const []),
    );
  }

  Map<String, dynamic> toMap() => {
    'conversationId': conversationId,
    'senderId': senderId,
    'text': text,
    'attachmentUrl': attachmentUrl,
    'createdAt': createdAt,
    'readBy': readBy,
  };
}

class TelehealthNotification {
  const TelehealthNotification({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
    this.channel = NotificationChannel.inApp,
    this.read = false,
    this.createdAt,
  });

  final String id;
  final String userId;
  final String title;
  final String body;
  final NotificationChannel channel;
  final bool read;
  final DateTime? createdAt;

  factory TelehealthNotification.fromMap(
    Map<String, dynamic> data, {
    String id = '',
  }) {
    return TelehealthNotification(
      id: id,
      userId: data['userId'] as String? ?? '',
      title: data['title'] as String? ?? '',
      body: data['body'] as String? ?? '',
      channel: enumByName(
        NotificationChannel.values,
        data['channel'] as String?,
        NotificationChannel.inApp,
      ),
      read: data['read'] as bool? ?? false,
      createdAt: readDateTime(data['createdAt']),
    );
  }

  Map<String, dynamic> toMap() => {
    'userId': userId,
    'title': title,
    'body': body,
    'channel': channel.name,
    'read': read,
    'createdAt': createdAt,
  };
}

class SymptomAssessment {
  const SymptomAssessment({
    required this.id,
    required this.patientId,
    required this.symptoms,
    required this.triageLevel,
    required this.recommendation,
    this.createdAt,
  });

  final String id;
  final String patientId;
  final List<String> symptoms;
  final String triageLevel;
  final String recommendation;
  final DateTime? createdAt;

  factory SymptomAssessment.fromMap(
    Map<String, dynamic> data, {
    String id = '',
  }) {
    return SymptomAssessment(
      id: id,
      patientId: data['patientId'] as String? ?? '',
      symptoms: List<String>.from(data['symptoms'] as List? ?? const []),
      triageLevel: data['triageLevel'] as String? ?? 'routine',
      recommendation: data['recommendation'] as String? ?? '',
      createdAt: readDateTime(data['createdAt']),
    );
  }

  Map<String, dynamic> toMap() => {
    'patientId': patientId,
    'symptoms': symptoms,
    'triageLevel': triageLevel,
    'recommendation': recommendation,
    'createdAt': createdAt,
  };
}

class AnalyticsSummary {
  const AnalyticsSummary({
    required this.totalPatients,
    required this.totalDoctors,
    required this.appointmentsToday,
    required this.revenueToday,
    required this.pendingDoctorVerifications,
  });

  final int totalPatients;
  final int totalDoctors;
  final int appointmentsToday;
  final int revenueToday;
  final int pendingDoctorVerifications;

  factory AnalyticsSummary.fromMap(Map<String, dynamic> data) {
    return AnalyticsSummary(
      totalPatients: (data['totalPatients'] as num?)?.toInt() ?? 0,
      totalDoctors: (data['totalDoctors'] as num?)?.toInt() ?? 0,
      appointmentsToday: (data['appointmentsToday'] as num?)?.toInt() ?? 0,
      revenueToday: (data['revenueToday'] as num?)?.toInt() ?? 0,
      pendingDoctorVerifications:
          (data['pendingDoctorVerifications'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toMap() => {
    'totalPatients': totalPatients,
    'totalDoctors': totalDoctors,
    'appointmentsToday': appointmentsToday,
    'revenueToday': revenueToday,
    'pendingDoctorVerifications': pendingDoctorVerifications,
  };
}

List<Doctor> seedDoctorsForLocalMode() {
  return const [
    Doctor(
      id: 'doctor_ayesha',
      userId: 'doctor_ayesha',
      name: 'Dr. Ayesha Khan',
      specialty: 'Dermatologist',
      city: 'Lahore',
      hospital: 'SkinCare Clinic, Gulberg',
      experience: 12,
      fee: 2200,
      onlineFee: 1500,
      rating: 4.9,
      satisfaction: 98,
      available: true,
      verified: true,
      verificationStatus: 'approved',
      pmdcNumber: 'PMDC-12345',
    ),
    Doctor(
      id: 'doctor_bilal',
      userId: 'doctor_bilal',
      name: 'Dr. Bilal Ahmed',
      specialty: 'Cardiologist',
      city: 'Karachi',
      hospital: 'Liaquat National Hospital',
      experience: 15,
      fee: 3000,
      onlineFee: 2200,
      rating: 4.8,
      satisfaction: 96,
      available: true,
      verified: true,
      verificationStatus: 'approved',
      pmdcNumber: 'PMDC-67890',
    ),
  ];
}
