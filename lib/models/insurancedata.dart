class InsuranceData {
  String? nomAssure;
  String? policeN;
  String? dateDebut;
  String? dateEcheance;
  String? marque;
  String? immatriculation;
  String? chassis;
  String? dateMec;
  String? usage;
  String? puissance;
  String? dateNaissance;
  String? phoneNumber;
  String? formule;

  InsuranceData({
    this.nomAssure,
    this.policeN,
    this.dateDebut,
    this.dateEcheance,
    this.marque,
    this.immatriculation,
    this.chassis,
    this.dateMec,
    this.usage,
    this.puissance,
    this.dateNaissance,
    this.phoneNumber,
    this.formule,
  });

  factory InsuranceData.fromJson(Map<String, dynamic> json) {
    return InsuranceData(
      nomAssure: json['nomAssure'],
      policeN: json['policeN'],
      dateDebut: json['dateDebut'],
      dateEcheance: json['dateEcheance'],
      marque: json['marque'],
      immatriculation: json['immatriculation'],
      chassis: json['chassis'],
      dateMec: json['dateMec'],
      usage: json['usage'],
      puissance: json['puissance'],
      dateNaissance: json['dateNaissance'],
      phoneNumber: json['phoneNumber'],
      formule: json['formule'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nomAssure': nomAssure,
      'policeN': policeN,
      'dateDebut': dateDebut,
      'dateEcheance': dateEcheance,
      'marque': marque,
      'immatriculation': immatriculation,
      'chassis': chassis,
      'dateMec': dateMec,
      'usage': usage,
      'puissance': puissance,
      'dateNaissance': dateNaissance,
      'phoneNumber': phoneNumber,
      'formule': formule,
    };
  }
}
