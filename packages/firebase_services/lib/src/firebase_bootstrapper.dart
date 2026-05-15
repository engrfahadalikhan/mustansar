import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';

class FirebaseCollectionNames {
  const FirebaseCollectionNames();

  String get users => 'users';
  String get patients => 'patients';
  String get doctors => 'doctors';
  String get appointments => 'appointments';
  String get availabilitySlots => 'availability_slots';
  String get prescriptions => 'prescriptions';
  String get chats => 'chats';
  String get messages => 'messages';
  String get medicalRecords => 'medical_records';
  String get symptomAssessments => 'symptom_assessments';
  String get orders => 'orders';
  String get payments => 'payments';
  String get notifications => 'notifications';
  String get analytics => 'analytics';
}

class FirebaseBackendConfig {
  const FirebaseBackendConfig({
    required this.projectId,
    this.collections = const FirebaseCollectionNames(),
  });

  final String projectId;
  final FirebaseCollectionNames collections;
}

abstract interface class FirebaseBootstrapper {
  Future<bool> initialize();
}

class TelehealthFirebaseBootstrapper implements FirebaseBootstrapper {
  const TelehealthFirebaseBootstrapper();

  @override
  Future<bool> initialize() async {
    if (Firebase.apps.isNotEmpty) return true;
    final options = TelehealthFirebaseOptions.currentPlatform;
    if (options == null) return false;
    await Firebase.initializeApp(options: options);
    return true;
  }
}
