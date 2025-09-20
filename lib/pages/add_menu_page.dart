import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AddMenuPage extends StatefulWidget {
  final int ownerId;
  const AddMenuPage({super.key, required this.ownerId});

  @override
  State<AddMenuPage> createState() => _AddMenuPageState();
}

class _AddMenuPageState extends State<AddMenuPage> {
  List<Restaurant> restaurants = [];
  bool isLoading = true;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    fetchRestaurants();
  }

  Future<void> fetchRestaurants() async {
    setState(() {
      isLoading = true;
      errorMessage = '';
    });

    try {
      final url = Uri.parse(
          'http://localhost:84/daliaapp/get_owner_res.php?owner_id=${widget.ownerId}');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          final List<dynamic> list = data['data'];
          restaurants = list.map((e) => Restaurant.fromJson(e)).toList();
        } else {
          errorMessage = data['message'] ?? 'Failed to load restaurants';
        }
      } else {
        errorMessage = 'Server error: ${response.statusCode}';
      }
    } catch (e) {
      errorMessage = 'Error: $e';
    }

    setState(() {
      isLoading = false;
    });
  }

  void openMenuItems(Restaurant restaurant) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MenuItemsPage(restaurant: restaurant),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Your Restaurant'),
        backgroundColor: Colors.teal[700],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage.isNotEmpty
              ? Center(
                  child: Text(errorMessage,
                      style: const TextStyle(color: Colors.red)))
              : restaurants.isEmpty
                  ? const Center(child: Text('No restaurants found.'))
                  : ListView.separated(
                      padding: const EdgeInsets.all(12),
                      itemCount: restaurants.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final r = restaurants[index];
                        return Card(
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          child: ListTile(
                            leading: r.logo.isNotEmpty
                                ? ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.network(r.logo,
                                        width: 50,
                                        height: 50,
                                        fit: BoxFit.cover),
                                  )
                                : const Icon(Icons.restaurant_menu,
                                    size: 50, color: Colors.teal),
                            title: Text(r.name,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold)),
                            subtitle: Text(r.address,
                                maxLines: 1, overflow: TextOverflow.ellipsis),
                            trailing: const Icon(Icons.arrow_forward_ios),
                            onTap: () => openMenuItems(r),
                          ),
                        );
                      },
                    ),
    );
  }
}

class Restaurant {
  final int id;
  final String name;
  final String logo;
  final String address;

  Restaurant({
    required this.id,
    required this.name,
    required this.logo,
    required this.address,
  });

  factory Restaurant.fromJson(Map<String, dynamic> json) => Restaurant(
        id: int.tryParse(json['id'].toString()) ?? 0,
        name: json['name'],
        logo: json['logo'] ?? '',
        address: json['address'] ?? '',
      );
}

class MenuItemsPage extends StatefulWidget {
  final Restaurant restaurant;
  const MenuItemsPage({super.key, required this.restaurant});

  @override
  State<MenuItemsPage> createState() => _MenuItemsPageState();
}

