const { onDocumentCreated, onDocumentUpdated } = require("firebase-functions/v2/firestore");
const admin = require("firebase-admin");

admin.initializeApp();

exports.onAppointmentCreated = onDocumentCreated("appointments/{appointmentId}", async (event) => {
  const appointment = event.data.data();
  const batch = admin.firestore().batch();
  const patientNotification = admin.firestore().collection("notifications").doc();
  const doctorNotification = admin.firestore().collection("notifications").doc();

  batch.set(patientNotification, {
    userId: appointment.patientId,
    title: "Appointment booked",
    body: `${appointment.doctorName} is scheduled for ${appointment.type}`,
    channel: "inApp",
    read: false,
    createdAt: admin.firestore.FieldValue.serverTimestamp()
  });

  batch.set(doctorNotification, {
    userId: appointment.doctorId,
    title: "New appointment",
    body: `${appointment.patientName} booked a consultation`,
    channel: "inApp",
    read: false,
    createdAt: admin.firestore.FieldValue.serverTimestamp()
  });

  await batch.commit();
});

exports.onDoctorVerificationUpdated = onDocumentUpdated("doctors/{doctorId}", async (event) => {
  const before = event.data.before.data();
  const after = event.data.after.data();
  if (before.verificationStatus === after.verificationStatus) return;

  await admin.firestore().collection("notifications").add({
    userId: after.userId,
    title: "Doctor verification updated",
    body: `Your verification status is now ${after.verificationStatus}`,
    channel: "inApp",
    read: false,
    createdAt: admin.firestore.FieldValue.serverTimestamp()
  });
});
