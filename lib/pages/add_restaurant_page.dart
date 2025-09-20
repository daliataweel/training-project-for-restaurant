import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../widgets/custom_button.dart';
import 'owner.dart';

class AddRestaurantPage extends StatefulWidget {
  final int ownerId;

  const AddRestaurantPage({super.key, required this.ownerId});

  @override
  State<AddRestaurantPage> createState() => _AddRestaurantPageState();
}

class _AddRestaurantPageState extends State<AddRestaurantPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _logoController = TextEditingController();
  final TextEditingController _longitudeController = TextEditingController();
  final TextEditingController _latitudeController = TextEditingController();

  Future<void> _addRestaurant() async {
    final name = _nameController.text.trim();
    final address = _addressController.text.trim();
    final phone = _phoneController.text.trim();
    final logo = _logoController.text.trim();
    final longitude = _longitudeController.text.trim();
    final latitude = _latitudeController.text.trim();

    if (name.isEmpty || address.isEmpty || phone.isEmpty || longitude.isEmpty || latitude.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('All fields are required')),
      );
      return;
    }

    final url = Uri.parse("http://localhost:84/daliaapp/add_res.php");

    final response = await http.post(url, body: {
      'owner_id': widget.ownerId.toString(),
      'name': name,
      'address': address,
      'phone': phone,
      'logo': logo,
      'longitude': longitude,
      'latitude': latitude,
    });

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data['success']) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Restaurant added successfully')),
        );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => OwnerPage(ownerId: widget.ownerId)),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(data['message'] ?? 'Failed to add restaurant')),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error connecting to the server')),
      );
    }
  }

  InputDecoration _inputDecoration({required String label, required IconData icon}) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.white70),
      prefixIcon: Icon(icon, color: Colors.white70),
      filled: true,
      fillColor: Colors.white.withOpacity(0.1),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Colors.tealAccent, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.white38.withOpacity(0.3)),
        borderRadius: BorderRadius.circular(12),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Colors.redAccent, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Colors.redAccent, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A1F2D),
      appBar: AppBar(
        title: const Text(
          "Add New Restaurant",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const Text(
                'Enter Restaurant Details',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.tealAccent,
                  shadows: [
                    Shadow(
                      blurRadius: 8,
                      color: Colors.tealAccent,
                      offset: Offset(0, 0),
                    )
                  ],
                ),
              ),
              const SizedBox(height: 30),

              TextFormField(
                controller: _nameController,
                style: const TextStyle(color: Colors.white),
                decoration: _inputDecoration(label: 'Restaurant Name', icon: Icons.store),
                validator: (value) => value == null || value.isEmpty ? 'Please enter restaurant name' : null,
              ),
              const SizedBox(height: 20),

              TextFormField(
                controller: _addressController,
                style: const TextStyle(color: Colors.white),
                decoration: _inputDecoration(label: 'Address', icon: Icons.location_on),
                validator: (value) => value == null || value.isEmpty ? 'Please enter address' : null,
              ),
              const SizedBox(height: 20),

              TextFormField(
                controller: _phoneController,
                style: const TextStyle(color: Colors.white),
                keyboardType: TextInputType.phone,
                decoration: _inputDecoration(label: 'Phone Number', icon: Icons.phone),
                validator: (value) => value == null || value.isEmpty ? 'Please enter phone number' : null,
              ),
              const SizedBox(height: 20),

              TextFormField(
                controller: _logoController,
                style: const TextStyle(color: Colors.white),
                decoration: _inputDecoration(label: 'Logo URL (optional)', icon: Icons.image),
              ),
              const SizedBox(height: 20),

              TextFormField(
                controller: _longitudeController,
                style: const TextStyle(color: Colors.white),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: _inputDecoration(label: 'Longitude', icon: Icons.my_location),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Please enter longitude';
                  final v = double.tryParse(value);
                  if (v == null) return 'Please enter a valid number';
                  if (v < -180 || v > 180) return 'Longitude must be between -180 and 180';
                  return null;
                },
              ),
              const SizedBox(height: 20),

              TextFormField(
                controller: _latitudeController,
                style: const TextStyle(color: Colors.white),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: _inputDecoration(label: 'Latitude', icon: Icons.my_location),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Please enter latitude';
                  final v = double.tryParse(value);
                  if (v == null) return 'Please enter a valid number';
                  if (v < -90 || v > 90) return 'Latitude must be between -90 and 90';
                  return null;
                },
              ),
              const SizedBox(height: 35),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.tealAccent.shade400,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    elevation: 10,
                    shadowColor: Colors.tealAccent.withOpacity(0.7),
                  ),
                  onPressed: () {
                    if (_formKey.currentState?.validate() ?? false) {
                      _addRestaurant();
                    }
                  },
                  child: const Text(
                    'Add Restaurant',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0A1F2D),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
