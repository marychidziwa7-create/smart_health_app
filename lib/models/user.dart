class User {
  final String id;
  final String fullName;
  final String email;
  final String? phone;
  final String? idNumber;
  final String? medicalAidNumber;
  final String? planType;
  final String? dateOfBirth;
  final String? address;
  final String? emergencyContact;
  final String? emergencyPhone;
  final String? heartRate;
  final String? bloodPressure;
  final String? weight;
  final String? height;

  User({
    required this.id,
    required this.fullName,
    required this.email,
    this.phone,
    this.idNumber,
    this.medicalAidNumber,
    this.planType,
    this.dateOfBirth,
    this.address,
    this.emergencyContact,
    this.emergencyPhone,
    this.heartRate,
    this.bloodPressure,
    this.weight,
    this.height,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      fullName: json['fullName'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'],
      idNumber: json['idNumber'],
      medicalAidNumber: json['medicalAidNumber'],
      planType: json['planType'],
      dateOfBirth: json['dateOfBirth'],
      address: json['address'],
      emergencyContact: json['emergencyContact'],
      emergencyPhone: json['emergencyPhone'],
      heartRate: json['heartRate'],
      bloodPressure: json['bloodPressure'],
      weight: json['weight'],
      height: json['height'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'idNumber': idNumber,
      'medicalAidNumber': medicalAidNumber,
      'planType': planType,
      'dateOfBirth': dateOfBirth,
      'address': address,
      'emergencyContact': emergencyContact,
      'emergencyPhone': emergencyPhone,
      'heartRate': heartRate,
      'bloodPressure': bloodPressure,
      'weight': weight,
      'height': height,
    };
  }
}
