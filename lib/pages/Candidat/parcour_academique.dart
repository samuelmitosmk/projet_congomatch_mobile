import 'package:flutter/material.dart';

class AcademicPathScreen extends StatelessWidget {
  const AcademicPathScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Liste fictive d'études pour remplir le Front-End
    final List<Map<String, String>> education = [
      {
        "degree": "Licence en Informatique (L3)",
        "school": "Université de Kinshasa (UNIKIN)",
        "period": "2023 - Présent",
      },
      {
        "degree": "Certification Linux Essentials",
        "school": "NDG Linux Unlocked / LPI",
        "period": "2025",
      },
      {
        "degree": "Diplôme d'État (Option Info)",
        "school": "Institut Local",
        "period": "2019 - 2022",
      },
    ];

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
          "Parcours académique",
          style: TextStyle(color: Color(0xFF1E1E1E), fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: education.length,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16),
        itemBuilder: (context, index) {
          final item = education[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 14),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.01), blurRadius: 6)],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: const Color(0xFFE8F2ED), borderRadius: BorderRadius.circular(12)),
                  child: const Icon(Icons.school_rounded, color: Color(0xFF0A4D3C), size: 22),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item['degree']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF1E1E1E))),
                      const SizedBox(height: 4),
                      Text(item['school']!, style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                      const SizedBox(height: 8),
                      Text(item['period']!, style: const TextStyle(color: Color(0xFFF5AE21), fontSize: 12, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
                Icon(Icons.edit_note_rounded, color: Colors.grey.shade400),
              ],
            ),
          );
        },
      ),

      // ================= BOUTON FLOTTANT CONNECTÉ AU FORMULAIRE =================
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // On appelle la fonction qui affiche le formulaire du bas
          _showAddEducationBottomSheet(context);
        },
        backgroundColor: const Color(0xFF0A4D3C),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  // ================= FORMULAIRE EN BOTTOM SHEET =================
  void _showAddEducationBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true, // Permet au formulaire de monter quand le clavier s'ouvre
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom, // Gestion dynamique du clavier
          ),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(28),
                topRight: Radius.circular(28),
              ),
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Petite barre de drag supérieure
                  Center(
                    child: Container(
                      width: 40,
                      height: 5,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Ajouter un parcours",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1E1E1E)),
                  ),
                  const SizedBox(height: 20),

                  // CHAMP 1 : DIPLOME
                  _buildFieldLabel("Diplôme ou Certification"),
                  _buildInputField(hint: "Ex: Licence 3 en Informatique, Certif LPI...", icon: Icons.school_outlined),
                  const SizedBox(height: 16),

                  // CHAMP 2 : ECOLE
                  _buildFieldLabel("Établissement / École"),
                  _buildInputField(hint: "Ex: UNIKIN, NDG Linux Unlocked...", icon: Icons.business_outlined),
                  const SizedBox(height: 16),

                  // CHAMP 3 : PERIODE
                  _buildFieldLabel("Année ou Période"),
                  _buildInputField(hint: "Ex: 2023 - Présent, Octobre 2025...", icon: Icons.calendar_today_outlined),
                  const SizedBox(height: 26),

                  // BOUTON DE VALIDATION
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context); // Ferme le formulaire après "Ajout"
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0A4D3C),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        elevation: 0,
                      ),
                      child: const Text(
                        "Ajouter au parcours",
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // Petits composants graphiques d'aide pour les labels et les inputs
  Widget _buildFieldLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 6),
      child: Text(
        label,
        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF1E1E1E)),
      ),
    );
  }

  Widget _buildInputField({required String hint, required IconData icon}) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: TextField(
        style: const TextStyle(fontSize: 14),
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hint,
          hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 13),
          prefixIcon: Icon(icon, color: const Color(0xFF0A4D3C), size: 18),
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        ),
      ),
    );
  }
}