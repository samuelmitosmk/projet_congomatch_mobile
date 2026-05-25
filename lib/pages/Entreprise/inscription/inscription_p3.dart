import 'package:flutter/material.dart';

import 'inscription_p4.dart';

class CompanySignup3Screen extends StatefulWidget {
  const CompanySignup3Screen({super.key});

  @override
  State<CompanySignup3Screen> createState() => _CompanySignup3ScreenState();
}

class _CompanySignup3ScreenState extends State<CompanySignup3Screen> {
  // Variables d'état pour simuler la présence du document importé
  bool _hasDocument = false;
  String _documentFileName = "Aucun fichier sélectionné";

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
                          "Inscription Recruteur",
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: Color(0xFF081C15)),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    // STEPPER (Les étapes 1, 2 et 3 sont actives)
                    Row(
                      children: [
                        buildStep(active: true, number: "1"),
                        buildLine(active: true),
                        buildStep(active: true, number: "2"),
                        buildLine(active: true), // Ligne 2-3 active
                        buildStep(active: true, number: "3"), // Étape 3 active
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
                      "Documents Légaux",
                      style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800, color: Color(0xFF014737)),
                    ),
                    const SizedBox(height: 8),
                    const Text("Étape 3 sur 6", style: TextStyle(fontSize: 16, color: Colors.grey)),

                    const SizedBox(height: 35),

                    // --- LE GROS CARRÉ AVEC BORDURES ARRONDIES ---
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 35),
                      decoration: BoxDecoration(
                        color: _hasDocument ? const Color(0xFFE7EFEC) : Colors.white,
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(
                          color: const Color(0xFFD6D9D7),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.02),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          )
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // LOGO DE TÉLÉCHARGEMENT
                          Icon(
                            _hasDocument ? Icons.check_circle_rounded : Icons.cloud_upload_outlined,
                            size: 64,
                            color: const Color(0xFF014737),
                          ),
                          const SizedBox(height: 16),

                          // TITRE
                          const Text(
                            "Téléverser un document",
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF111111)),
                          ),
                          const SizedBox(height: 8),

                          // SOUS-TITRE EXPLICATIF
                          const Text(
                            "Statuts de l'entreprise, certificat d'enregistrement ou tout autre document justifiant l'existence de votre entreprise",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF5F6368),
                              height: 1.5,
                              fontWeight: FontWeight.w500,
                            ),
                          ),

                          // Affichage du nom du fichier si chargé
                          if (_hasDocument) ...[
                            const SizedBox(height: 16),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                _documentFileName,
                                style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF014737)),
                              ),
                            ),
                          ]
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // --- BOUTON EXTÉRIEUR : CHOISIR UN FICHIER ---
                    SizedBox(
                      width: double.infinity,
                      height: 58,
                      child: OutlinedButton(
                        onPressed: () {
                          // TODO: [ÉQUIPE LOGIQUE] Connecter file_picker ici pour récupérer les statuts / PDF
                          setState(() {
                            _hasDocument = true;
                            _documentFileName = "Statuts_Entreprise_Signe.pdf";
                          });
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF014737),
                          side: const BorderSide(color: Color(0xFF014737), width: 2),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.file_upload_rounded, size: 24), // Icône de téléchargement à gauche
                            SizedBox(width: 10),
                            Text(
                              "Choisir un fichier",
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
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
                        MaterialPageRoute(builder: (context)=>CompanySignup4Screen())
                    );
                    // TODO: [NAVIGATION] Direction company-signup-4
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

  // --- COMPOSANTS DE BASE ---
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