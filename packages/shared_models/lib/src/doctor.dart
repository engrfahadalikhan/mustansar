class Doctor {
  const Doctor({
    this.id = '',
    this.userId = '',
    required this.name,
    required this.specialty,
    required this.city,
    required this.hospital,
    required this.experience,
    required this.fee,
    required this.onlineFee,
    required this.rating,
    required this.satisfaction,
    required this.available,
    this.verified = false,
    this.verificationStatus = 'pending',
    this.bio = '',
    this.pmdcNumber = '',
    this.photoUrl,
  });

  final String id;
  final String userId;
  final String name;
  final String specialty;
  final String city;
  final String hospital;
  final int experience;
  final int fee;
  final int onlineFee;
  final double rating;
  final int satisfaction;
  final bool available;
  final bool verified;
  final String verificationStatus;
  final String bio;
  final String pmdcNumber;
  final String? photoUrl;

  factory Doctor.fromMap(Map<String, dynamic> data, {String id = ''}) {
    return Doctor(
      id: id,
      userId: data['userId'] as String? ?? '',
      name: data['name'] as String? ?? '',
      specialty: data['specialty'] as String? ?? '',
      city: data['city'] as String? ?? '',
      hospital: data['hospital'] as String? ?? '',
      experience: (data['experience'] as num?)?.toInt() ?? 0,
      fee: (data['fee'] as num?)?.toInt() ?? 0,
      onlineFee: (data['onlineFee'] as num?)?.toInt() ?? 0,
      rating: (data['rating'] as num?)?.toDouble() ?? 0,
      satisfaction: (data['satisfaction'] as num?)?.toInt() ?? 0,
      available: data['available'] as bool? ?? false,
      verified: data['verified'] as bool? ?? false,
      verificationStatus: data['verificationStatus'] as String? ?? 'pending',
      bio: data['bio'] as String? ?? '',
      pmdcNumber: data['pmdcNumber'] as String? ?? '',
      photoUrl: data['photoUrl'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'name': name,
      'specialty': specialty,
      'city': city,
      'hospital': hospital,
      'experience': experience,
      'fee': fee,
      'onlineFee': onlineFee,
      'rating': rating,
      'satisfaction': satisfaction,
      'available': available,
      'verified': verified,
      'verificationStatus': verificationStatus,
      'bio': bio,
      'pmdcNumber': pmdcNumber,
      if (photoUrl != null) 'photoUrl': photoUrl,
    };
  }

  Doctor copyWith({
    String? id,
    String? userId,
    String? name,
    String? specialty,
    String? city,
    String? hospital,
    int? experience,
    int? fee,
    int? onlineFee,
    double? rating,
    int? satisfaction,
    bool? available,
    bool? verified,
    String? verificationStatus,
    String? bio,
    String? pmdcNumber,
    String? photoUrl,
  }) {
    return Doctor(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      specialty: specialty ?? this.specialty,
      city: city ?? this.city,
      hospital: hospital ?? this.hospital,
      experience: experience ?? this.experience,
      fee: fee ?? this.fee,
      onlineFee: onlineFee ?? this.onlineFee,
      rating: rating ?? this.rating,
      satisfaction: satisfaction ?? this.satisfaction,
      available: available ?? this.available,
      verified: verified ?? this.verified,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      bio: bio ?? this.bio,
      pmdcNumber: pmdcNumber ?? this.pmdcNumber,
      photoUrl: photoUrl ?? this.photoUrl,
    );
  }
}
