import 'package:flutter/material.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  // Variables pour basculer entre Connexion et Inscription
  bool isLogin = true;
  final _formKey = GlobalKey<FormState>();

  // Contrôleurs pour récupérer les données des champs
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _prenomController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  void _submit() {
    if (_formKey.currentState!.validate()) {
      // Ici, vous ajouterez votre logique Firebase ou API
      String message = isLogin ? "Connexion en cours..." : "Inscription réussie !";
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo ou Icône
                const Icon(Icons.shopping_bag_outlined, size: 80, color: Colors.orange),
                const SizedBox(height: 20),
                Text(
                  isLogin ? "Bon retour au Cameroun !" : "Créez votre compte",
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 30),

                // Champs Nom et Prénom (Affichés uniquement à l'inscription)
                if (!isLogin) ...[
                  _buildTextField(_nomController, "Nom", Icons.person),
                  const SizedBox(height: 15),
                  _buildTextField(_prenomController, "Prénom", Icons.person_outline),
                  const SizedBox(height: 15),
                ],

                // Champ Email
                _buildTextField(_emailController, "Email", Icons.email, keyboardType: TextInputType.emailAddress),
                const SizedBox(height: 15),

                // Champ Téléphone (Uniquement inscription)
                if (!isLogin) ...[
                  _buildTextField(_phoneController, "Numéro de paiement (Orange/MTN)", Icons.phone, keyboardType: TextInputType.phone),
                  const SizedBox(height: 15),
                ],

                // Champ Mot de passe
                _buildTextField(_passwordController, "Mot de passe", Icons.lock, isObscure: true),

                const SizedBox(height: 30),

                // Bouton Principal
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _submit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    child: Text(isLogin ? "SE CONNECTER" : "S'INSCRIRE"),
                  ),
                ),

                // Lien pour basculer entre login et signup
                TextButton(
                  onPressed: () => setState(() => isLogin = !isLogin),
                  child: Text(
                    isLogin ? "Pas de compte ? Inscrivez-vous" : "Déjà un compte ? Connectez-vous",
                    style: const TextStyle(color: Colors.blueGrey),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget réutilisable pour les champs de texte
  Widget _buildTextField(TextEditingController controller, String label, IconData icon,
      {bool isObscure = false, TextInputType keyboardType = TextInputType.text}) {
    return TextFormField(
      controller: controller,
      obscureText: isObscure,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        filled: true,
        fillColor: Colors.white,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) return "Ce champ est obligatoire";
        return null;
      },
    );
  }
}