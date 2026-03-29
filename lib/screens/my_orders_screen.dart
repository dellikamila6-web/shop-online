import 'package:flutter/material.dart';

class MyOrdersScreen extends StatelessWidget {
  const MyOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Liste fictive de l'historique des achats
    final List<Map<String, dynamic>> myOrders = [
      {
        "id": "CMD-8921",
        "date": "02 Mars 2026",
        "item": "iPhone 13 Pro",
        "price": 450000,
        "status": "Livré",
        "color": Colors.green
      },
      {
        "id": "CMD-9045",
        "date": "Hier",
        "item": "Sac de riz 25kg",
        "price": 17500,
        "status": "En cours...",
        "color": Colors.orange
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Mes Commandes"),
        backgroundColor: Colors.orange,
      ),
      body: myOrders.isEmpty
          ? const Center(child: Text("Vous n'avez pas encore passé de commande."))
          : ListView.separated(
        padding: const EdgeInsets.all(15),
        itemCount: myOrders.length,
        separatorBuilder: (context, index) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final order = myOrders[index];
          return Card(
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Commande #${order['id']}",
                          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: order['color'].withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          order['status'],
                          style: TextStyle(color: order['color'], fontWeight: FontWeight.bold, fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 25),
                  Row(
                    children: [
                      const Icon(Icons.shopping_bag_outlined, color: Colors.orange),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          order['item'],
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Text(
                        "${order['price']} FCFA",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text("Date: ${order['date']}", style: const TextStyle(color: Colors.grey, fontSize: 13)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}