class Folder {
  String numDossier;
  String assureur;
  String souscripteur;
  String police;
  String matricule;
  String numChassis;
  String telephone1;
  String telephone2;
  DateTime dateDeclaration;
  String status;
  String statusLabel;
  String lieuSinistre;
  double distanceKm;
  String marqueVeh;
  String modelVeh;
  String lieuEvacuation;
  double montantCmp;
  double montantRest;

  String formule;
  String motifRejet;
  // peut être List<String> ou List<FileModel> selon usage

  Folder({
    required this.numDossier,
    required this.assureur,
    required this.souscripteur,
    required this.police,
    required this.matricule,
    required this.numChassis,
    required this.telephone1,
    required this.telephone2,
    required this.dateDeclaration,
    required this.lieuSinistre,
    required this.distanceKm,

    required this.status,
    required this.statusLabel,

    required this.marqueVeh,
    required this.modelVeh,
    required this.lieuEvacuation,
    required this.montantCmp,
    required this.montantRest,

    required this.formule,
    required this.motifRejet,
  });

  // Sérialisation depuis JSON
  factory Folder.fromJson(Map<String, dynamic> json) {
    return Folder(
      numDossier: json['numDossier'] ?? '',
      assureur: json['assureur'] ?? '',
      souscripteur: json['souscripteur'] ?? '',
      police: json['police'] ?? '',
      matricule: json['matricule'] ?? '',
      dateDeclaration: DateTime.parse(json['dateDeclaration']),
      status: json['status'] ?? '',
      statusLabel: json['statusLabel'] ?? '',
      distanceKm: (json['distanceKm'] ?? 0).toDouble(),
      marqueVeh: json['marqueVeh'] ?? '',
      modelVeh: json['modelVeh'] ?? '',

      montantCmp: (json['montantCmp'] ?? 0).toDouble(),
      montantRest: (json['montantRest'] ?? 0).toDouble(),

      formule: json['formule'] ?? '',
      numChassis: json['numChassis'] ?? '',
      telephone1: json['telephone1'] ?? '',
      telephone2: json['telephone2'] ?? '',
      lieuSinistre: json['lieuSinistre'] ?? '',
      lieuEvacuation: json['lieuEvacuation'] ?? '',
      motifRejet: json['motifRejet'] ?? '',
    );
  }

  // Sérialisation vers JSON
  Map<String, dynamic> toJson() {
    return {
      'numDossier': numDossier,
      'assureur': assureur,
      'souscripteur': souscripteur,
      'police': police,
      'matricule': matricule,
      'dateDeclaration': dateDeclaration.toIso8601String(),
      'status': status,
      'statusLabel': statusLabel,
      'distanceKm': distanceKm,
      'marqueVeh': marqueVeh,
      'modelVeh': modelVeh,

      'montantCmp': montantCmp,
      'montantRest': montantRest,

      'formule': formule,
    };
  }
}
