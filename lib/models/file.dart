class FileModel {
  final String name;
  final String type; // image/jpeg | image/png
  final String file; // base64

  FileModel({required this.name, required this.type, required this.file});

  /// Convertir en JSON (pour API)
  Map<String, dynamic> toJson() {
    return {"name": name, "type": type, "file": file};
  }

  /// Créer depuis JSON
  factory FileModel.fromJson(Map<String, dynamic> json) {
    return FileModel(
      name: json["name"],
      type: json["type"],
      file: json["file"],
    );
  }
}
