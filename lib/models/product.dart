class Product {
  const Product({
    required this.nameKey,
    required this.descriptionKey,
    required this.price,
    required this.imagePath,
  });

  final String nameKey;
  final String descriptionKey;
  final int price;
  final String imagePath;
}

const List<Product> products = [
  Product(
    nameKey: 'products.rose.name',
    descriptionKey: 'products.rose.description',
    price: 60,
    imagePath: 'assets/images/rose.jpg',
  ),
  Product(
    nameKey: 'products.tulip.name',
    descriptionKey: 'products.tulip.description',
    price: 45,
    imagePath: 'assets/images/tulip.jpg',
  ),
  Product(
    nameKey: 'products.orchid.name',
    descriptionKey: 'products.orchid.description',
    price: 90,
    imagePath: 'assets/images/orchid.jpg',
  ),
  Product(
    nameKey: 'products.sunflower.name',
    descriptionKey: 'products.sunflower.description',
    price: 40,
    imagePath: 'assets/images/sunflower.jpg',
  ),
  Product(
    nameKey: 'products.lily.name',
    descriptionKey: 'products.lily.description',
    price: 55,
    imagePath: 'assets/images/lily.jpg',
  ),
  Product(
    nameKey: 'products.bouquet.name',
    descriptionKey: 'products.bouquet.description',
    price: 120,
    imagePath: 'assets/images/bouquet.jpg',
  ),
];