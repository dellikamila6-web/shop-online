import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mon Profil"),
        backgroundColor: Colors.orange,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Photo de profil
            Center(
              child: Stack(
                children: [
                  const CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.orange,
                    child: CircleAvatar(
                      radius: 55,
                      backgroundImage: NetworkImage("https://picsum.photos/200"),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                      child: IconButton(
                        icon: const Icon(Icons.camera_alt, color: Colors.orange),
                        onPressed: () {},
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),
            const Text("Utilisateur Camerounais", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const Text("Douala, Cameroun", style: TextStyle(color: Colors.grey)),

            const SizedBox(height: 30),

            // Options de compte
            _buildProfileItem(Icons.person, "Informations Personnelles", "Modifier nom, email..."),
            _buildProfileItem(Icons.phone_android, "Numéro Mobile Money", "6xx xxx xxx"),
            _buildProfileItem(Icons.location_on, "Adresse de livraison", "Akwa, Rue de la Joie"),

            const Divider(),

            // Paramètres de l'app
            SwitchListTile(
              secondary: const Icon(Icons.dark_mode, color: Colors.purple),
              title: const Text("Mode Sombre"),
              value: _darkMode,
              onChanged: (val) => setState(() => _darkMode = val),
            ),

            _buildProfileItem(Icons.language, "Langue", "Français"),
            _buildProfileItem(Icons.help_outline, "Centre d'aide", "FAQ et Support"),

            const SizedBox(height: 20),
            TextButton(
              onPressed: () {},
              child: const Text("Supprimer mon compte", style: TextStyle(color: Colors.red)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileItem(IconData icon, String title, String subtitle) {
    return ListTile(
      leading: Icon(icon, color: Colors.orange),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {},
    );
  }
}