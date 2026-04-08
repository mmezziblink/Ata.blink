class Nature {
  final String name;
  final String id;

  Nature({required this.name, required this.id});

  // From JSON
  factory Nature.fromJson(Map<String, dynamic> json) {
    return Nature(name: json["name"] ?? "", id: json["id"] ?? "");
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {"name": name, "id": id};
  }
}
