class Claim {
  final String id;
  final String userId;
  final String type;
  final String description;
  final double amount;
  final String dateOfService;
  final String submissionDate;
  final String status;
  final List<String> documents;

  Claim({
    required this.id,
    required this.userId,
    required this.type,
    required this.description,
    required this.amount,
    required this.dateOfService,
    required this.submissionDate,
    required this.status,
    required this.documents,
  });

  factory Claim.fromJson(Map<String, dynamic> json) {
    return Claim(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      type: json['type'] ?? 'medical',
      description: json['description'] ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      dateOfService: json['dateOfService'] ?? '',
      submissionDate: json['submissionDate'] ?? '',
      status: json['status'] ?? 'pending',
      documents: List<String>.from(json['documents'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'type': type,
      'description': description,
      'amount': amount,
      'dateOfService': dateOfService,
      'submissionDate': submissionDate,
      'status': status,
      'documents': documents,
    };
  }
}
