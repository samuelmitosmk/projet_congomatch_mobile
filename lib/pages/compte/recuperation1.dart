import 'package:congomatch/pages/compte/recuperation2.dart';
import 'package:flutter/material.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  // TODO: [ÉQUIPE LOGIQUE] Déclarer le controller pour l'email
  // final TextEditingController _emailController = TextEditingController();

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

                    // ICÔNE CADENAS OUVERT / SÉCURITÉ
                    Center(
                      child: Container(
                        width: 100,
                        height: 100,
                        decoration: const BoxDecoration(
                          color: Color(0xFFE7EFEC),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.lock_reset_rounded,
                          size: 52,
                          color: Color(0xFF014737),
                        ),
                      ),
                    ),

                    const SizedBox(height: 32),

                    // TITRES
                    const Center(
                      child: Text(
                        "Mot de passe oublié ?",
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
                      "Pas d'inquiétude ! Entrez l'adresse email associée à votre compte et nous vous enverrons un code de réinitialisation.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        color: Color(0xFF6B7280),
                        height: 1.5,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                    const SizedBox(height: 40),

                    // CHAMP DE SAISIE : EMAIL
                    const Text(
                      "Adresse Email *",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      keyboardType: TextInputType.emailAddress,
                      style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF111111)),
                      decoration: InputDecoration(
                        hintText: "Ex: samuel@exemple.com",
                        hintStyle: const TextStyle(color: Color(0xFF9CA3AF), fontWeight: FontWeight.normal),
                        prefixIcon: const Icon(Icons.email_outlined, color: Color(0xFF9CA3AF)),
                        filled: true,
                        fillColor: const Color(0xFFF1F3F2),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 22),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(color: Color(0xFFD6D9D7)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(color: Color(0xFFD6D9D7)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(color: Color(0xFF014737), width: 2),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // BOUTON ENVOYER LE CODE
            Container(
              padding: const EdgeInsets.fromLTRB(18, 10, 18, 24),
              color: const Color(0xFFF5F5F3),
              child: SizedBox(
                width: double.infinity,
                height: 62,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context)=>VerifyCodeScreen())
                    );
                    // TODO: [NAVIGATION] Direction vers la page d'OTP : verify-code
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
                        "Envoyer le code",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.arrow_forward, color: Colors.white, size: 20),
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
}