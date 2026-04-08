class Company {
  final int cmpId;
  final String cmpNom;

  const Company({required this.cmpId, required this.cmpNom});

  factory Company.fromJson(Map<String, dynamic> json) =>
      Company(cmpId: json['cmpId'] as int, cmpNom: json['cmpNom']);

  Map<String, dynamic> toJson() => {'cmpId': cmpId, 'cmpNom': cmpNom};
}
