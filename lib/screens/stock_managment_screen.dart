import 'package:flutter/material.dart';

class StockManagementScreen extends StatefulWidget {
  const StockManagementScreen({super.key});

  @override
  State<StockManagementScreen> createState() => _StockManagementScreenState();
}

class _StockManagementScreenState extends State<StockManagementScreen> {
  // Liste fictive des produits du commerçant connecté
  List<Map<String, dynamic>> myProducts = [
    {
      "name": "iPhone 13 Pro",
      "price": 450000,
      "img": "https://picsum.photos/200",
      "stock": 5
    },
    {
      "name": "Samsung S22",
      "price": 310000,
      "img": "https://picsum.photos/204",
      "stock": 2
    },
    {
      "name": "Sac de riz 25kg",
      "price": 17500,
      "img": "https://picsum.photos/202",
      "stock": 50
    },
  ];

  void _deleteProduct(int index) {
    setState(() {
      myProducts.removeAt(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Produit supprimé du stock")),
    );
  }

  // 3. LA FONCTION QUI POSAIT ERREUR
  void _showDeleteDialog(int index) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Confirmer la suppression"),
          content: const Text("Voulez-vous retirer cet article du marché ?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("ANNULER"),
            ),
            TextButton(
              onPressed: () {
                _deleteProduct(index); // Appel de la suppression
                Navigator.pop(context); // Fermer la boîte de dialogue
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Produit retiré avec succès")),
                );
              },
              child: const Text(
                  "SUPPRIMER", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Gestion du Stock"),
        backgroundColor: Colors.orange,
      ),
      body: myProducts.isEmpty
          ? const Center(child: Text("Vous n'avez aucun produit en vente."))
          : ListView.builder(
        itemCount: myProducts.length,
        itemBuilder: (context, index) {
          final product = myProducts[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                    product['img'], width: 50, height: 50, fit: BoxFit.cover),
              ),
              title: Text(product['name'],
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(
                  "${product['price']} FCFA | Stock: ${product['stock']}"),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Bouton Modifier
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.blue),
                    onPressed: () => _showEditDialog(index, product),
                    // Ici on ouvrira un formulaire de modification

                  ),
                  // Bouton Supprimer
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _showDeleteDialog(index),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Naviguer vers la page d'ajout que nous avons créée précédemment
        },
        backgroundColor: Colors.green,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  // Confirmation avant suppression
  void _showEditDialog(int index, Map<String, dynamic> product) {
    // Contrôleurs pour pré-remplir les champs avec les données actuelles
    final TextEditingController nameController = TextEditingController(
        text: product['name']);
    final TextEditingController priceController = TextEditingController(
        text: product['price'].toString());
    final TextEditingController stockController = TextEditingController(
        text: product['stock'].toString());

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Modifier l'article",
              style: TextStyle(fontWeight: FontWeight.bold)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                      labelText: "Nom du produit"),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: priceController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                      labelText: "Prix (FCFA)", suffixText: "CFA"),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: stockController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                      labelText: "Quantité en stock"),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                  "Annuler", style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              onPressed: () {
                // Mise à jour de la liste locale
                setState(() {
                  myProducts[index]['name'] = nameController.text;
                  myProducts[index]['price'] = int.parse(priceController.text);
                  myProducts[index]['stock'] = int.parse(stockController.text);
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Produit mis à jour !")),
                );
              },
              child: const Text(
                  "ENREGISTRER", style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }
}
