class Shared {
  final String numDossier;
  final String latitude;
  final String longitude;
  final String panneDesc;

  Shared({
    required this.numDossier,
    required this.latitude,
    required this.longitude,
    required this.panneDesc,
  });
  // From JSON
  factory Shared.fromJson(Map<String, dynamic> json) {
    return Shared(
      numDossier: json["numDossier"] ?? "",
      latitude: json["latitude"] ?? "",
      longitude: json["longitude"] ?? "",
      panneDesc: json["panneDesc"] ?? "",
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      "numDossier": numDossier,
      "latitude": latitude,
      "longitude": longitude,
      "panneDesc": panneDesc,
    };
  }
}
