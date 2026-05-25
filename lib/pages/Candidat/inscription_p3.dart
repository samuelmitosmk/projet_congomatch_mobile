import 'package:flutter/material.dart';

import 'inscription_p4.dart';

class CandidateSignup3Screen extends StatefulWidget {
  const CandidateSignup3Screen({super.key});

  @override
  State<CandidateSignup3Screen> createState() => _CandidateSignup3ScreenState();
}

class _CandidateSignup3ScreenState extends State<CandidateSignup3Screen> {
  bool _enPosteActuel = false;

  // Le contrôleur pour récupérer le texte saisi dans la boîte de dialogue "+ Autre"
  final TextEditingController _customCompetenceController = TextEditingController();

  // --- LISTE DES COMPÉTENCES DISPONIBLES ---
  final List<String> _competencesDisponibles = [
    'Dart', 'Flutter', 'Firebase', 'Git', 'Linux',
    'UI/UX Design', 'Figma'
  ];

  // --- COMPÉTENCES SÉLECTIONNÉES ---
  final List<String> _selectedCompetences = [];

  @override
  void dispose() {
    _customCompetenceController.dispose();
    super.dispose();
  }

  // --- FONCTION POUR AFFICHER LA BOITE DE DIALOGUE D'AJOUT ---
  void _showAddCompetenceDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFFF5F5F3),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text(
            "Ajouter une compétence",
            style: TextStyle(fontWeight: FontWeight.w800, color: Color(0xFF014737)),
          ),
          content: TextField(
            controller: _customCompetenceController,
            autofocus: true,
            style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF111111)),
            decoration: InputDecoration(
              hintText: "Ex: Docker, Methodology Agile...",
              hintStyle: const TextStyle(color: Color(0xFF9CA3AF), fontWeight: FontWeight.normal),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: Color(0xFFD6D9D7)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: Color(0xFF014737), width: 2),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                _customCompetenceController.clear();
                Navigator.pop(context);
              },
              child: const Text("Annuler", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w600)),
            ),
            ElevatedButton(
              onPressed: () {
                String newSkill = _customCompetenceController.text.trim();
                if (newSkill.isNotEmpty) {
                  setState(() {
                    // Si elle n'existe pas encore dans la liste globale, on l'ajoute
                    if (!_competencesDisponibles.contains(newSkill)) {
                      _competencesDisponibles.add(newSkill);
                    }
                    // On la sélectionne automatiquement si ce n'est pas déjà fait
                    if (!_selectedCompetences.contains(newSkill)) {
                      _selectedCompetences.add(newSkill);
                    }
                  });
                  _customCompetenceController.clear();
                  Navigator.pop(context);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF014737),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text("Ajouter", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ],
        );
      },
    );
  }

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

                    // STEPPER
                    Row(
                      children: [
                        buildStep(active: true, number: "1"),
                        buildLine(active: true),
                        buildStep(active: true, number: "2"),
                        buildLine(active: true),
                        buildStep(active: true, number: "3"),
                        buildLine(),
                        buildStep(number: "4"),
                        buildLine(),
                        buildStep(number: "5"),
                        buildLine(),
                        buildStep(number: "6"),
                      ],
                    ),

                    const SizedBox(height: 28),

                    // TITRE
                    const Text(
                      "Expériences & Compétences",
                      style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800, color: Color(0xFF014737)),
                    ),
                    const SizedBox(height: 8),
                    const Text("Étape 3 sur 6", style: TextStyle(fontSize: 16, color: Colors.grey)),

                    const SizedBox(height: 30),

                    // --- CHAMP 1 : DERNIER POSTE ---
                    buildLabel("Dernier poste occupé (ou Stage)"),
                    const SizedBox(height: 8),
                    buildInputField(hint: "Ex: Développeur Flutter Stagiaire", icon: Icons.work_outline_rounded),

                    const SizedBox(height: 22),

                    // --- CHAMP 2 : ENTREPRISE ---
                    buildLabel("Entreprise / Organisation"),
                    const SizedBox(height: 8),
                    buildInputField(hint: "Ex: CongoMatch Tech ou Projet personnel", icon: Icons.business_outlined),

                    const SizedBox(height: 20),

                    // --- INTERRUPTEUR : POSTE ACTUEL ---
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "J'occupe actuellement ce poste",
                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xFF5F6368)),
                        ),
                        Switch(
                          value: _enPosteActuel,
                          activeColor: const Color(0xFF014737),
                          onChanged: (bool value) {
                            setState(() {
                              _enPosteActuel = value;
                            });
                          },
                        ),
                      ],
                    ),

                    const SizedBox(height: 28),

                    // --- COMPOSANT : SELECTION DES COMPÉTENCES ---
                    buildLabel("Vos compétences clés *"),
                    const SizedBox(height: 6),
                    const Text(
                      "Sélectionnez vos expertises ou ajoutez-en de nouvelles.",
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                    const SizedBox(height: 14),

                    // Wrap qui génère les tags + le bouton "+ Autre"
                    Wrap(
                      spacing: 10.0,
                      runSpacing: 10.0,
                      children: [
                        // Génération dynamique des compétences existantes
                        ..._competencesDisponibles.map((competence) {
                          final bool isSelected = _selectedCompetences.contains(competence);
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                if (isSelected) {
                                  _selectedCompetences.remove(competence);
                                } else {
                                  _selectedCompetences.add(competence);
                                }
                              });
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 150),
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                              decoration: BoxDecoration(
                                color: isSelected ? const Color(0xFF014737) : const Color(0xFFF1F3F2),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: isSelected ? const Color(0xFF014737) : const Color(0xFFD6D9D7),
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    competence,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: isSelected ? Colors.white : const Color(0xFF1F2937),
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
                        }),

                        // BOUTON DE COMPLEMENT D'HTAG : "+ Autre"
                        GestureDetector(
                          onTap: _showAddCompetenceDialog,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: const Color(0xFF014737), // Bordure émeraude pour attirer l'œil
                                width: 1.5,
                              ),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.add, size: 16, color: Color(0xFF014737)),
                                SizedBox(width: 4),
                                Text(
                                  "Autre",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF014737),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 32),

                    // --- CHAMP 4 : DESCRIPTION ---
                    buildLabel("Brève description de vos réalisations"),
                    const SizedBox(height: 8),
                    buildInputField(
                      hint: "Décrivez vos tâches ou vos projets académiques marquants...",
                      maxLines: 4,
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
                    // TODO: Passer à candidate-signup-4
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const CandidateSignup4Screen()),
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

  // Fonctions d'aide (buildLabel, buildInputField, buildStep, buildLine) identiques...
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