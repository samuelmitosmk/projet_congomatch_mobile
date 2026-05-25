import 'package:flutter/material.dart';

import 'inscription_p2.dart';

class CompanySignup1Screen extends StatefulWidget {
  const CompanySignup1Screen({super.key});

  @override
  State<CompanySignup1Screen> createState() => _CompanySignup1ScreenState();
}

class _CompanySignup1ScreenState extends State<CompanySignup1Screen> {
  // Valeur par défaut pour le menu déroulant du secteur
  String? _secteurSelectionne;

  // --- LISTE DES SECTEURS D'ACTIVITÉ ---
  final List<String> _secteurs = [
    'Informatique / Technologie',
    'Banque / Finance',
    'Télécommunications',
    'Logistique / Transport',
    'Mines / Énergie',
    'Construction / BTP',
    'Santé / Pharmaceutique',
    'Autre'
  ];

  // TODO: [ÉQUIPE LOGIQUE] Déclarer vos controllers pour récupérer les saisies
  // final TextEditingController _nomEntrepriseController = TextEditingController();
  // final TextEditingController _siegeController = TextEditingController();
  // final TextEditingController _siteWebController = TextEditingController();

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
                          "Inscription Entreprise",
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: Color(0xFF081C15)),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    // STEPPER RECONFIGURÉ À 5 ÉTAPES
                    Row(
                      children: [
                        buildStep(active: true, number: "1"),
                        buildLine(),
                        buildStep(number: "2"),
                        buildLine(),
                        buildStep(number: "3"),
                        buildLine(),
                        buildStep(number: "4"),
                        buildLine(),
                        buildStep(number: "5"),
                        buildLine(),
                        buildStep(number: "5"),
                        buildLine(),
                        buildStep(number: "6"),
                      ],
                    ),

                    const SizedBox(height: 28),

                    // TITRE DE LA PAGE
                    const Text(
                      "Identité de l'entreprise",
                      style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800, color: Color(0xFF014737)),
                    ),
                    const SizedBox(height: 8),
                    const Text("Étape 1 sur 6", style: TextStyle(fontSize: 16, color: Colors.grey)),

                    const SizedBox(height: 30),

                    // --- 1. NOM DE L'ENTREPRISE ---
                    buildLabel("Nom de l'entreprise *"),
                    const SizedBox(height: 8),
                    buildInputField(
                      hint: "Ex: CongoMatch Tech SAS",
                      icon: Icons.business_rounded,
                    ),

                    const SizedBox(height: 22),

                    // --- 2. SIÈGE SOCIAL ---
                    buildLabel("Siège social *"),
                    const SizedBox(height: 8),
                    buildInputField(
                      hint: "Ex: Kinshasa, Gombe",
                      icon: Icons.location_on_outlined,
                    ),

                    const SizedBox(height: 22),

                    // --- 3. SECTEUR D'ACTIVITÉ (Dropdown) ---
                    buildLabel("Secteur d'activité *"),
                    const SizedBox(height: 8),
                    buildDropdownField(
                      hint: "Sélectionnez votre secteur",
                      value: _secteurSelectionne,
                      items: _secteurs,
                      onChanged: (value) {
                        setState(() {
                          _secteurSelectionne = value;
                        });
                      },
                    ),

                    const SizedBox(height: 22),

                    // --- 4. SITE WEB (OPTIONNEL) ---
                    buildLabel("Site web (Optionnel)"),
                    const SizedBox(height: 8),
                    buildInputField(
                      hint: "Ex: www.congomatch.com",
                      icon: Icons.language_rounded,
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
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context)=>CompanySignup2Screen())
                    );
                    // TODO: [NAVIGATION] Direction company-signup-2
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

  // --- WIDGETS COMPOSANTS ---

  Widget buildLabel(String text) => Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF1F2937)));

  Widget buildInputField({String? hint, IconData? icon}) {
    return TextField(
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

  Widget buildDropdownField({
    required String hint,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return DropdownButtonFormField<String>(
      value: value,
      hint: Text(hint, style: const TextStyle(color: Color(0xFF9CA3AF), fontWeight: FontWeight.normal)),
      style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF111111), fontSize: 16),
      icon: const Icon(Icons.keyboard_arrow_down_rounded, color: Color(0xFF014737)),
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color(0xFFF1F3F2),
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Color(0xFFD6D9D7))),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Color(0xFFD6D9D7))),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Color(0xFF014737), width: 2)),
      ),
      items: items.map((String item) {
        return DropdownMenuItem<String>(
          value: item,
          child: Text(item),
        );
      }).toList(),
      onChanged: onChanged,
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

  Widget buildLine() {
    return Expanded(child: Container(height: 1, color: const Color(0xFFD1D5DB)));
  }
}