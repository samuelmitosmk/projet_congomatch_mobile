import 'package:flutter/material.dart';

import 'inscription_p2.dart';

class CandidateSignup1Screen extends StatefulWidget {
  const CandidateSignup1Screen({super.key});

  @override
  State<CandidateSignup1Screen> createState() => _CandidateSignup1ScreenState();
}

class _CandidateSignup1ScreenState extends State<CandidateSignup1Screen> {
  // TODO: Déclarer les GlobalKey pour la validation du formulaire si nécessaire
  // final _formKey = GlobalKey<FormState>();

  // TODO: [ÉQUIPE LOGIQUE] Déclarer les TextEditingController pour récupérer les données saisies
  // final TextEditingController _nomController = TextEditingController();
  // final TextEditingController _postnomController = TextEditingController();
  // final TextEditingController _prenomController = TextEditingController();
  // final TextEditingController _emailController = TextEditingController();
  // final TextEditingController _phoneController = TextEditingController();
  // final TextEditingController _localisationController = TextEditingController();

  @override
  void dispose() {
    // TODO: [ÉQUIPE LOGIQUE] Pensez à libérer la mémoire de vos contrôleurs ici (.dispose())
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F3), // Fond gris/blanc cassé ultra clean

      body: SafeArea(
        child: Column(
          children: [
            // CONTENU SCROLLABLE (Empêche les crashs d'overflow lorsque le clavier s'ouvre)
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 18),

                    // HEADER : Bouton retour et titre de la section
                    Row(
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: const Color(0xFFE7EFEC), // Teinte émeraude très douce
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: IconButton(
                            padding: EdgeInsets.zero,
                            onPressed: () {
                              // Revenir à l'écran de choix de compte
                              Navigator.pop(context);
                            },
                            icon: const Icon(
                              Icons.arrow_back,
                              color: Color(0xFF014737), // Vert Émeraude CongoMatch
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        const Text(
                          "Inscription Candidat",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF081C15),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    // STEPPER (Barre de progression par étapes de 1 à 6)
                    Row(
                      children: [
                        buildStep(active: true, number: "1"), // Étape actuelle active
                        buildLine(),
                        buildStep(number: "2"),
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

                    // SECTION TITRE
                    const Text(
                      "Informations personnelles",
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF014737),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Étape 1 sur 6",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 30),

                    // FORMULAIRE DE CHAMP DE SAISIE

                    // --- CHAMP : NOM ---
                    buildLabel("Nom *"),
                    const SizedBox(height: 8),
                    buildInputField(
                      // TODO: Associer votre controller : controller: _nomController,
                    ),
                    const SizedBox(height: 22),

                    // --- CHAMP : POSTNOM ---
                    buildLabel("Postnom *"),
                    const SizedBox(height: 8),
                    buildInputField(
                      // TODO: Associer votre controller : controller: _postnomController,
                    ),
                    const SizedBox(height: 22),

                    // --- CHAMP : PRÉNOM ---
                    buildLabel("Prénom *"),
                    const SizedBox(height: 8),
                    buildInputField(
                      hint: "Jean",
                      // TODO: Associer votre controller : controller: _prenomController,
                    ),
                    const SizedBox(height: 22),

                    // --- CHAMP : EMAIL ---
                    buildLabel("Email *"),
                    const SizedBox(height: 8),
                    buildInputField(
                      hint: "jean@example.com",
                      icon: Icons.mail_outline,
                      // TODO: Associer votre controller : controller: _emailController,
                    ),
                    const SizedBox(height: 22),

                    // --- CHAMP : TÉLÉPHONE ---
                    buildLabel("Téléphone *"),
                    const SizedBox(height: 8),
                    buildInputField(
                      hint: "81 234 5678",
                      icon: Icons.phone_outlined,
                      prefix: "+243", // Indicatif RDC par défaut
                      // TODO: Associer votre controller : controller: _phoneController,
                    ),
                    const SizedBox(height: 22),

                    // --- CHAMP : LOCALISATION ---
                    buildLabel("Localisation *"),
                    const SizedBox(height: 8),
                    buildInputField(
                      hint: "Kinshasa, Gombe",
                      icon: Icons.location_on_outlined,
                      // TODO: Associer votre controller : controller: _localisationController,
                    ),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),

            // ZONE FIXE : BOUTON CONTINUER
            Container(
              padding: const EdgeInsets.fromLTRB(18, 10, 18, 24),
              color: const Color(0xFFF5F5F3), // Maintient l'harmonie du fond de page
              child: SizedBox(
                width: double.infinity,
                height: 62,
                child: ElevatedButton(
                  onPressed: () {
                    // TODO: [ÉQUIPE LOGIQUE] Ajouter la validation des champs ici avant de naviguer

                    // TODO: [NAVIGATION] Brancher la route vers l'étape suivante (candidate-signup-2)
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const CandidateSignup2Screen()),
                    );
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
                        "Suivant",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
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

  /// Génère un libellé textuel standardisé pour chaque champ
  Widget buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: Color(0xFF1F2937),
      ),
    );
  }

  /// Génère un champ de saisie stylisé (TextField) selon la charte graphique CongoMatch
  Widget buildInputField({
    String? hint,
    IconData? icon,
    String? prefix,
    TextEditingController? controller, // Reçoit le contrôleur de texte
  }) {
    return TextField(
      controller: controller,
      style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF111111)),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(
          color: Color(0xFF9CA3AF),
          fontWeight: FontWeight.normal,
        ),
        prefixIcon: icon != null
            ? Icon(
          icon,
          color: const Color(0xFF9CA3AF),
        )
            : null,
        prefixText: prefix != null ? "$prefix  " : null,
        prefixStyle: const TextStyle(
          color: Color(0xFF6B7280),
          fontWeight: FontWeight.w600,
        ),
        filled: true,
        fillColor: const Color(0xFFF1F3F2), // Arrière-plan discret pour le champ
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 22,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: Color(0xFFD6D9D7),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: Color(0xFFD6D9D7),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: Color(0xFF014737), // Devient émeraude au focus
            width: 2,
          ),
        ),
      ),
    );
  }

  /// Génère une bulle numérique circulaire représentant une étape du parcours
  Widget buildStep({
    required String number,
    bool active = false,
  }) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: active
            ? const Color(0xFF014737) // Émeraude si actif
            : const Color(0xFFE5E7EB), // Gris neutre si inactif
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          number,
          style: TextStyle(
            color: active ? Colors.white : Colors.grey,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  /// Génère la ligne fine reliant deux étapes du parcours
  Widget buildLine() {
    return Expanded(
      child: Container(
        height: 1,
        color: const Color(0xFFD1D5DB),
      ),
    );
  }
}