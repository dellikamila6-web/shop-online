import 'package:flutter/material.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final _formKey = GlobalKey<FormState>();

  // Contrôleurs
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
  String _selectedCategory = 'Électronique';

  final List<String> _categories = ['Électronique', 'Mode', 'Alimentation', 'Beauté', 'Autre'];

  void _saveProduct() {
    if (_formKey.currentState!.validate()) {
      // 1. On crée l'objet produit avec les infos saisies
      Map<String, dynamic> newProduct = {
        "name": _nameController.text,
        "price": int.parse(_priceController.text),
        "img": "https://picsum.photos/206", // Image par défaut pour le test
        "cat": _selectedCategory,
        "desc": _descController.text,
      };

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Produit ajouté avec succès !")),
      );

      // 2. On renvoie l'objet newProduct à la page d'accueil
      Navigator.pop(context, newProduct);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ajouter un produit"),
        backgroundColor: Colors.orange,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Zone de sélection d'image (Placeholder)
              GestureDetector(
                onTap: () {
                  // Ici on utiliserait le package 'image_picker'
                },
                child: Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.orange, style: BorderStyle.solid),
                  ),
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.add_a_photo, size: 50, color: Colors.orange),
                      Text("Cliquez pour ajouter une photo"),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 25),

              // Nom du produit
              _buildInputLabel("Nom du produit"),
              TextFormField(
                controller: _nameController,
                decoration: _inputDecoration("Ex: Smartphone Samsung Galaxy"),
                validator: (v) => v!.isEmpty ? "Entrez un nom" : null,
              ),

              const SizedBox(height: 15),

              // Prix en FCFA
              _buildInputLabel("Prix (FCFA)"),
              TextFormField(
                controller: _priceController,
                keyboardType: TextInputType.number,
                decoration: _inputDecoration("Ex: 150000"),
                validator: (v) => v!.isEmpty ? "Entrez un prix" : null,
              ),

              const SizedBox(height: 15),

              // Sélection de Catégorie
              _buildInputLabel("Catégorie"),
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                items: _categories.map((cat) => DropdownMenuItem(value: cat, child: Text(cat))).toList(),
                onChanged: (val) => setState(() => _selectedCategory = val!),
                decoration: _inputDecoration(""),
              ),

              const SizedBox(height: 15),

              // Description
              _buildInputLabel("Description détaillée"),
              TextFormField(
                controller: _descController,
                maxLines: 4,
                decoration: _inputDecoration("Décrivez l'état de l'article, la garantie, etc."),
              ),

              const SizedBox(height: 30),

              // Bouton Publier
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: _saveProduct,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: const Text("PUBLIER L'ARTICLE", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Petits helpers pour le style
  Widget _buildInputLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
    );
  }
}