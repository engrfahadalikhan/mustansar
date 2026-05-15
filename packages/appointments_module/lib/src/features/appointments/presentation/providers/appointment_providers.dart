import 'package:firebase_services/firebase_services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_models/shared_models.dart';

final availableDoctorsProvider = StreamProvider<List<Doctor>>((ref) {
  return ref.watch(doctorRepositoryProvider).watchDoctors();
});

final patientAppointmentsProvider =
    StreamProvider.family<List<Appointment>, String>((ref, patientId) {
      return ref
          .watch(appointmentRepositoryProvider)
          .watchPatientAppointments(patientId);
    });

final doctorAppointmentsProvider =
    StreamProvider.family<List<Appointment>, String>((ref, doctorId) {
      return ref
          .watch(appointmentRepositoryProvider)
          .watchDoctorAppointments(doctorId);
    });

final allAppointmentsProvider = StreamProvider<List<Appointment>>((ref) {
  return ref.watch(appointmentRepositoryProvider).watchAllAppointments();
});

final selectedAppointmentDoctorProvider = StateProvider<Doctor?>((ref) => null);

final selectedConsultationTypeProvider = StateProvider<ConsultationType>(
  (ref) => ConsultationType.video,
);

final selectedSlotProvider = StateProvider<DateTime>((ref) {
  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day, now.hour + 2, 0);
});

class BookAppointmentController
    extends StateNotifier<AsyncValue<Appointment?>> {
  BookAppointmentController(this._ref) : super(const AsyncData(null));

  final Ref _ref;

  Future<void> book({
    required String patientId,
    required String patientName,
    required String symptomsNote,
  }) async {
    final doctor = _ref.read(selectedAppointmentDoctorProvider);
    if (doctor == null) {
      state = AsyncError(
        StateError('Select a doctor before booking.'),
        StackTrace.current,
      );
      return;
    }
    state = const AsyncLoading();
    state = await AsyncValue.guard(() {
      return _ref
          .read(appointmentRepositoryProvider)
          .bookAppointment(
            Appointment(
              id: '',
              patientId: patientId,
              doctorId: doctor.id.isNotEmpty ? doctor.id : doctor.userId,
              doctorName: doctor.name,
              patientName: patientName,
              slotStart: _ref.read(selectedSlotProvider),
              type: _ref.read(selectedConsultationTypeProvider),
              status: AppointmentStatus.pending,
              fee:
                  _ref.read(selectedConsultationTypeProvider) ==
                      ConsultationType.video
                  ? doctor.onlineFee
                  : doctor.fee,
              symptomsNote: symptomsNote,
            ),
          );
    });
  }
}

final bookAppointmentControllerProvider =
    StateNotifierProvider<BookAppointmentController, AsyncValue<Appointment?>>(
      BookAppointmentController.new,
    );
