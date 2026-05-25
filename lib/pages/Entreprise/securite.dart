import 'package:flutter/material.dart';

class CompanySecurityScreen extends StatefulWidget {
  const CompanySecurityScreen({super.key});

  @override
  State<CompanySecurityScreen> createState() => _CompanySecurityScreenState();
}

class _CompanySecurityScreenState extends State<CompanySecurityScreen> {
  bool _obscureOld = true;
  bool _obscureNew = true;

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
          "Sécurité & Identifiants",
          style: TextStyle(color: Color(0xFF1E1E1E), fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // SECTION 1 : IDENTIFIANT DE CONNEXION
              const Text("Identifiants de l'espace Pro", style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.grey)),
              const SizedBox(height: 12),
              _buildFieldLabel("Email de gestion de l'entreprise"),
              Container(
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey.shade100)),
                child: const TextField(
                  style: TextStyle(fontSize: 14),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: "contact@technova.cd",
                    prefixIcon: Icon(Icons.alternate_email_rounded, color: Color(0xFF0A4D3C), size: 20),
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  ),
                ),
              ),

              const SizedBox(height: 28),
              const Divider(height: 1),
              const SizedBox(height: 24),

              // SECTION 2 : MOT DE PASSE
              const Text("Changement de clé d'accès", style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.grey)),
              const SizedBox(height: 16),

              _buildFieldLabel("Mot de passe actuel professionnel"),
              _buildPasswordField(
                hint: "Entrez votre clé de sécurité actuelle",
                isObscured: _obscureOld,
                onToggle: () => setState(() => _obscureOld = !_obscureOld),
              ),
              const SizedBox(height: 18),

              _buildFieldLabel("Nouveau mot de passe pro"),
              _buildPasswordField(
                hint: "Minimum 8 caractères complexes",
                isObscured: _newPasswordObscureLogic(),
                onToggle: () => setState(() => _obscureNew = !_obscureNew),
              ),
              const SizedBox(height: 36),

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
                  child: const Text("Mettre à jour mes accès", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  bool _newPasswordObscureLogic() => _obscureNew;

  Widget _buildFieldLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF1E1E1E))),
    );
  }

  Widget _buildPasswordField({required String hint, required bool isObscured, required VoidCallback onToggle}) {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey.shade100)),
      child: TextField(
        obscureText: isObscured,
        style: const TextStyle(fontSize: 14),
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hint,
          hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 13),
          prefixIcon: const Icon(Icons.lock_outline_rounded, color: Color(0xFF0A4D3C), size: 20),
          suffixIcon: IconButton(
            icon: Icon(isObscured ? Icons.visibility_off_outlined : Icons.visibility_outlined, color: Colors.grey, size: 20),
            onPressed: onToggle,
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }
}