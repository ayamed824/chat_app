import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class EditProductPage extends StatefulWidget {
  final String docId;
  final Map<String, dynamic> existingData;

  const EditProductPage({
    super.key,
    required this.docId,
    required this.existingData,
  });

  @override
  State<EditProductPage> createState() => _EditProductPageState();
}

class _EditProductPageState extends State<EditProductPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _name;
  late TextEditingController _description;
  late TextEditingController _price;
  String? _selectedCategory;

  final List<String> _categories = [
    "accessoires",
    "khimars",
    "maquillage et skincare",
    "parfum",
    "coats",
    "robes"
  ];

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.existingData['name']);
    _description = TextEditingController(text: widget.existingData['description']);
    _price = TextEditingController(text: widget.existingData['price']);
    _selectedCategory = widget.existingData['category'];
  }

  Future<void> _updateProduct() async {
    if (_formKey.currentState!.validate()) {
      await FirebaseFirestore.instance
          .collection('products')
          .doc(widget.docId)
          .update({
        'name': _name.text,
        'description': _description.text,
        'price': _price.text,
        'category': _selectedCategory,
      });

      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Produit mis à jour avec succès')));
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Modifier Produit'),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                decoration: const InputDecoration(
                  labelText: "Catégorie",
                  border: OutlineInputBorder(),
                ),
                items: _categories
                    .map((cat) => DropdownMenuItem(value: cat, child: Text(cat)))
                    .toList(),
                onChanged: (val) => setState(() => _selectedCategory = val),
                validator: (value) =>
                    value == null ? "Veuillez choisir une catégorie" : null,
              ),
              const SizedBox(height: 15),
              _buildTextField(_name, "Nom du produit"),
              _buildTextField(_description, "Description"),
              _buildTextField(_price, "Prix", isNumber: true),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _updateProduct,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                child: const Text("Mettre à jour"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController c, String label,
      {bool isNumber = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: TextFormField(
        controller: c,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: (val) => val == null || val.isEmpty ? "Champ obligatoire" : null,
      ),
    );
  }
}
