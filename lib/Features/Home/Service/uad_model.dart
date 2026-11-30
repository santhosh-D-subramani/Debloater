class UadModel {
  final String id;
  final String list;
  final String removal;
  const UadModel({
    required this.id,
    required this.list,
    required this.removal,
  });

  static UadModel fromJson(json) =>
      UadModel(id: json['id'], list: json['list'], removal: json['removal']);

  /// Like [fromJson] but returns `null` for anything that isn't a well-formed
  /// entry, so one bad row can't break the whole list.
  static UadModel? tryFromJson(dynamic json) {
    if (json is! Map) return null;
    final id = json['id'];
    final list = json['list'];
    final removal = json['removal'];
    if (id is! String || id.isEmpty || removal is! String) return null;
    return UadModel(id: id, list: list is String ? list : '', removal: removal);
  }
}
