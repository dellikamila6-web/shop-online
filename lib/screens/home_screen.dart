import 'package:flutter/material.dart';
import 'package:shop_online/screens/product_detail_screen.dart';
import 'package:shop_online/screens/profile_screen.dart';
import 'package:shop_online/screens/stock_managment_screen.dart';
import 'my_orders_screen.dart';
import 'add_product_screen.dart';
import 'notifications_screen.dart'; // N'oublie pas l'import !

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Liste source (allProducts)
  final List<Map<String, dynamic>> allProducts = [
    {"name": "iPhone 13 Pro", "price": 450000, "img": "https://picsum.photos/200", "cat": "Électronique"},
    {"name": "Basket Nike", "price": 35000, "img": "https://picsum.photos/201", "cat": "Mode"},
    {"name": "Sac de riz 25kg", "price": 17500, "img": "https://picsum.photos/202", "cat": "Alimentation"},
    {"name": "Huile Diama", "price": 1250, "img": "https://picsum.photos/203", "cat": "Alimentation"},
    {"name": "Samsung S22", "price": 310000, "img": "https://picsum.photos/204", "cat": "Électronique"},
    {"name": "Perruque brésilienne", "price": 85000, "img": "https://picsum.photos/205", "cat": "Beauté"},
  ];

  List<Map<String, dynamic>> displayedProducts = [];
  String selectedCategory = "Tous"; // Catégorie active

  @override
  void initState() {
    super.initState();
    displayedProducts = allProducts;
  }

  // --- LOGIQUE DE FILTRE (RECHERCHE + CATEGORIE) ---
  void _filterProducts(String query, String category) {
    setState(() {
      selectedCategory = category;
      displayedProducts = allProducts.where((product) {
        final matchesQuery = product["name"].toLowerCase().contains(query.toLowerCase());
        final matchesCategory = category == "Tous" || product["cat"] == category;
        return matchesQuery && matchesCategory;
      }).toList();
    });
  }

  // --- FONCTION POUR ALLER A L'AJOUT ET RECUPERER LE PRODUIT ---
  void _navigateToAddProduct() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddProductScreen()),
    );

    // Si le résultat n'est pas nul, on ajoute à la liste
    if (result != null && result is Map<String, dynamic>) {
      setState(() {
        allProducts.add(result);
        displayedProducts = allProducts; // Rafraîchir l'affichage
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Dans le widget Scaffold de ton HomeScreen
      appBar: AppBar(
        title: const Text("Marché Express 🇨🇲", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.orange,
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_none, color: Colors.white),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const NotificationsScreen()),
                  );
                },
              ),
              // Le petit badge rouge
              Positioned(
                right: 11,
                top: 11,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  constraints: const BoxConstraints(minWidth: 14, minHeight: 14),
                  child: const Text(
                    '2', // Nombre de notifications
                    style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
              )
            ],
          ),
        ],
      ),
      drawer: _buildDrawer(), // Code du drawer déplacé en bas pour plus de clarté
      body: Column(
        children: [
          // BARRE DE RECHERCHE
          Container(
            padding: const EdgeInsets.all(15),
            color: Colors.orange,
            child: TextField(
              onChanged: (value) => _filterProducts(value, selectedCategory),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                hintText: "Rechercher un article...",
                prefixIcon: const Icon(Icons.search, color: Colors.orange),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
              ),
            ),
          ),

          // BARRE DES CATEGORIES (HORIZONTALE)
          SizedBox(
            height: 60,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              children: ["Tous", "Électronique", "Mode", "Alimentation", "Beauté"].map((cat) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: ChoiceChip(
                    label: Text(cat),
                    selected: selectedCategory == cat,
                    onSelected: (bool selected) {
                      _filterProducts("", selected ? cat : "Tous");
                    },
                    selectedColor: Colors.orange,
                    labelStyle: TextStyle(color: selectedCategory == cat ? Colors.white : Colors.black),
                  ),
                );
              }).toList(),
            ),
          ),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: Align(alignment: Alignment.centerLeft, child: Text("Nos Produits", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
          ),

          // GRILLE DE PRODUITS
          Expanded(
            child: displayedProducts.isNotEmpty
                ? GridView.builder(
              padding: const EdgeInsets.all(15),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
              ),
              itemCount: displayedProducts.length,
              itemBuilder: (context, index) => _buildProductCard(index),
            )
                : const Center(child: Text("Aucun produit trouvé.", style: TextStyle(fontSize: 18))),
          ),
        ],
      ),
    );
  }

  // --- LE DRAWER (Modifié pour l'ajout) ---
  Widget _buildDrawer() {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(color: Colors.orange),
            accountName: const Text("Utilisateur Camerounais", style: TextStyle(fontWeight: FontWeight.bold)),
            accountEmail: const Text("user@email.cm"),
            currentAccountPicture: GestureDetector(
              onTap: () {
                Navigator.pop(context); // Ferme le menu
                Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfileScreen()));
              },
              child: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 50, color: Colors.orange),
              ),
            ),
          ),
          // --- SECTION ACHETEUR (VISIBLE PAR TOUS) ---
          ListTile(
            leading: const Icon(Icons.home, color: Colors.orange),
            title: const Text("Accueil / Boutique"),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.shopping_bag, color: Colors.orange),
            title: const Text("Mes Commandes (Suivi)"),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (context) => const MyOrdersScreen()));
            },
          ),

          const Divider(), // Ligne de séparation physique

          // --- SECTION COMMERÇANT (GESTION) ---
          const Padding(
            padding: EdgeInsets.only(left: 16, top: 10, bottom: 5),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text("ESPACE VENDEUR", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 12)),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.add_business, color: Colors.green),
            title: const Text("Ajouter un Produit"),
            onTap: () {
              Navigator.pop(context);
              _navigateToAddProduct();
            },
          ),
          ListTile(
            leading: const Icon(Icons.inventory_2, color: Colors.blue),
            title: const Text("Gérer mon Stock"),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (context) => const StockManagementScreen()));
            },
          ),

          const Spacer(), // Pousse le reste vers le bas

          const Divider(),
          ListTile(
            leading: const Icon(Icons.exit_to_app, color: Colors.red),
            title: const Text("Déconnexion"),
            onTap: () {
              // Ici tu mettras ta logique de déconnexion
            },
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  // Ton widget _buildProductCard reste le même que celui que tu m'as envoyé.
  Widget _buildProductCard(int index) {
    // ... garde ton code de buildProductCard ici ...
    return InkWell(
      // (ton code actuel)
    );
  }
}