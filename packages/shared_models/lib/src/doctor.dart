class Doctor {
  const Doctor({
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
  });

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
}
