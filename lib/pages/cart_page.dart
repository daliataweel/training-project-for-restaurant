import 'package:flutter/material.dart';
import 'cart_service.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    final restaurantIds = CartService.getRestaurantIds();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        
        centerTitle: true,
      ),
      body: restaurantIds.isEmpty
          ? const Center(
              child: Text(
                "Cart is Empty ",
                style: TextStyle(fontSize: 18, color: Colors.black54),
              ),
            )
          : ListView.builder(
              itemCount: restaurantIds.length,
              itemBuilder: (context, index) {
                final restaurantId = restaurantIds[index];
                final items = CartService.getItemsForRestaurant(restaurantId);
                final total = CartService.getTotalForRestaurant(restaurantId);
                final restaurantName =
                    items.isNotEmpty ? items[0].restaurantName : 'Restaurant';

                return _buildRestaurantCard(restaurantId, restaurantName, items, total);
              },
            ),
    );
  }

  Widget _buildRestaurantCard(
      int restaurantId, String restaurantName, List items, double total) {
    return Card(
      margin: const EdgeInsets.all(12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 5,
      shadowColor: Colors.orange.shade200,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildRestaurantHeader(restaurantId, restaurantName),
            const SizedBox(height: 10),
            _buildItemsList(items),
            const Divider(),
            _buildTotalRow(restaurantId, total, items),
          ],
        ),
      ),
    );
  }

  Widget _buildRestaurantHeader(int restaurantId, String restaurantName) {
    return Row(
      children: [
        Text(
          restaurantName,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFFD35400), // برتقالي غامق
          ),
        ),
        const Spacer(),
        IconButton(
          icon: const Icon(Icons.delete, color: Colors.redAccent),
          onPressed: () {
            setState(() {
              CartService.removeAllItemsForRestaurant(restaurantId);
            });
          },
        ),
      ],
    );
  }

  Widget _buildItemsList(List items) {
    return Column(
      children: items.map<Widget>((item) {
        return ListTile(
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              item.imageUrl,
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
          ),
          title: Text(
            item.name,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          subtitle: Text("quantity : ${item.quantity}",
              style: const TextStyle(color: Colors.black54)),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "${(item.price * item.quantity).toStringAsFixed(2)} ₪",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.delete, color: Colors.deepOrange),
                onPressed: () {
                  setState(() {
                    CartService.removeItem(item.menuItemId, item.restaurantId);
                  });
                },
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildTotalRow(int restaurantId, double total, List items) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "total: ${total.toStringAsFixed(2)} ₪",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: Colors.black87,
          ),
        ),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepOrange,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          ),
          icon: const Icon(Icons.check_circle, color: Colors.white),
          label: const Text(" send order ", style: TextStyle(color: Colors.white)),
          onPressed: () => _checkoutOrder(restaurantId, total, items),
        ),
      ],
    );
  }

  Future<void> _checkoutOrder(int restaurantId, double total, List items) async {
    final orderData = {
      'user_id': 1, // غيّري إلى userId الحقيقي
      'restaurant_id': restaurantId,
      'total_price': total,
      'items': items.map((item) {
        return {
          'menu_item_id': item.menuItemId,
          'quantity': item.quantity,
          'price': item.price,
        };
      }).toList(),
    };

    try {
      final response = await http.post(
        Uri.parse("http://localhost:84/daliaapp/insert_order.php"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(orderData),
      );

      final data = jsonDecode(response.body);

      if (data['success'] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("تم إرسال الطلب بنجاح"),
            backgroundColor: Colors.green,
          ),
        );
        setState(() {
          CartService.removeAllItemsForRestaurant(restaurantId);
        });
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("فشل في إرسال الطلب: ${data['message']}"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("خطأ أثناء إرسال الطلب: $e"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}
