import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> notifications = [
      {
        "title": "Commande confirmée ✅",
        "body": "Votre achat de iPhone 13 Pro a été validé par le vendeur.",
        "time": "Il y a 10 min",
        "isRead": false
      },
      {
        "title": "Promo Flash ! 🔥",
        "body": "Le sac de riz 25kg est à -20% seulement aujourd'hui.",
        "time": "Il y a 2 heures",
        "isRead": false
      },
      {
        "title": "Bienvenue 🤝",
        "body": "Merci d'avoir rejoint Marché Express, la fierté du commerce local.",
        "time": "Hier",
        "isRead": true
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Notifications"),
        backgroundColor: Colors.orange,
      ),
      body: ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final note = notifications[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: note['isRead'] ? Colors.grey[200] : Colors.orange.withOpacity(0.1),
              child: Icon(
                note['isRead'] ? Icons.notifications_none : Icons.notifications_active,
                color: note['isRead'] ? Colors.grey : Colors.orange,
              ),
            ),
            title: Text(note['title'], style: TextStyle(fontWeight: note['isRead'] ? FontWeight.normal : FontWeight.bold)),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(note['body']),
                const SizedBox(height: 5),
                Text(note['time'], style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
            tileColor: note['isRead'] ? Colors.transparent : Colors.orange.withOpacity(0.05),
            onTap: () {
              // Logique pour marquer comme lu
            },
          );
        },
      ),
    );
  }
}