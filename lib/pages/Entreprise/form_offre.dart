import 'package:flutter/material.dart';

class CreateJobScreen extends StatefulWidget {
  const CreateJobScreen({super.key});

  @override
  State<CreateJobScreen> createState() => _CreateJobScreenState();
}

class _CreateJobScreenState extends State<CreateJobScreen> {
  // Liste des villes de la RDC pour notre menu déroulant
  final List<String> rdcCities = ["Kinshasa", "Lubumbashi", "Goma", "Bukavu", "Kisangani", "Matadi"];
  String? selectedCity = "Kinshasa";

  // Type de contrat
  final List<String> contractTypes = ["Plein temps", "Partiel", "Freelance", "Stage"];
  int selectedContractIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA), // Fond très clair moderne
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F9FA),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF1E1E1E), size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Créer une offre",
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
              // Guide textuel discret
              Text(
                "Remplissez les détails du poste pour attirer les meilleurs talents.",
                style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
              ),
              const SizedBox(height: 24),

              // ================= CHAMP 1 : TITRE DU POSTE =================
              _buildInputLabel("Titre de l'offre"),
              _buildCustomTextField(
                hintText: "Ex: Développeur Flutter Mobile",
                icon: Icons.work_outline_rounded,
              ),
              const SizedBox(height: 20),

              // ================= CHAMP 2 : TYPE DE CONTRAT (CHIPS) =================
              _buildInputLabel("Type de contrat"),
              SizedBox(
                height: 38,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: contractTypes.length,
                  itemBuilder: (context, index) {
                    bool isSelected = selectedContractIndex == index;
                    return GestureDetector(
                      onTap: () => setState(() => selectedContractIndex = index),
                      child: Container(
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 18),
                        decoration: BoxDecoration(
                          color: isSelected ? const Color(0xFF0A4D3C) : Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected ? Colors.transparent : Colors.grey.shade200,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            contractTypes[index],
                            style: TextStyle(
                              color: isSelected ? Colors.white : Colors.grey.shade600,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),

              // ================= CHAMP 3 : VILLE (MENU DÉROULANT) =================
              _buildInputLabel("Lieu (RDC)"),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.shade100),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: selectedCity,
                    isExpanded: true,
                    icon: const Icon(Icons.keyboard_arrow_down_rounded, color: Colors.grey),
                    items: rdcCities.map((String city) {
                      return DropdownMenuItem<String>(
                        value: city,
                        child: Text(city, style: const TextStyle(fontSize: 14, color: Color(0xFF1E1E1E))),
                      );
                    }).toList(),
                    onChanged: (newValue) {
                      setState(() {
                        selectedCity = newValue;
                      });
                    },
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // ================= CHAMP 4 : SALAIRE (OPTIONNEL) =================
              _buildInputLabel("Salaire mensuel (USD)"),
              _buildCustomTextField(
                hintText: "Ex: 800 - 1200",
                icon: Icons.payments_outlined,
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 20),

              // ================= CHAMP 5 : DESCRIPTION =================
              _buildInputLabel("Description du poste"),
              _buildCustomTextField(
                hintText: "Décrivez les missions, l'environnement de travail et les technologies utilisées...",
                icon: Icons.description_outlined,
                maxLines: 4,
              ),
              const SizedBox(height: 32),

              // ================= BOUTON DE VALIDATION PREMIUM =================
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    // Côté Front : On simule juste le retour en arrière après validation
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0A4D3C), // Couleur signature
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    "Publier l'offre",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // Petit composant réutilisable pour les titres des champs
  Widget _buildInputLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Color(0xFF1E1E1E),
        ),
      ),
    );
  }

  // Composant graphique pour avoir des zones de saisie uniformes et minimalistes
  Widget _buildCustomTextField({
    required String hintText,
    required IconData icon,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: TextField(
        maxLines: maxLines,
        keyboardType: keyboardType,
        style: const TextStyle(fontSize: 14),
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hintText,
          hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
          prefixIcon: Icon(icon, color: const Color(0xFF0A4D3C), size: 22),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }
}