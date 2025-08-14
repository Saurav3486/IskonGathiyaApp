class MenuItemModel {
  final String name;
  final dynamic price;
  final String? imageUrl;
  final dynamic unit; // optional, we can show icon if null

  const MenuItemModel({
    required this.name,
    required this.price,
    required this.unit,
    this.imageUrl,
  });
}
