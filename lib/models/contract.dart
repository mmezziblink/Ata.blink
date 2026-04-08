// si tu as déjà un modèle Company

import 'package:blink_solution/models/company.dart';

class Contract {
  final String? contratReference;
  final DateTime emissionDate;
  final DateTime effetDate;
  final DateTime expirationDate;
  final String? codeAgence;
  final String? formule;
  final int activeFlag;
  final Company company;

  Contract({
    required this.contratReference,
    required this.emissionDate,
    required this.effetDate,
    required this.expirationDate,
    required this.codeAgence,
    required this.formule,
    required this.activeFlag,
    required this.company,
  });

  factory Contract.fromJson(Map<String, dynamic> json) {
    return Contract(
      contratReference: json["contratReference"] ?? "",
      emissionDate: DateTime.parse(json["emissionDate"]),
      effetDate: DateTime.parse(json["effetDate"]),
      expirationDate: DateTime.parse(json["expirationDate"]),
      codeAgence: json["codeAgence"] ?? "",
      formule: json["formule"] ?? "",
      activeFlag: json["activeFlag"] ?? 0,
      company: Company.fromJson(json["company"]),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "contratReference": contratReference,
      "emissionDate": emissionDate.toIso8601String(),
      "effetDate": effetDate.toIso8601String(),
      "expirationDate": expirationDate.toIso8601String(),
      "codeAgence": codeAgence,
      "formule": formule,
      "activeFlag": activeFlag,
      "company": company.toJson(),
    };
  }
}
