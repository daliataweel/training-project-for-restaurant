import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'menu_item.dart';

class EditMenuItemPage extends StatefulWidget {
  final MenuItem item;

  const EditMenuItemPage({super.key, required this.item});

  @override
  State<EditMenuItemPage> createState() => _EditMenuItemPageState();
}

class _EditMenuItemPageState extends State<EditMenuItemPage> {
  final TextEditingController _nameCtrl = TextEditingController();
  final TextEditingController _descCtrl = TextEditingController();
  final TextEditingController _priceCtrl = TextEditingController();
  final TextEditingController _imageCtrl = TextEditingController();

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _nameCtrl.text = widget.item.name;
    _descCtrl.text = widget.item.description;
    _priceCtrl.text = widget.item.price.toString();
    _imageCtrl.text = widget.item.imageUrl;
  }

  Future<void> updateMenuItem() async {
    setState(() => _isLoading = true);

    final url = Uri.parse("http://localhost:84/daliaapp/add_edit_menu_item.php");
    try {
      final response = await http.post(url, body: {
        "id": widget.item.id.toString(),
        "name": _nameCtrl.text,
        "description": _descCtrl.text,
        "price": _priceCtrl.text,
        "image_url": _imageCtrl.text,
      });

      final data = json.decode(response.body);
      if (data['success'] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Item updated successfully")),
        );
        Navigator.pop(context, true); // يرجع للصفحة السابقة مع تحديث
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(data['message'] ?? "Failed to update item")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }

    setState(() => _isLoading = false);
  }

  Widget _buildCardTextField({
    required String label,
    required TextEditingController controller,
    IconData? icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: TextField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            labelText: label,
            icon: icon != null ? Icon(icon, color: Colors.teal) : null,
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Menu Item"),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.teal))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.teal.shade50,
                    backgroundImage: widget.item.imageUrl.isNotEmpty
                        ? NetworkImage(widget.item.imageUrl)
                        : null,
                    child: widget.item.imageUrl.isEmpty
                        ? const Icon(Icons.fastfood,
                            size: 60, color: Colors.teal)
                        : null,
                  ),
                  const SizedBox(height: 20),
                  _buildCardTextField(
                    label: "Name",
                    controller: _nameCtrl,
                    icon: Icons.fastfood,
                  ),
                  _buildCardTextField(
                    label: "Description",
                    controller: _descCtrl,
                    icon: Icons.description,
                  ),
                  _buildCardTextField(
                    label: "Price",
                    controller: _priceCtrl,
                    icon: Icons.attach_money,
                    keyboardType: TextInputType.number,
                  ),
                  _buildCardTextField(
                    label: "Image URL",
                    controller: _imageCtrl,
                    icon: Icons.image,
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: updateMenuItem,
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                          padding: const EdgeInsets.symmetric(vertical: 14)),
                      child: const Text("Save Changes",
                          style: TextStyle(
                              fontSize: 16, color: Colors.white)),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
