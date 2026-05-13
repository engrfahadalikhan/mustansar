class FirebaseCollectionNames {
  const FirebaseCollectionNames();

  String get users => 'users';
  String get doctors => 'doctors';
  String get appointments => 'appointments';
  String get chats => 'chats';
  String get orders => 'orders';
  String get payments => 'payments';
  String get notifications => 'notifications';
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
  Future<void> initialize();
}
