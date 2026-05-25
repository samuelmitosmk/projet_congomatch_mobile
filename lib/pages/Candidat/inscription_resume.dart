import 'package:flutter/material.dart';

import 'inscription_felicitation.dart';

class CandidateSignupSummaryScreen extends StatefulWidget {
  const CandidateSignupSummaryScreen({super.key});

  @override
  State<CandidateSignupSummaryScreen> createState() => _CandidateSignupSummaryScreenState();
}

class _CandidateSignupSummaryScreenState extends State<CandidateSignupSummaryScreen> {

  // TODO: [ÉQUIPE LOGIQUE] Récupérer ici toutes les variables des étapes 1 à 6
  // Pour l'exemple, j'utilise des données fictives ("Mock Data")
  final String _nomComplet = "Samuel Katumbayi";
  final String _email = "samuel.k@example.com";
  final String _phone = "+243 81 234 5678";
  final String _localisation = "Kinshasa, Gombe";
  final String _niveau = "Licence 3 - Génie Logiciel";
  final String _ecole = "Université de Kinshasa (UNIKIN)";
  final String _poste = "Développeur Mobile Stagiaire";
  final List<String> _skills = ['Flutter', 'Dart', 'Firebase', 'UI/UX'];
  final List<String> _langues = ['Français', 'Anglais', 'Lingala'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F3), // Fond gris clair CongoMatch

      body: SafeArea(
        child: Column(
          children: [
            // --- HEADER & PROGRESS BAR ---
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IconButton(
                    padding: EdgeInsets.zero,
                    alignment: Alignment.centerLeft,
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back, size: 30, color: Colors.black),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Vérifiez votre profil",
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: Color(0xFF014737)),
                  ),
                  const SizedBox(height: 15),
                  // Barre de progression grise élégante
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: const LinearProgressIndicator(
                      value: 1.0, // Remplie à 100%
                      minHeight: 8,
                      backgroundColor: Color(0xFFE5E7EB), // Gris neutre
                      valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF014737)),
                    ),
                  ),
                ],
              ),
            ),

            // --- CONTENU SCROLLABLE ---
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    const SizedBox(height: 20),

                    // 1. CARTE PHOTO & IDENTITÉ
                    _buildSummaryCard(
                      child: Row(
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              color: const Color(0xFF014737),
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 3),
                            ),
                            child: const Icon(Icons.person, color: Colors.white, size: 40),
                          ),
                          const SizedBox(width: 18),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(_nomComplet, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Color(0xFF111111))),
                                const SizedBox(height: 4),
                                Text(_email, style: TextStyle(color: Colors.grey.shade600, fontWeight: FontWeight.w500)),
                                Text(_phone, style: TextStyle(color: Colors.grey.shade600)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    // 2. SECTION INFORMATIONS PERSONNELLES
                    _buildSectionHeader("Informations Personnelles", Icons.location_on_outlined),
                    _buildSummaryCard(
                      child: Column(
                        children: [
                          _buildDataRow("Localisation", _localisation),
                          _buildDataRow("Nationalité", "Congolaise (RDC)"),
                        ],
                      ),
                    ),

                    // 3. SECTION ACADÉMIQUE
                    _buildSectionHeader("Parcours Académique", Icons.school_outlined),
                    _buildSummaryCard(
                      child: Column(
                        children: [
                          _buildDataRow("Niveau", _niveau),
                          _buildDataRow("Institution", _ecole),
                        ],
                      ),
                    ),

                    // 4. SECTION PROFESSIONNELLE
                    _buildSectionHeader("Expérience & Projets", Icons.work_outline),
                    _buildSummaryCard(
                      child: Column(
                        children: [
                          _buildDataRow("Dernier Poste", _poste),
                          const SizedBox(height: 12),
                          const Text(
                            "Description : Développement d'interfaces modernes et intégration d'API pour le projet CongoMatch.",
                            style: TextStyle(fontSize: 14, color: Color(0xFF5F6368), height: 1.4),
                          ),
                        ],
                      ),
                    ),

                    // 5. SKILLS & LANGUES (AFFICHAGE EN HTAGS)
                    _buildSectionHeader("Compétences & Langues", Icons.star_border),
                    _buildSummaryCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: _skills.map((s) => _buildMiniTag(s, isSkill: true)).toList(),
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 12),
                            child: Divider(),
                          ),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: _langues.map((l) => _buildMiniTag(l, isSkill: false)).toList(),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),

            // --- BOUTON FINAL : CONFIRMER ---
            Container(
              padding: const EdgeInsets.fromLTRB(18, 15, 18, 30),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20)],
              ),
              child: SizedBox(
                width: double.infinity,
                height: 65,
                child: ElevatedButton(
                  onPressed: () {
                    // TODO: [LOGIQUE] Soumission finale vers la base de données
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context)=>CandidateSignupSuccessScreen())
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF014737),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    elevation: 0,
                  ),
                  child: const Text(
                    "Confirmer et Terminer",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- WIDGETS D'AIDE (PRIVATE HELPERS) ---

  Widget _buildSectionHeader(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(top: 25, bottom: 12, left: 5),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF014737), size: 22),
          const SizedBox(width: 10),
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF014737))),
        ],
      ),
    );
  }

  Widget _buildSummaryCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE7E3DD), width: 1),
      ),
      child: child,
    );
  }

  Widget _buildDataRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Color(0xFF9CA3AF), fontWeight: FontWeight.w500)),
          Text(value, style: const TextStyle(color: Color(0xFF111111), fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }

  Widget _buildMiniTag(String text, {required bool isSkill}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isSkill ? const Color(0xFFE7EFEC) : Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF014737).withOpacity(0.2)),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xFF014737)),
      ),
    );
  }
}