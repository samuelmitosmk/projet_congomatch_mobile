import 'package:congomatch/pages/page_Choix_Compte.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'Candidat/accueil_page.dart';
import 'Entreprise/accueil_page.dart';
import 'compte/recuperation1.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool obscurePassword = true;

  // true = Candidat, false = Entreprise
  bool isCandidat = true;

  @override
  Widget build(BuildContext context) {
    // Détecte si le clavier est ouvert pour ajuster dynamiquement la taille du header si besoin
    final bool isKeyboardOpen = MediaQuery
        .of(context)
        .viewInsets
        .bottom > 0;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      body: SafeArea(
        child: SingleChildScrollView(
          // Utilise BouncingScrollPhysics pour un effet de rebond fluide à la Kinshasa sur Infinix
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [

              /// =========================
              /// HEADER VERT (RÉDUIT SI LE CLAVIER EST OUVERT)
              /// =========================
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                width: double.infinity,
                padding: EdgeInsets.only(
                  top: isKeyboardOpen ? 30 : 60,
                  // Remonte le logo si le clavier s'ouvre
                  left: 24,
                  right: 24,
                  bottom: isKeyboardOpen ? 10 : 0,
                ),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFF063B35),
                      Color(0xFF0A4B42),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Column(
                  children: [

                    /// LOGO
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/images/logo.png",
                          width: 38,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          "CongoMatch",
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),

                    // On cache progressivement les éléments lourds si le clavier s'affiche
                    if (!isKeyboardOpen) ...[
                      const SizedBox(height: 20),
                      Text(
                        "Trouvez l’opportunité\nou les talents qui vous correspondent.",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 20,
                          height: 1.4,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Positioned(
                            left: 10,
                            child: Container(
                              width: 120,
                              height: 120,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                    color: Colors.white24, width: 1),
                              ),
                            ),
                          ),
                          Image.asset(
                            "assets/images/girl_sam.png",
                            height: 230,
                            fit: BoxFit.contain,
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),

              /// =========================
              /// FORMULAIRE DE CONNEXION
              /// =========================
              Transform.translate(
                offset: const Offset(0, -20),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.06),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      /// SÉLECTEUR DE TYPE DE COMPTE
                      Container(
                        height: 46,
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF4F4F4),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () => setState(() => isCandidat = true),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: isCandidat
                                        ? const Color(0xFF063B35)
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(9),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    "Candidat",
                                    style: GoogleFonts.poppins(
                                      color: isCandidat ? Colors.white : Colors
                                          .grey.shade600,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: GestureDetector(
                                onTap: () => setState(() => isCandidat = false),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: !isCandidat
                                        ? const Color(0xFF063B35)
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(9),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    "Entreprise",
                                    style: GoogleFonts.poppins(
                                      color: !isCandidat ? Colors.white : Colors
                                          .grey.shade600,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 22),

                      /// EMAIL
                      Text(
                        isCandidat ? "Email Personnel" : "Email Professionnel",
                        style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600, fontSize: 13),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        keyboardType: TextInputType.emailAddress,

                        // 💡 C'est cette ligne qui force le texte saisi par l'utilisateur à être noir
                        style: GoogleFonts.poppins(
                          color: Color(0xFF043E36),
                          fontSize: 14,
                        ),

                        decoration: InputDecoration(
                          hintText: isCandidat
                              ? "votre@email.com"
                              : "contact@entreprise.cd",
                          hintStyle: GoogleFonts.poppins(
                            color: const Color(0xFF043E36), // Ton joli vert foncé pour le texte d'indice
                            fontSize: 13,
                          ),
                          prefixIcon: const Icon(
                            Icons.person_outline,
                            color: Colors.grey,
                            size: 20,
                          ),
                          filled: true,
                          fillColor: const Color(0xFFF8F8F8),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),

                      /// PASSWORD
                      Text(
                        "Mot de passe",
                        style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600, fontSize: 13),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        obscureText: obscurePassword,

                        style: GoogleFonts.poppins(
                          color: Color(0xFF043E36),
                          fontSize: 14,
                        ),
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.lock_outline,
                              color: Colors.grey, size: 20),
                          suffixIcon: IconButton(
                            icon: Icon(
                              obscurePassword
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              size: 20,
                            ),
                            onPressed: () =>
                                setState(() =>
                                obscurePassword = !obscurePassword),
                          ),
                          filled: true,
                          fillColor: const Color(0xFFF8F8F8),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),

                      /// MOT DE PASSE OUBLIÉ
                      Align(
                        alignment: Alignment.centerRight,

                        child: GestureDetector(
                          onTap: () {
                            // TODO: Mettre le code pour ouvrir la page de réinitialisation de mot de passe ici
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const ForgotPasswordScreen(),
                              ),
                            );
                          },
                          child: Text(
                            "Mot de passe oublié ?",
                            style: GoogleFonts.poppins(
                              color: const Color(0xFFE6A73A),
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            ),
                          ),
                        )
                      ),
                      const SizedBox(height: 22),

                      /// BOUTON PRINCIPAL
                      Container(
                        width: double.infinity,
                        height: 54,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          gradient: const LinearGradient(
                            colors: [Color(0xFF063B35), Color(0xFF0B5D52)],
                          ),
                        ),
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                          ),
                          child: GestureDetector(
                            onTap: (){
                              if (isCandidat){
                                Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(builder: (context) => const CandidateHomeScreen()),
                                      (route) => false, // Efface tout l'historique d'inscription
                                );
                              }else{

                                Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(builder: (context) => const CompanyDashboardScreen()),
                                      (route) => false, // Efface tout l'historique d'inscription
                                );

                              }
                            },
                            child: Text(
                              isCandidat
                                  ? "Se connecter"
                                  : "Accéder à l'Espace Pro",
                              style: GoogleFonts.poppins(fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white),
                            ),
                          )

                        ),
                      ),
                      const SizedBox(height: 22),

                      /// SÉPARATEUR
                      Row(
                        children: [
                          Expanded(child: Divider(color: Colors.grey.shade300)),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Text(
                              "ou continuer avec",
                              style: GoogleFonts.poppins(
                                  color: Colors.grey, fontSize: 12),
                            ),
                          ),
                          Expanded(child: Divider(color: Colors.grey.shade300)),
                        ],
                      ),
                      const SizedBox(height: 20),

                      /// UNIQUE BOUTON : GOOGLE SANS APPLE
                      InkWell(
                        onTap: () {},
                        borderRadius: BorderRadius.circular(14),
                        child: Container(
                          width: double.infinity,
                          height: 52,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/google_logo.png",
                                width: 22,
                              ),
                              const SizedBox(width: 12),
                              Text(
                                "Continuer avec Google",
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.grey.shade800,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      /// INSCRIPTION
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Pas encore de compte ? ",
                            style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey.shade600),
                          ),

                          // 💡 On enveloppe le texte "S'inscrire" pour capter le clic
                          GestureDetector(
                            onTap: () {
                              // TODO: Mettre le code pour ouvrir la page d'inscription ici
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const AccountChoiceScreen(),
                                ),
                              );
                            },
                            child: Text(
                              "S'inscrire",
                              style: GoogleFonts.poppins(
                                color: const Color(0xFFE6A73A), // Ton joli doré
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ),

                      // Ajoute un espacement adaptatif en bas équivalent à l'encombrement du clavier
                      SizedBox(height: MediaQuery
                          .of(context)
                          .viewInsets
                          .bottom * 0.15),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}