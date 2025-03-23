import 'Category.dart';

class ListingsSampleData {
  static List<Category> getSampleCategories() {
    return [
      const Category(
        id: '1',
        name: 'Venues',
        imagePath: 'assets/images/listings/venue.jpg',
        isTrending: true,
      ),
      const Category(
        id: '2',
        name: 'Decorations',
        imagePath: 'assets/images/listings/decoration.jpg',
        isTrending: true,
      ),
      const Category(
        id: '3',
        name: 'Photography',
        imagePath: 'assets/images/listings/photography.jpg',
        isTrending: true,
      ),
      const Category(
        id: '4',
        name: 'Catering',
        imagePath: 'assets/images/listings/catering.jpg',
        isTrending: false,
      ),
      const Category(
        id: '5',
        name: 'Makeup Artists',
        imagePath: 'assets/images/listings/makeup.jpg',
        isTrending: false,
      ),
      const Category(
        id: '6',
        name: 'Wedding Attire',
        imagePath: 'assets/images/listings/attire.jpg',
        isTrending: true,
      ),
      const Category(
        id: '7',
        name: 'Entertainment',
        imagePath: 'assets/images/listings/entertainment.jpg',
        isTrending: false,
      ),
      const Category(
        id: '8',
        name: 'Jewelry',
        imagePath: 'assets/images/listings/jewelry.jpg',
        isTrending: false,
      ),
    ];
  }
}
