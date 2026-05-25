import 'package:flutter/material.dart';
import 'package:congomatch/pages/Candidat/inscription_p1.dart';

import 'Entreprise/inscription/inscription_p1.dart';

class AccountChoiceScreen extends StatefulWidget {
  const AccountChoiceScreen({super.key});

  @override
  State<AccountChoiceScreen> createState() => _AccountChoiceScreenState();
}

class _AccountChoiceScreenState extends State<AccountChoiceScreen> {
  String selectedRole = 'candidate';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F5),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 18),

              // BACK BUTTON
              IconButton(
                padding: EdgeInsets.zero,
                alignment: Alignment.centerLeft,
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(
                  Icons.arrow_back,
                  size: 34,
                  color: Colors.black,
                ),
              ),

              // On enveloppe toute la partie haute et les cartes dans un SingleChildScrollView
              // pour que l'interface s'adapte aux petits écrans sans jamais crash.
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 30),

                      // TITLE
                      const Text(
                        'Choisissez votre type\nde compte',
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w800,
                          height: 1.25,
                          color: Color(0xFF111111),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // SUBTITLE
                      const Text(
                        'Sélectionnez le type de compte\nqui vous correspond.',
                        style: TextStyle(
                          fontSize: 18,
                          height: 1.6,
                          color: Color(0xFF5F6368),
                        ),
                      ),

                      const SizedBox(height: 40),

                      // CARDS ROW
                      Row(
                        children: [
                          Expanded(
                            child: buildCard(
                              role: 'candidate',
                              title: 'Candidat',
                              subtitle: 'Je cherche un\nemploi',
                              icon: Icons.person,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: buildCard(
                              role: 'company',
                              title: 'Entreprise',
                              subtitle: 'Je recrute\ndes talents',
                              icon: Icons.business_rounded, // Changé en business pour l'entreprise
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24), // Espace de sécurité en bas des cartes
                    ],
                  ),
                ),
              ),

              // BUTTON (Placé en dehors du scroll pour rester toujours visible en bas)
              Padding(
                padding: const EdgeInsets.only(bottom: 20.0),
                child: SizedBox(
                  width: double.infinity,
                  height: 64, // Réduit légèrement de 72 à 64 pour une meilleure ergonomie mobile

                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        if (selectedRole == "candidate"){
                          Navigator.push(context,
                            MaterialPageRoute(builder: (context)=> const CandidateSignup1Screen())
                          );
                        }else{
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context)=> const CompanySignup1Screen())
                          );
                          //ici on va ammener vers l'étape suivante
                        }
                      });

                      // Logique de navigation vers l'étape suivante
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF014737),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    child: const Text(
                      'Continuer',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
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

  Widget buildCard({
    required String role,
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    final bool isSelected = selectedRole == role;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedRole = role;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        height: 300, // Ajusté de 360 à 300 pour que ça passe sur la majorité des smartphones du groupe

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(34),
          border: Border.all(
            color: const Color(0xFFE7E3DD),
            width: 2,
          ),
          gradient: isSelected
              ? const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF014737),
              Color(0xFF003A2E),
              Color(0xFF014737),
            ],
          )
              : null,
          color: isSelected ? null : Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 30,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ICON
              Icon(
                icon,
                size: 56,
                color: isSelected ? const Color(0xFFF2C94C) : const Color(0xFF013B2F),
              ),
              const SizedBox(height: 24),

              // TITLE
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: isSelected ? const Color(0xFFF2C94C) : const Color(0xFF013B2F),
                ),
              ),
              const SizedBox(height: 16),

              // SUBTITLE
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  height: 1.4,
                  color: isSelected ? Colors.white : const Color(0xFF5F6368),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}