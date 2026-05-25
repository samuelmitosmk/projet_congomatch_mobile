import 'package:flutter/material.dart';

import 'inscription_p3.dart';

class CompanySignup2Screen extends StatefulWidget {
  const CompanySignup2Screen({super.key});

  @override
  State<CompanySignup2Screen> createState() => _CompanySignup2ScreenState();
}

class _CompanySignup2ScreenState extends State<CompanySignup2Screen> {

  // TODO: [ÉQUIPE LOGIQUE] Déclarer vos controllers pour récupérer les numéros légaux
  // final TextEditingController _rccmController = TextEditingController();
  // final TextEditingController _idNationalController = TextEditingController();
  // final TextEditingController _impotController = TextEditingController();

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

                    // STEPPER (Les étapes 1 et 2 sont actives)
                    Row(
                      children: [
                        buildStep(active: true, number: "1"),
                        buildLine(active: true), // Ligne active entre 1 et 2
                        buildStep(active: true, number: "2"), // Étape 2 active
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

                    // TITRE DE LA PAGE
                    const Text(
                      "Références Légales",
                      style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800, color: Color(0xFF014737)),
                    ),
                    const SizedBox(height: 8),
                    const Text("Étape 2 sur 6", style: TextStyle(fontSize: 16, color: Colors.grey)),

                    const SizedBox(height: 30),

                    // --- 1. NUMÉRO RCCM ---
                    buildLabel("Numéro RCCM *"),
                    const SizedBox(height: 8),
                    buildInputField(
                      hint: "CD/KIN/RCCM/XX-X-XXXXX",
                      icon: Icons.gavel_rounded,
                    ),

                    const SizedBox(height: 22),

                    // --- 2. ID NATIONAL ---
                    buildLabel("Numero ID Nationale *"),
                    const SizedBox(height: 8),
                    buildInputField(
                      hint: "XXXXXXXXXX",
                      icon: Icons.badge_outlined,
                    ),

                    const SizedBox(height: 22),

                    // --- 3. NUMÉRO D'IMPÔT ---
                    buildLabel("Numéro d'Impôt (optionel) *"),
                    const SizedBox(height: 8),
                    buildInputField(
                      hint: "AXXXXXXXXXB",
                      icon: Icons.receipt_long_rounded,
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
                        MaterialPageRoute(builder: (context)=>CompanySignup3Screen())
                    );
                    // TODO: [NAVIGATION] Direction company-signup-3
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

  // --- WIDGETS COMPOSANTS SIMPLIFIÉS ---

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