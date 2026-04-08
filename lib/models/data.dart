class Data {
  final String name;
  final String id;

  Data({required this.name, required this.id});

  // From JSON
  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(name: json["name"] ?? "", id: json["id"] ?? "");
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {"name": name, "id": id};
  }
}
