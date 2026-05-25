import 'package:flutter/material.dart';

import 'inscription_p3.dart';

class CandidateSignup2Screen extends StatefulWidget {
  const CandidateSignup2Screen({super.key});

  @override
  State<CandidateSignup2Screen> createState() => _CandidateSignup2ScreenState();
}

class _CandidateSignup2ScreenState extends State<CandidateSignup2Screen> {
  // Variable pour stocker la valeur sélectionnée dans le Dropdown
  String? _selectedNiveauEtudes;

  // Liste des niveaux d'études pour le Dropdown
  final List<String> _niveauxOptions = [
    'Graduat 1 / Licence 1',
    'Graduat 2 / Licence 2',
    'Graduat 3 / Licence 3',
    'Master 1',
    'Master 2',
    'Doctorat',
    'Autre formation / Certifié',
  ];

  // TODO: [ÉQUIPE LOGIQUE] Déclarer les TextEditingController pour cette étape
  // final TextEditingController _institutionController = TextEditingController();
  // final TextEditingController _domaineController = TextEditingController();
  // final TextEditingController _anneeObtentionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F3), // Même fond harmonieux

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
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            icon: const Icon(
                              Icons.arrow_back,
                              color: Color(0xFF014737),
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        const Text(
                          "Inscription Candidat",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF081C15),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    // STEPPER (Les étapes 1 et 2 sont maintenant actives)
                    Row(
                      children: [
                        buildStep(active: true, number: "1"),
                        buildLine(active: true), // Ligne colorée en vert émeraude
                        buildStep(active: true, number: "2"), // Étape actuelle active
                        buildLine(),
                        buildStep(number: "3"),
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
                      "Parcours Académique",
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF014737),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Étape 2 sur 6",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 30),

                    // --- CHAMP 1 : NIVEAU D'ÉTUDES (DROPDOWN STYLISÉ) ---
                    buildLabel("Niveau d'études actuel *"),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: _selectedNiveauEtudes,
                      hint: const Text(
                        "Sélectionnez votre niveau",
                        style: TextStyle(color: Color(0xFF9CA3AF), fontWeight: FontWeight.normal),
                      ),
                      icon: const Icon(Icons.keyboard_arrow_down_rounded, color: Color(0xFF014737), size: 28),
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF111111)),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xFFF1F3F2),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(color: Color(0xFFD6D9D7)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(color: Color(0xFF014737), width: 2),
                        ),
                      ),
                      items: _niveauxOptions.map((String niveau) {
                        return DropdownMenuItem<String>(
                          value: niveau,
                          child: Text(niveau),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        setState(() {
                          _selectedNiveauEtudes = newValue;
                        });
                      },
                    ),

                    const SizedBox(height: 22),

                    // --- CHAMP 2 : INSTITUTION / UNIVERSITÉ ---
                    buildLabel("Université / École *"),
                    const SizedBox(height: 8),
                    buildInputField(
                      hint: "Ex: Université de Kinshasa (UNIKIN)",
                      icon: Icons.school_outlined,
                      // TODO: Associer votre controller : controller: _institutionController,
                    ),

                    const SizedBox(height: 22),

                    // --- CHAMP 3 : DOMAINE D'ÉTUDES ---
                    buildLabel("Option / Domaine d'études *"),
                    const SizedBox(height: 8),
                    buildInputField(
                      hint: "Ex: Informatique / Génie Logiciel",
                      icon: Icons.architecture_rounded,
                      // TODO: Associer votre controller : controller: _domaineController,
                    ),

                    const SizedBox(height: 22),

                    // --- CHAMP 4 : ANNÉE D'OBTENTION OU EN COURS ---
                    buildLabel("Année d'obtention (ou prévue) *"),
                    const SizedBox(height: 8),
                    buildInputField(
                      hint: "Ex: 2026",
                      icon: Icons.calendar_today_outlined,
                      keyboardType: TextInputType.number,
                      // TODO: Associer votre controller : controller: _anneeObtentionController,
                    ),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),

            // BOUTON SUIVANT FIXÉ EN BAS
            Container(
              padding: const EdgeInsets.fromLTRB(18, 10, 18, 24),
              color: const Color(0xFFF5F5F3),
              child: SizedBox(
                width: double.infinity,
                height: 62,
                child: ElevatedButton(
                  onPressed: () {
                    // TODO: [LOGIQUE] Vérifier que les informations académiques ne sont pas vides

                    // TODO: [NAVIGATION] Brancher la route vers candidate-signup-3
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const CandidateSignup3Screen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF014737),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Suivant",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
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

  // LABEL
  Widget buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: Color(0xFF1F2937),
      ),
    );
  }

  // INPUT
  Widget buildInputField({
    String? hint,
    IconData? icon,
    TextInputType keyboardType = TextInputType.text,
    TextEditingController? controller,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF111111)),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(
          color: Color(0xFF9CA3AF),
          fontWeight: FontWeight.normal,
        ),
        prefixIcon: icon != null
            ? Icon(
          icon,
          color: const Color(0xFF9CA3AF),
        )
            : null,
        filled: true,
        fillColor: const Color(0xFFF1F3F2),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 22,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: Color(0xFFD6D9D7),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: Color(0xFFD6D9D7),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: Color(0xFF014737),
            width: 2,
          ),
        ),
      ),
    );
  }

  // STEP CIRCLE
  Widget buildStep({
    required String number,
    bool active = false,
  }) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: active ? const Color(0xFF014737) : const Color(0xFFE5E7EB),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          number,
          style: TextStyle(
            color: active ? Colors.white : Colors.grey,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  // LIGNE ENTRE LES ÉTAPES (Modifiée pour accepter un état actif)
  Widget buildLine({bool active = false}) {
    return Expanded(
      child: Container(
        height: 1,
        color: active ? const Color(0xFF014737) : const Color(0xFFD1D5DB),
      ),
    );
  }
}