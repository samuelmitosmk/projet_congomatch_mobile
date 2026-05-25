import 'package:flutter/material.dart';

import 'inscription_p6.dart';

class CompanySignup5Screen extends StatefulWidget {
  const CompanySignup5Screen({super.key});

  @override
  State<CompanySignup5Screen> createState() => _CompanySignup5ScreenState();
}

class _CompanySignup5ScreenState extends State<CompanySignup5Screen> {
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _acceptTerms = false;

  // TODO: [ÉQUIPE LOGIQUE] Déclarer vos controllers de sécurité
  // final TextEditingController _emailController = TextEditingController();
  // final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F3),

      body: SafeArea(
        child: Column(
          children: [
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
                          "Inscription Recruteur",
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: Color(0xFF081C15)),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    // STEPPER (Les étapes 1 à 5 sont actives sur 6)
                    Row(
                      children: [
                        buildStep(active: true, number: "1"),
                        buildLine(active: true),
                        buildStep(active: true, number: "2"),
                        buildLine(active: true),
                        buildStep(active: true, number: "3"),
                        buildLine(active: true),
                        buildStep(active: true, number: "4"),
                        buildLine(active: true), // Ligne 4-5 active
                        buildStep(active: true, number: "5"), // Étape 5 active
                        buildLine(),
                        buildStep(number: "6"),
                      ],
                    ),

                    const SizedBox(height: 28),

                    // TITRE
                    const Text(
                      "Sécurité du compte",
                      style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800, color: Color(0xFF014737)),
                    ),
                    const SizedBox(height: 8),
                    const Text("Étape 5 sur 6", style: TextStyle(fontSize: 16, color: Colors.grey)),

                    const SizedBox(height: 30),

                    // --- CHAMP 1 : EMAIL PROFESSIONNEL ---
                    buildLabel("Email professionnel *"),
                    const SizedBox(height: 8),
                    buildInputField(
                      hint: "Ex: contact@entreprise.com",
                      icon: Icons.email_outlined,
                    ),

                    const SizedBox(height: 22),

                    // --- CHAMP 2 : MOT DE PASSE ---
                    buildLabel("Mot de passe *"),
                    const SizedBox(height: 8),
                    buildPasswordField(
                      hint: "Entrez un mot de passe sécurisé",
                      obscureText: _obscurePassword,
                      onToggleVisibility: () {
                        setState(() { _obscurePassword = !_obscurePassword; });
                      },
                    ),

                    const SizedBox(height: 22),

                    // --- CHAMP 3 : CONFIRMATION ---
                    buildLabel("Confirmer le mot de passe *"),
                    const SizedBox(height: 8),
                    buildPasswordField(
                      hint: "Répétez le mot de passe",
                      obscureText: _obscureConfirmPassword,
                      onToggleVisibility: () {
                        setState(() { _obscureConfirmPassword = !_obscureConfirmPassword; });
                      },
                    ),

                    const SizedBox(height: 30),

                    // --- CASE À COCHER : CGU ---
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 24,
                          width: 24,
                          child: Checkbox(
                            value: _acceptTerms,
                            activeColor: const Color(0xFF014737),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                            onChanged: (bool? value) {
                              setState(() { _acceptTerms = value ?? false; });
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Text(
                            "J'accepte les Conditions Générales d'Utilisation et la politique de confidentialité de CongoMatch.",
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color(0xFF4B5563), height: 1.4),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),

            // BOUTON SUIVANT (Désactivé si CGU non cochées)
            Container(
              padding: const EdgeInsets.fromLTRB(18, 10, 18, 24),
              color: const Color(0xFFF5F5F3),
              child: SizedBox(
                width: double.infinity,
                height: 62,
                child: ElevatedButton(
                  onPressed: _acceptTerms
                      ? () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context)=>CompanySignupSummaryScreen())
                    );
                    // TODO: [NAVIGATION] Direction vers le résumé final (Étape 6)
                  }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF014737),
                    disabledBackgroundColor: const Color(0xFF014737).withOpacity(0.4),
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

  Widget buildInputField({required String hint, required IconData icon}) {
    return TextField(
      style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF111111)),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Color(0xFF9CA3AF), fontWeight: FontWeight.normal),
        prefixIcon: Icon(icon, color: const Color(0xFF9CA3AF)),
        filled: true,
        fillColor: const Color(0xFFF1F3F2),
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 22),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Color(0xFFD6D9D7))),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Color(0xFFD6D9D7))),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Color(0xFF014737), width: 2)),
      ),
    );
  }

  Widget buildPasswordField({required String hint, required bool obscureText, required VoidCallback onToggleVisibility}) {
    return TextField(
      obscureText: obscureText,
      style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF111111)),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Color(0xFF9CA3AF), fontWeight: FontWeight.normal),
        prefixIcon: const Icon(Icons.lock_outline_rounded, color: Color(0xFF9CA3AF)),
        suffixIcon: IconButton(
          icon: Icon(obscureText ? Icons.visibility_off_outlined : Icons.visibility_outlined, color: const Color(0xFF014737)),
          onPressed: onToggleVisibility,
        ),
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