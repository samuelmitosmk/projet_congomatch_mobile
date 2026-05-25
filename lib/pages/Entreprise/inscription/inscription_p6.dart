import 'package:flutter/material.dart';

import '../inscription_welcome.dart';

class CompanySignupSummaryScreen extends StatefulWidget {
  const CompanySignupSummaryScreen({super.key});

  @override
  State<CompanySignupSummaryScreen> createState() => _CompanySignupSummaryScreenState();
}

class _CompanySignupSummaryScreenState extends State<CompanySignupSummaryScreen> {

  // TODO: [ÉQUIPE LOGIQUE] Récupérer ici toutes les variables des étapes 1 à 5
  // Mock Data (Données fictives pour le design)
  final String _nomEntreprise = "CongoMatch Tech SAS";
  final String _siege = "Kinshasa, Gombe";
  final String _secteur = "Informatique / Technologie";
  final String _siteWeb = "www.congomatch.com";
  final String _rccm = "CD/LSH/RCCM/24-B-12345";
  final String _idNat = "01-450-N12345J";
  final String _nif = "A2304567B";
  final String _email = "recrutement@congomatch.com";
  final String _fileName = "Statuts_CongoMatch.pdf";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F3),

      body: SafeArea(
        child: Column(
          children: [
            // --- HEADER & BARRE DE PROGRESSION ---
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IconButton(
                    padding: EdgeInsets.zero,
                    alignment: Alignment.centerLeft,
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back, size: 30, color: Colors.black),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Vérifiez le profil Entreprise",
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: Color(0xFF014737)),
                  ),
                  const SizedBox(height: 15),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: const LinearProgressIndicator(
                      value: 1.0, // 100%
                      minHeight: 8,
                      backgroundColor: Color(0xFFE5E7EB),
                      valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF014737)),
                    ),
                  ),
                ],
              ),
            ),

            // --- CONTENU RÉCAPITULATIF ---
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    const SizedBox(height: 20),

                    // 1. CARTE IDENTITÉ VISUELLE
                    _buildSummaryCard(
                      child: Row(
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(color: const Color(0xFF014737), width: 2),
                            ),
                            child: const Icon(Icons.business_rounded, color: Color(0xFF014737), size: 40),
                          ),
                          const SizedBox(width: 18),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(_nomEntreprise, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Color(0xFF111111))),
                                const SizedBox(height: 4),
                                Text(_siege, style: TextStyle(color: Colors.grey.shade600, fontWeight: FontWeight.w500)),
                                Text(_siteWeb, style: const TextStyle(color: Color(0xFF014737), fontWeight: FontWeight.w600)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    // 2. INFORMATIONS GÉNÉRALES
                    _buildSectionHeader("Informations Générales", Icons.info_outline_rounded),
                    _buildSummaryCard(
                      child: Column(
                        children: [
                          _buildDataRow("Secteur", _secteur),
                          _buildDataRow("Site Web", _siteWeb),
                        ],
                      ),
                    ),

                    // 3. RÉFÉRENCES LÉGALES (RCCM, ID NAT, IMPOT)
                    _buildSectionHeader("Références Légales", Icons.gavel_rounded),
                    _buildSummaryCard(
                      child: Column(
                        children: [
                          _buildDataRow("RCCM", _rccm),
                          _buildDataRow("ID National", _idNat),
                          _buildDataRow("NIF (Impôt)", _nif),
                        ],
                      ),
                    ),

                    // 4. DOCUMENTS JUSTIFICATIFS
                    _buildSectionHeader("Documents Justificatifs", Icons.file_present_rounded),
                    _buildSummaryCard(
                      child: Row(
                        children: [
                          const Icon(Icons.picture_as_pdf_rounded, color: Colors.redAccent, size: 30),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              _fileName,
                              style: const TextStyle(fontWeight: FontWeight.w700, color: Color(0xFF111111)),
                            ),
                          ),
                          const Icon(Icons.check_circle, color: Color(0xFF014737), size: 20),
                        ],
                      ),
                    ),

                    // 5. PRÉSENTATION & SÉCURITÉ
                    _buildSectionHeader("Profil & Sécurité", Icons.security_rounded),
                    _buildSummaryCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Présentation :", style: TextStyle(color: Color(0xFF9CA3AF), fontWeight: FontWeight.w500)),
                          const SizedBox(height: 6),
                          const Text(
                            "Leader dans l'innovation technologique en RDC, nous accompagnons les talents vers l'excellence.",
                            style: TextStyle(fontSize: 14, color: Color(0xFF111111), height: 1.4, fontWeight: FontWeight.w600),
                          ),
                          const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Divider()),
                          const Text("Email Admin", style: TextStyle(color: Color(0xFF9CA3AF), fontWeight: FontWeight.w500)),
                          const SizedBox(height: 6),
                          const Text("entreprisesouciol@gmail.com", style: TextStyle(fontSize: 14, color: Color(0xFF111111), height: 1.4, fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),

            // --- BOUTON FINAL : CONFIRMER ---
            Container(
              padding: const EdgeInsets.fromLTRB(18, 15, 18, 30),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20)],
              ),
              child: SizedBox(
                width: double.infinity,
                height: 65,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(context,
                      MaterialPageRoute(builder: (context)=>CompanySignupSuccessScreen())
                    );
                    // TODO: [LOGIQUE] Soumission finale vers le backend pour l'Entreprise
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF014737),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    elevation: 0,
                  ),
                  child: const Text(
                    "Valider l'inscription",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- HELPERS WIDGETS ---

  Widget _buildSectionHeader(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(top: 25, bottom: 12, left: 5),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF014737), size: 22),
          const SizedBox(width: 10),
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF014737))),
        ],
      ),
    );
  }

  Widget _buildSummaryCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE7E3DD), width: 1),
      ),
      child: child,
    );
  }

  Widget _buildDataRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Le label reste fixe à gauche
          Text(
              label,
              style: const TextStyle(color: Color(0xFF9CA3AF), fontWeight: FontWeight.w500)
          ),
          const SizedBox(width: 16), // Un espace de sécurité entre le label et la valeur

          // CORRECTION : On enveloppe la valeur dans un Expanded pour éviter le crash RenderFlex
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end, // Aligne le texte à droite proprement
              overflow: TextOverflow.ellipsis, // Coupe avec "..." si l'email est vraiment trop gigantesque
              style: const TextStyle(color: Color(0xFF111111), fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}