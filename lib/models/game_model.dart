class GameModel {
  final String id;
  final String name;
  final String image;
  final String salePrice;
  final String normalPrice;
  final String savings;

  GameModel({
    required this.id,
    required this.name,
    required this.image,
    required this.salePrice,
    required this.normalPrice,
    required this.savings,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is GameModel &&
              runtimeType == other.runtimeType &&
              id == other.id;

  @override
  int get hashCode => id.hashCode;
}
