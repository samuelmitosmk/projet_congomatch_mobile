import 'package:flutter/material.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F9FA),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF1E1E1E), size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Sécurité",
          style: TextStyle(color: Color(0xFF1E1E1E), fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
      ),
      // AJOUT DU SINGLECHILDSCROLLVIEW ICI POUR RENDRE LA PAGE SCROLLABLE
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(), // Effet de rebond fluide iOS/Android
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Votre mot de passe doit contenir au moins 8 caractères avec des chiffres et des lettres.",
                style: TextStyle(color: Colors.grey.shade600, fontSize: 13, height: 1.4),
              ),
              const SizedBox(height: 24),

              _buildFieldLabel("Mot de passe actuel"),
              _buildPasswordField(hint: "Entrez votre mot de passe actuel"),
              const SizedBox(height: 18),

              _buildFieldLabel("Nouveau mot de passe"),
              _buildPasswordField(hint: "Entrez le nouveau mot de passe"),
              const SizedBox(height: 18),

              _buildFieldLabel("Confirmer le nouveau mot de passe"),
              _buildPasswordField(hint: "Répétez le nouveau mot de passe"),
              const SizedBox(height: 32),

              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0A4D3C),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 0,
                  ),
                  child: const Text(
                    "Mettre à jour le mot de passe",
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              // Un petit espace en bas pour s'assurer que le bouton ne colle pas au bord de l'écran lors du scroll
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFieldLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF1E1E1E))),
    );
  }

  Widget _buildPasswordField({required String hint}) {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey.shade100)),
      child: TextField(
        obscureText: true,
        style: const TextStyle(fontSize: 14),
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hint,
          hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 13),
          prefixIcon: const Icon(Icons.lock_outline_rounded, color: Color(0xFF0A4D3C), size: 20),
          suffixIcon: const Icon(Icons.visibility_off_outlined, color: Colors.grey, size: 20),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }
}