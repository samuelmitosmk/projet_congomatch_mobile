import 'package:flutter/material.dart';

class EditPersonalInfoScreen extends StatefulWidget {
  const EditPersonalInfoScreen({super.key});

  @override
  State<EditPersonalInfoScreen> createState() => _EditPersonalInfoScreenState();
}

class _EditPersonalInfoScreenState extends State<EditPersonalInfoScreen> {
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
          "Infos personnelles",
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
              // Avatar Éditable discret
              Center(
                child: Stack(
                  children: [
                    Container(
                      width: 90,
                      height: 90,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE8F2ED),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 3),
                      ),
                      child: const Center(
                        child: Icon(Icons.person_rounded, size: 44, color: Color(0xFF0A4D3C)),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(
                          color: Color(0xFF0A4D3C),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.camera_alt_outlined, color: Colors.white, size: 16),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // ================= CHAMP 1 : NOM =================
              _buildFieldLabel("Nom"),
              _buildInputField(hint: "Ex: Mbala", icon: Icons.badge_outlined),
              const SizedBox(height: 18),

              // ================= CHAMP 2 : POST-NOM =================
              _buildFieldLabel("Post-nom"),
              _buildInputField(hint: "Ex: Ndombasi", icon: Icons.badge_outlined),
              const SizedBox(height: 18),

              // ================= CHAMP 3 : PRÉNOM =================
              _buildFieldLabel("Prénom"),
              _buildInputField(hint: "Ex: Samuel", icon: Icons.person_outline_rounded),
              const SizedBox(height: 18),

              // ================= AUTRES CHAMPS EXISTANTS =================
              _buildFieldLabel("Numéro de téléphone"),
              _buildInputField(hint: "Ex: +243 812 345 678", icon: Icons.phone_android_rounded, keyboardType: TextInputType.phone),
              const SizedBox(height: 18),

              _buildFieldLabel("Adresse / Ville"),
              _buildInputField(hint: "Ex: Kinshasa, Gombe", icon: Icons.location_on_outlined),
              const SizedBox(height: 18),

              _buildFieldLabel("Bio professionnelle"),
              _buildInputField(
                hint: "Parlez brièvement de vos compétences et de ce que vous recherchez...",
                icon: Icons.article_outlined,
                maxLines: 4,
              ),
              const SizedBox(height: 32),

              // Bouton Enregistrer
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
                  child: const Text("Enregistrer les modifications", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 20),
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

  Widget _buildInputField({required String hint, required IconData icon, int maxLines = 1, TextInputType keyboardType = TextInputType.text}) {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey.shade100)),
      child: TextField(
        maxLines: maxLines,
        keyboardType: keyboardType,
        style: const TextStyle(fontSize: 14),
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hint,
          hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
          prefixIcon: Icon(icon, color: const Color(0xFF0A4D3C), size: 20),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }
}