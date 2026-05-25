import 'package:flutter/material.dart';

import 'inscription_p5.dart';

class CandidateSignup4Screen extends StatefulWidget {
  const CandidateSignup4Screen({super.key});

  @override
  State<CandidateSignup4Screen> createState() => _CandidateSignup4ScreenState();
}

class _CandidateSignup4ScreenState extends State<CandidateSignup4Screen> {

  // --- LISTE DES LANGUES (Modifiable) ---
  final List<String> _languesDisponibles = [
    'Français', 'Anglais', 'Lingala', 'Swahili', 'Kikongo', 'Tshiluba', 'Portugais', 'Chinois'
  ];

  // --- LANGUES SÉLECTIONNÉES ---
  final List<String> _selectedLanguages = [];

  // TODO: [ÉQUIPE LOGIQUE] Déclarer les TextEditingController pour les liens et la bio
  // final TextEditingController _linkedinController = TextEditingController();
  // final TextEditingController _portfolioController = TextEditingController();
  // final TextEditingController _bioController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F3),

      body: SafeArea(
        child: Column(
          children: [
            // CONTENU SCROLLABLE
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 18),

                    // HEADER
                    Row(
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: const Color(0xFFE7EFEC),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: IconButton(
                            padding: EdgeInsets.zero,
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.arrow_back, color: Color(0xFF014737)),
                          ),
                        ),
                        const SizedBox(width: 14),
                        const Text(
                          "Inscription Candidat",
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: Color(0xFF081C15)),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    // STEPPER (Les étapes 1, 2, 3 et 4 sont actives)
                    Row(
                      children: [
                        buildStep(active: true, number: "1"),
                        buildLine(active: true),
                        buildStep(active: true, number: "2"),
                        buildLine(active: true),
                        buildStep(active: true, number: "3"),
                        buildLine(active: true), // Ligne 3-4 active
                        buildStep(active: true, number: "4"), // Étape 4 active
                        buildLine(),
                        buildStep(number: "5"),
                        buildLine(),
                        buildStep(number: "6"),
                      ],
                    ),

                    const SizedBox(height: 28),

                    // TITRE
                    const Text(
                      "Langues & Liens",
                      style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800, color: Color(0xFF014737)),
                    ),
                    const SizedBox(height: 8),
                    const Text("Étape 4 sur 6", style: TextStyle(fontSize: 16, color: Colors.grey)),

                    const SizedBox(height: 30),

                    // --- SECTION 1 : LANGUES (HTags) ---
                    buildLabel("Langues maîtrisées *"),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 10.0,
                      runSpacing: 10.0,
                      children: _languesDisponibles.map((langue) {
                        final bool isSelected = _selectedLanguages.contains(langue);
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              isSelected ? _selectedLanguages.remove(langue) : _selectedLanguages.add(langue);
                            });
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 150),
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            decoration: BoxDecoration(
                              color: isSelected ? const Color(0xFF014737) : const Color(0xFFF1F3F2),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: isSelected ? const Color(0xFF014737) : const Color(0xFFD6D9D7)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  langue,
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: isSelected ? Colors.white : const Color(0xFF1F2937)
                                  ),
                                ),
                                if (isSelected) ...[
                                  const SizedBox(width: 6),
                                  const Icon(Icons.check, size: 14, color: Colors.white),
                                ]
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 32),

                    // --- SECTION 2 : LIENS PROFESSIONNELS ---
                    buildLabel("Lien LinkedIn"),
                    const SizedBox(height: 8),
                    buildInputField(
                      hint: "linkedin.com/in/votre-nom",
                      icon: Icons.link_rounded,
                      // TODO: controller: _linkedinController,
                    ),

                    const SizedBox(height: 22),

                    buildLabel("Portfolio ou Site web"),
                    const SizedBox(height: 8),
                    buildInputField(
                      hint: "www.votre-portfolio.com",
                      icon: Icons.language_rounded,
                      // TODO: controller: _portfolioController,
                    ),

                    const SizedBox(height: 22),

                    // --- SECTION 3 : MINI BIO ---
                    buildLabel("Résumé professionnel (Bio) *"),
                    const SizedBox(height: 8),
                    buildInputField(
                      hint: "En quelques mots, parlez-nous de votre ambition...",
                      maxLines: 3,
                      // TODO: controller: _bioController,
                    ),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),

            // BOUTON SUIVANT
            Container(
              padding: const EdgeInsets.fromLTRB(18, 10, 18, 24),
              color: const Color(0xFFF5F5F3),
              child: SizedBox(
                width: double.infinity,
                height: 62,
                child: ElevatedButton(
                  onPressed: () {
                    // TODO: [ÉQUIPE LOGIQUE] Vérifier que langues et bio sont remplis
                    // TODO: [NAVIGATION] Direction candidate-signup-5
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const CandidateSignup5Screen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF014737),
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Suivant", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white)),
                      SizedBox(width: 8),
                      Icon(Icons.arrow_forward, color: Colors.white, size: 22),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Fonctions d'aide graphiques
  Widget buildLabel(String text) => Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF1F2937)));

  Widget buildInputField({String? hint, IconData? icon, int maxLines = 1}) {
    return TextField(
      maxLines: maxLines,
      style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF111111)),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Color(0xFF9CA3AF), fontWeight: FontWeight.normal),
        prefixIcon: icon != null ? Icon(icon, color: const Color(0xFF9CA3AF)) : null,
        filled: true,
        fillColor: const Color(0xFFF1F3F2),
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 22),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Color(0xFFD6D9D7))),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Color(0xFFD6D9D7))),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Color(0xFF014737), width: 2)),
      ),
    );
  }

  Widget buildStep({required String number, bool active = false}) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(color: active ? const Color(0xFF014737) : const Color(0xFFE5E7EB), shape: BoxShape.circle),
      child: Center(child: Text(number, style: TextStyle(color: active ? Colors.white : Colors.grey, fontWeight: FontWeight.bold, fontSize: 12))),
    );
  }

  Widget buildLine({bool active = false}) {
    return Expanded(child: Container(height: 1, color: active ? const Color(0xFF014737) : const Color(0xFFD1D5DB)));
  }
}