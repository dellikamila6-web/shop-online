import 'package:flutter/material.dart';

class PaymentSheet extends StatefulWidget {
  final double amount;
  const PaymentSheet({super.key, required this.amount});

  @override
  State<PaymentSheet> createState() => _PaymentSheetState();
}

class _PaymentSheetState extends State<PaymentSheet> {
  String? selectedOperator; // 'MTN' ou 'Orange'
  final TextEditingController _phoneController = TextEditingController();

  void _processPayment() {
    if (selectedOperator == null || _phoneController.text.length < 9) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Veuillez choisir un opérateur et un numéro valide")),
      );
      return;
    }

    // Simulation de l'appel API (Monetbil, Campay, etc.)
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(color: Colors.orange),
            const SizedBox(height: 20),
            Text("Validation sur votre téléphone $selectedOperator..."),
            const Text("Composez le #150# ou *126# si nécessaire."),
          ],
        ),
      ),
    );

    // Simulation d'un succès après 3 secondes
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pop(context); // Fermer le dialogue de chargement
      Navigator.pop(context); // Fermer la feuille de paiement
      _showSuccessDialog();
    });
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Icon(Icons.check_circle, color: Colors.green, size: 60),
        content: const Text("Paiement réussi ! Le vendeur a été notifié de votre commande."),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("OK")),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Finaliser l'achat", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text("Montant à payer : ${widget.amount} FCFA", style: const TextStyle(fontSize: 16, color: Colors.orange, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),

          const Text("Choisir votre opérateur :"),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _operatorCard("MTN", Colors.yellow[700]!, "MTN MoMo"),
              _operatorCard("Orange", Colors.orange[800]!, "Orange Money"),
            ],
          ),

          const SizedBox(height: 20),
          TextField(
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(
              hintText: "Ex: 6xx xxx xxx",
              labelText: "Numéro de téléphone",
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              prefixIcon: const Icon(Icons.phone_android),
            ),
          ),

          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: _processPayment,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
              child: const Text("PAYER MAINTENANT", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _operatorCard(String op, Color color, String label) {
    bool isSelected = selectedOperator == op;
    return GestureDetector(
      onTap: () => setState(() => selectedOperator = op),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.2) : Colors.grey[100],
          border: Border.all(color: isSelected ? color : Colors.transparent, width: 2),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          children: [
            Icon(Icons.account_balance_wallet, color: color, size: 30),
            Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}