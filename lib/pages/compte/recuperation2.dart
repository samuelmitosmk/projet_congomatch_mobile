import 'package:congomatch/pages/compte/recuperation3.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class VerifyCodeScreen extends StatefulWidget {
  const VerifyCodeScreen({super.key});

  @override
  State<VerifyCodeScreen> createState() => _VerifyCodeScreenState();
}

class _VerifyCodeScreenState extends State<VerifyCodeScreen> {
  // TODO: [ÉQUIPE LOGIQUE] Déclarer vos 4 controllers pour récupérer les chiffres du code
  // final TextEditingController _code1Controller = TextEditingController();
  // final TextEditingController _code2Controller = TextEditingController();
  // final TextEditingController _code3Controller = TextEditingController();
  // final TextEditingController _code4Controller = TextEditingController();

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

                    // ICÔNE ENVELOPPE / CODE OTP
                    Center(
                      child: Container(
                        width: 100,
                        height: 100,
                        decoration: const BoxDecoration(
                          color: Color(0xFFE7EFEC),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.mark_email_read_rounded,
                          size: 52,
                          color: Color(0xFF014737),
                        ),
                      ),
                    ),

                    const SizedBox(height: 32),

                    // TITRES
                    const Center(
                      child: Text(
                        "Vérification du code",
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
                      "Nous vous avons envoyé un code de validation à 4 chiffres sur votre adresse email. Veuillez le saisir ci-dessous.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        color: Color(0xFF6B7280),
                        height: 1.5,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                    const SizedBox(height: 40),

                    // --- LES 4 CASES DE SAISIE CODE OTP ---
                    Form(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildOtpBox(context, first: true, last: false),
                          _buildOtpBox(context, first: false, last: false),
                          _buildOtpBox(context, first: false, last: false),
                          _buildOtpBox(context, first: false, last: true),
                        ],
                      ),
                    ),

                    const SizedBox(height: 35),

                    // --- TEXTE RENVOYER LE CODE ---
                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Vous n'avez rien reçu ? ",
                            style: TextStyle(color: Color(0xFF6B7280), fontSize: 15, fontWeight: FontWeight.w500),
                          ),
                          GestureDetector(
                            onTap: () {
                              // TODO: [LOGIQUE] Relancer l'envoi de l'OTP
                            },
                            child: const Text(
                              "Renvoyer",
                              style: TextStyle(
                                color: Color(0xFFF2994A), // Orange de ta charte
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // BOUTON VÉRIFIER LE CODE
            Container(
              padding: const EdgeInsets.fromLTRB(18, 10, 18, 24),
              color: const Color(0xFFF5F5F3),
              child: SizedBox(
                width: double.infinity,
                height: 62,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context)=>ResetPasswordScreen())
                    );
                    // TODO: [NAVIGATION] Direction vers le dernier écran : reset-password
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
                        "Vérifier le code",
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

  // --- COMPOSANT DE CONSTRUCTION D'UNE CASE OTP ---
  Widget _buildOtpBox(BuildContext context, {required bool first, required bool last}) {
    return SizedBox(
      height: 70,
      width: 65,
      child: TextField(
        autofocus: true,
        onChanged: (value) {
          if (value.length == 1 && last == false) {
            FocusScope.of(context).nextFocus(); // Passe automatiquement à la case suivante
          }
          if (value.isEmpty && first == false) {
            FocusScope.of(context).previousFocus(); // Revient en arrière si on efface
          }
        },
        showCursor: false,
        readOnly: false,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Color(0xFF014737)),
        inputFormatters: [
          LengthLimitingTextInputFormatter(1), // Autorise un seul caractère par case
          FilteringTextInputFormatter.digitsOnly, // Uniquement des chiffres
        ],
        decoration: InputDecoration(
          filled: true,
          fillColor: const Color(0xFFF1F3F2),
          contentPadding: const EdgeInsets.symmetric(vertical: 18),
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
    );
  }
}