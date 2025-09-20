import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../pages/cart_service.dart';

class MenuPage extends StatefulWidget {
  final int restaurantId;
  final String restaurantName;

  const MenuPage({super.key, required this.restaurantId, required this.restaurantName});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  List<Map<String, dynamic>> menuItems = [];
  Map<int, int> itemQuantities = {};

  @override
  void initState() {
    super.initState();
    fetchMenuItems();
  }

  Future<void> fetchMenuItems() async {
    final url = Uri.parse("http://localhost:84/daliaapp/get_menu.php?restaurant_id=${widget.restaurantId}");

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        if (jsonData['success'] == true) {
          final List<dynamic> data = jsonData['data'];
          setState(() {
            menuItems = data.map<Map<String, dynamic>>((item) {
              return {
                "id": int.parse(item["id"].toString()),
                "restaurant_id": int.parse(item["restaurant_id"].toString()),
                "name": item["name"].toString(),
                "description": item["description"]?.toString() ?? "",
                "price": double.parse(item["price"].toString()),
                "image_url": item["image_url"].toString(),
                "category": item["category"]?.toString() ?? "",
                "is_available": item["is_available"].toString() == "1",
              };
            }).toList();

            itemQuantities = {
              for (var item in menuItems) item["id"]: 1,
            };
          });
        }
      } else {
        throw Exception("Failed to load menu");
      }
    } catch (e) {
      print("Error fetching menu: $e");
    }
  }

  void incrementQuantity(int itemId) {
    setState(() {
      itemQuantities[itemId] = (itemQuantities[itemId] ?? 1) + 1;
    });
  }

  void decrementQuantity(int itemId) {
    setState(() {
      if ((itemQuantities[itemId] ?? 1) > 1) {
        itemQuantities[itemId] = (itemQuantities[itemId]! - 1);
      }
    });
  }

  void addToCart(Map<String, dynamic> item) {
    final quantity = itemQuantities[item['id']] ?? 1;
    CartService.addToCart(
      menuItemId: item['id'],
      id: item['id'],
      name: item['name'],
      restaurantId: widget.restaurantId,
      restaurantName: widget.restaurantName,
      price: item['price'],
      imageUrl: item['image_url'],
      quantity: quantity,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(" Add ${item['name']} × $quantity  to cart"),
        backgroundColor: Colors.deepOrange,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6EC),
      body: Stack(
        children: [
          // محتوى الصفحة (القائمة)
          menuItems.isEmpty
              ? const Center(child: CircularProgressIndicator(color: Colors.deepOrange))
              : ListView.builder(
                  padding: const EdgeInsets.only(top: 70),
                  itemCount: menuItems.length,
                  itemBuilder: (context, index) {
                    final item = menuItems[index];
                    final quantity = itemQuantities[item['id']] ?? 1;
                    final available = item['is_available'] as bool;

                    return Card(
                      color: Colors.white,
                      elevation: 6,
                      shadowColor: Colors.orange.shade200,
                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.network(
                                item['image_url'].isNotEmpty ? item['image_url'] : 'https://via.placeholder.com/100',
                                width: 100,
                                height: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item['name'],
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFFD35400),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    item['description'],
                                    style: const TextStyle(fontSize: 14, color: Colors.black87),
                                  ),

                                  // السعر
                                  Row(
                                    children: [
                                      const Icon(Icons.attach_money, color: Colors.green, size: 18),
                                      Text(
                                        "${item['price'].toStringAsFixed(2)} ₪",
                                        style: const TextStyle(
                                          fontSize: 15,
                                          color: Colors.green,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),

                                  // التصنيف
                                  Row(
                                    children: [
                                      const Icon(Icons.category, color: Colors.black54, size: 16),
                                      const SizedBox(width: 4),
                                      Text(
                                        item['category'],
                                        style: const TextStyle(fontSize: 13, color: Colors.black54),
                                      ),
                                    ],
                                  ),

                                  // الحالة (متاح أو لا)
                                  Row(
                                    children: [
                                      Icon(
                                        available ? Icons.check_circle : Icons.cancel,
                                        color: available ? Colors.green : Colors.red,
                                        size: 18,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        available ? "Available" : " Not Available",
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                          color: available ? Colors.green : Colors.red,
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 8),
                                  Row(
                                    children: [
                                      IconButton(
                                        icon: const Icon(Icons.remove_circle_outline, color: Colors.redAccent),
                                        onPressed: () => decrementQuantity(item['id']),
                                      ),
                                      Text(quantity.toString(), style: const TextStyle(fontSize: 16)),
                                      IconButton(
                                        icon: const Icon(Icons.add_circle_outline, color: Colors.green),
                                        onPressed: () => incrementQuantity(item['id']),
                                      ),
                                      const Spacer(),
                                      ElevatedButton.icon(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.deepOrange,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                        ),
                                        icon: const Icon(Icons.shopping_cart, color: Colors.white),
                                        label: const Text("Add", style: TextStyle(color: Colors.white)),
                                        onPressed: available ? () => addToCart(item) : null,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),

          // زر الرجوع
          Positioned(
            top: 30,
            left: 10,
            child: CircleAvatar(
              backgroundColor: Colors.deepOrange,
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
