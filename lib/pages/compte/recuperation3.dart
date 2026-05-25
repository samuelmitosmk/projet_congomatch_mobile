import 'package:flutter/material.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  bool _obscureNewPassword = true;
  bool _obscureConfirmPassword = true;

  // TODO: [ÉQUIPE LOGIQUE] Déclarer vos controllers de saisie
  // final TextEditingController _newPasswordController = TextEditingController();
  // final TextEditingController _confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F3), // Fond officiel gris clair

      body: SafeArea(
        child: Column(
          children: [
            // CONTENU SCROLLABLE
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 18),

                    // BOUTON RETOUR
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

                    const SizedBox(height: 40),

                    // ICÔNE DE SÉCURITÉ / CLEF
                    Center(
                      child: Container(
                        width: 100,
                        height: 100,
                        decoration: const BoxDecoration(
                          color: Color(0xFFE7EFEC),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.vpn_key_rounded,
                          size: 52,
                          color: Color(0xFF014737),
                        ),
                      ),
                    ),

                    const SizedBox(height: 32),

                    // TITRES
                    const Center(
                      child: Text(
                        "Nouveau mot de passe",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF014737),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      "Choisissez un mot de passe fort et sécurisé que vous n'utilisez pas ailleurs pour protéger votre compte.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        color: Color(0xFF6B7280),
                        height: 1.5,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                    const SizedBox(height: 40),

                    // --- CHAMP 1 : NOUVEAU MOT DE PASSE ---
                    const Text(
                      "Nouveau mot de passe *",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF1F2937)),
                    ),
                    const SizedBox(height: 8),
                    _buildPasswordField(
                      hint: "Entrez le nouveau mot de passe",
                      obscureText: _obscureNewPassword,
                      onToggleVisibility: () {
                        setState(() { _obscureNewPassword = !_obscureNewPassword; });
                      },
                    ),

                    const SizedBox(height: 24),

                    // --- CHAMP 2 : CONFIRMATION ---
                    const Text(
                      "Confirmer le mot de passe *",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF1F2937)),
                    ),
                    const SizedBox(height: 8),
                    _buildPasswordField(
                      hint: "Répétez le mot de passe",
                      obscureText: _obscureConfirmPassword,
                      onToggleVisibility: () {
                        setState(() { _obscureConfirmPassword = !_obscureConfirmPassword; });
                      },
                    ),
                  ],
                ),
              ),
            ),

            // BOUTON DE VALIDATION FINALE
            Container(
              padding: const EdgeInsets.fromLTRB(18, 10, 18, 24),
              color: const Color(0xFFF5F5F3),
              child: SizedBox(
                width: double.infinity,
                height: 62,
                child: ElevatedButton(
                  onPressed: () {
                    // TODO: [LOGIQUE & NAVIGATION]
                    // 1. Envoyer la requête de mise à jour au backend.
                    // 2. Rediriger vers l'écran de Login et vider la pile de navigation.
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
                        "Réinitialiser le mot de passe",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.check_circle_outline_rounded, color: Colors.white, size: 20),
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

  // --- WIDGET STRUCTURE DE CHAMP SÉCURISÉ ---
  Widget _buildPasswordField({required String hint, required bool obscureText, required VoidCallback onToggleVisibility}) {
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
}