class CartItem {
  final int menuItemId;
  final int id;
  final String name;
  final int restaurantId;
  final String restaurantName;
  final double price;
  final String imageUrl;
  int quantity;

  CartItem({
    required this.menuItemId,
    required this.id,
    required this.name,
    required this.restaurantId,
    required this.restaurantName,
    required this.price,
    required this.imageUrl,
    required this.quantity,
  });
}

class CartService {
  static final List<CartItem> _cartItems = [];

  static void addToCart({
    required int menuItemId,
    required int id,
    required String name,
    required int restaurantId,
    required String restaurantName,
    required double price,
    required String imageUrl,
    required int quantity,
  }) {
    final index = _cartItems.indexWhere((item) => item.id == id && item.restaurantId == restaurantId);
    if (index != -1) {
      _cartItems[index].quantity += quantity;
    } else {
      _cartItems.add(CartItem(
        menuItemId: menuItemId,
        id: id,
        name: name,
        restaurantId: restaurantId,
        restaurantName: restaurantName,
        price: price,
        imageUrl: imageUrl,
        quantity: quantity,
      ));
    }
  }

  static List<CartItem> getCartItems() => _cartItems;

  // حذف عنصر واحد فقط باستخدام menuItemId
  static void removeItem(int menuItemId, int restaurantId) {
    _cartItems.removeWhere((item) => item.menuItemId == menuItemId && item.restaurantId == restaurantId);
  }

  // حذف كل العناصر الخاصة بمطعم
  static void removeAllItemsForRestaurant(int restaurantId) {
    _cartItems.removeWhere((item) => item.restaurantId == restaurantId);
  }

  static double getTotalForRestaurant(int restaurantId) {
    return _cartItems
        .where((item) => item.restaurantId == restaurantId)
        .fold(0.0, (sum, item) => sum + item.price * item.quantity);
  }

  static void clearCart() => _cartItems.clear();

  static List<int> getRestaurantIds() {
    return _cartItems.map((e) => e.restaurantId).toSet().toList();
  }

  static List<CartItem> getItemsForRestaurant(int restaurantId) {
    return _cartItems.where((item) => item.restaurantId == restaurantId).toList();
  }
}
