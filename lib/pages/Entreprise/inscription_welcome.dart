import 'package:flutter/material.dart';

import 'accueil_page.dart';

class CompanySignupSuccessScreen extends StatelessWidget {
  const CompanySignupSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F3), // Fond gris clair officiel CongoMatch

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              const Spacer(),

              // --- 1. ICÔNE DE STATUT D'ATTENTE (HORLOGE) ---
              Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  color: const Color(0xFFF6EEDF), // Fond ambré/jaune très clair
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFF0A11A).withOpacity(0.1),
                      blurRadius: 20,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: const Center(
                  child: Icon(
                    Icons.access_time_rounded,
                    color: Color(0xFFF0A11A), // Orange/Jaune pour l'attente de validation
                    size: 52,
                  ),
                ),
              ),

              const SizedBox(height: 38),

              // --- 2. TITRE DE BIENVENUE ---
              const Text(
                "Bienvenue !",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF014737), // Vert émeraude CongoMatch
                ),
              ),

              const SizedBox(height: 20),

              // --- 3. DESCRIPTION (SANS RENTRÉE DE LIGNE FORCÉE) ---
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(
                  "Votre demande d'inscription a été soumise avec succès. Notre équipe examinera votre dossier et vous contactera sous 24-48h.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.6,
                    color: Color(0xFF6B7280),
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // --- 4. ENCADRÉ D'INFORMATION COMPLÉMENTAIRE ---
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 22,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF3EE), // Fond vert clair translucide
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Text(
                  "Vous recevrez un email de confirmation dès que votre compte sera activé.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.6,
                    color: Color(0xFF014737),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const Spacer(),

              // --- 5. BOUTON ORANGE D'ACTION FINALE ---
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: SizedBox(
                  width: double.infinity,
                  height: 62,
                  child: ElevatedButton(
                    onPressed: () {
                      // TODO: [LOGIQUE & NAVIGATION]
                      // 1. Rediriger l'utilisateur vers la page de connexion ou l'accueil général.
                      // 2. Utiliser pushAndRemoveUntil pour vider l'historique des formulaires d'inscription.
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => const CompanyDashboardScreen()),
                        (route) => false,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0E3B2E), // Ton bouton orange CongoMatch !
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Retour à l'accueil",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(width: 10),
                        Icon(
                          Icons.home_rounded,
                          color: Colors.white,
                          size: 22,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}