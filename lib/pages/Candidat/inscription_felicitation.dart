import 'package:flutter/material.dart';

import 'accueil_page.dart';

class CandidateSignupSuccessScreen extends StatelessWidget {
  const CandidateSignupSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F3), // Fond gris clair CongoMatch

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),

              // --- ICÔNE DE SUCCÈS VISUELLE ---
              // Un grand cercle émeraude avec une coche dorée/orange festive
              Center(
                child: Container(
                  width: 140,
                  height: 140,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE7EFEC), // Vert très clair en fond
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF014737).withOpacity(0.1),
                        blurRadius: 24,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.check_circle_rounded,
                      size: 90,
                      color: Color(0xFF014737), // Vert émeraude principal
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // --- TITRE DE FÉLICITATIONS ---
              const Text(
                "Félicitations ! 🎉",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF014737),
                  height: 1.2,
                ),
              ),

              const SizedBox(height: 20),

              // --- MESSAGE DE SUCCÈS REQUIS ---
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(
                  "Votre compte candidat a été créé avec succès. Vous pouvez maintenant accéder à votre espace et commencer à postuler aux offres.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF5F6368),
                    height: 1.5,
                  ),
                ),
              ),

              const Spacer(),

              // --- BOUTON ORANGE ACCÉDER À MON ESPACE ---
              Padding(
                padding: const EdgeInsets.only(bottom: 200.0),
                child: SizedBox(
                  width: double.infinity,
                  height: 64,
                  child: ElevatedButton(
                    onPressed: () {
                      // TODO: [NAVIGATION] Rediriger vers le Dashboard principal du candidat
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => const CandidateHomeScreen()),
                        (route) => false, // Efface tout l'historique d'inscription
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF3A523), // Superbe Orange dynamique
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      shadowColor: const Color(0xFFF3A523).withOpacity(0.3),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Accéder à mon espace",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(width: 10),
                      ],
                    ),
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