class _MenuItemsPageState extends State<MenuItemsPage> {
  List<MenuItem> menuItems = [];
  bool isLoading = true;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    fetchMenuItems();
  }

  Future<void> fetchMenuItems() async {
    setState(() {
      isLoading = true;
      errorMessage = '';
    });

    try {
      final url = Uri.parse(
          'http://localhost:84/daliaapp/get_menu.php?restaurant_id=${widget.restaurant.id}');
      final response = await http.get(url);

      print("Response Body: ${response.body}"); // Debug

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true) {
          final List<dynamic> list = data['data'];
          menuItems = list.map((e) => MenuItem.fromJson(e)).toList();
        } else {
          errorMessage = data['message'] ?? 'Failed to load menu items';
        }
      } else {
        errorMessage = 'Server error: ${response.statusCode}';
      }
    } catch (e) {
      errorMessage = 'Error: $e';
    }

    setState(() {
      isLoading = false;
    });
  }

  void openAddItemPage() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AddMenuItemPage(restaurantId: widget.restaurant.id),
      ),
    ).then((_) {
      fetchMenuItems(); // refresh بعد الإضافة
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Menu of ${widget.restaurant.name}'),
        backgroundColor: Colors.teal[700],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: openAddItemPage,
        backgroundColor: Colors.teal,
        child: const Icon(Icons.add),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage.isNotEmpty
              ? Center(
                  child: Text(errorMessage,
                      style: const TextStyle(color: Colors.red)))
              : menuItems.isEmpty
                  ? const Center(child: Text('No menu items found.'))
                  : ListView.separated(
                      padding: const EdgeInsets.all(12),
                      itemCount: menuItems.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final item = menuItems[index];
                        return Card(
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          child: ListTile(
                            leading: item.imageUrl.isNotEmpty
                                ? ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.network(item.imageUrl,
                                        width: 50,
                                        height: 50,
                                        fit: BoxFit.cover),
                                  )
                                : const Icon(Icons.fastfood,
                                    size: 40, color: Colors.teal),
                            title: Text(item.name,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold)),
                            subtitle: Text(item.description.isNotEmpty
                                ? item.description
                                : 'No description'),
                            trailing: Text('\$${item.price.toStringAsFixed(2)}',
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.green)),
                          ),
                        );
                      },
                    ),
    );
  }
}

class AddMenuItemPage extends StatefulWidget {
  final int restaurantId;
  const AddMenuItemPage({super.key, required this.restaurantId});

  @override
  State<AddMenuItemPage> createState() => _AddMenuItemPageState();
}

class _AddMenuItemPageState extends State<AddMenuItemPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController descCtrl = TextEditingController();
  final TextEditingController priceCtrl = TextEditingController();
  final TextEditingController imageCtrl = TextEditingController();

  bool isSubmitting = false;
Future<void> addMenuItem() async {
  if (!_formKey.currentState!.validate()) return;

  setState(() => isSubmitting = true);

  try {
    final url = Uri.parse("http://localhost:84/daliaapp/add_edit_menu_item.php");
    final response = await http.post(url, body: {
      "restaurant_id": widget.restaurantId.toString(),
      "name": nameCtrl.text,           // ✅ التصحيح هنا
      "description": descCtrl.text,
      "price": priceCtrl.text,
      "image_url": imageCtrl.text,
    });

    print("Server Response: ${response.body}"); // Debug

    final data = json.decode(response.body);
    if (data['success'] == true) {
      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(data['message'] ?? "Failed to add item")),
      );
    }
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Error: $e")),
    );
  }

  setState(() => isSubmitting = false);
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Menu Item"),
        backgroundColor: Colors.teal[700],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: "Item Name"),
                validator: (v) =>
                    v!.isEmpty ? "Please enter item name" : null,
              ),
              TextFormField(
                controller: descCtrl,
                decoration: const InputDecoration(labelText: "Description"),
              ),
              TextFormField(
                controller: priceCtrl,
                decoration: const InputDecoration(labelText: "Price"),
                keyboardType: TextInputType.number,
                validator: (v) =>
                    v!.isEmpty ? "Please enter price" : null,
              ),
              TextFormField(
                controller: imageCtrl,
                decoration: const InputDecoration(labelText: "Image URL"),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: isSubmitting ? null : addMenuItem,
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    padding: const EdgeInsets.symmetric(vertical: 14)),
                child: isSubmitting
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Add Item",
                        style: TextStyle(fontSize: 16, color: Colors.white)),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class MenuItem {
  final int id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String category;
  final bool isAvailable;

  MenuItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    this.category = '',
    this.isAvailable = true,
  });

  factory MenuItem.fromJson(Map<String, dynamic> json) => MenuItem(
        id: int.tryParse(json['id'].toString()) ?? 0,
        name: json['name'] ?? json['item_name'] ?? 'No Name',
        description: json['description'] ?? '',
        price: double.tryParse(json['price'].toString()) ?? 0.0,
        imageUrl: json['image_url'] ?? '',
        category: json['category'] ?? '',
        isAvailable: json['is_available'].toString() == "1" ||
            json['is_available'] == true,
      );
}
