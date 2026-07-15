class Gunpla {
  final String id;
  final String name;
  final String grade;
  final String status;
  final DateTime purchaseDate;
  final DateTime? assembledDate;
  final List<String> imagePaths;
  final double price;

  Gunpla({
    required this.id,
    required this.name,
    required this.grade,
    required this.status,
    required this.purchaseDate,
    this.assembledDate,
    required this.imagePaths,
    required this.price,
  });
}