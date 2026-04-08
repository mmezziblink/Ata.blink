class ItemModel {
  final String garantie;
  final String itemId;
  final String itemDesc;
  final String formule;
  final String effetId;

  ItemModel({
    required this.garantie,
    required this.itemId,
    required this.itemDesc,
    required this.formule,
    required this.effetId,
  });

  // From JSON
  factory ItemModel.fromJson(Map<String, dynamic> json) {
    return ItemModel(
      garantie: json["garantie"] ?? "",
      itemId: json["itemId"] ?? "",
      itemDesc: json["itemDesc"] ?? "",
      formule: json["formule"] ?? "",
      effetId: json["effetId"] ?? "",
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      "garantie": garantie,
      "itemId": itemId,
      "itemDesc": itemDesc,
      "formule": formule,
      "effetId": effetId,
    };
  }
}
