import 'package:congomatch/pages/Entreprise/securite.dart';
import 'package:flutter/material.dart';

import '../page_Connexion.dart';
import 'centre_Assistance.dart';
import 'edit_profil_entreprise.dart';

class CompanyProfileView extends StatelessWidget {
  const CompanyProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          const SizedBox(height: 24),

          // ================= 1. CARTE PROFIL COMPAGNIE =================
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.02),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Column(
                children: [
                  // Logo ou Initiales Large
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5AE21), // Jaune Premium
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: const Center(
                      child: Text(
                        "TN",
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Nom et Type d'entreprise
                  const Text(
                    "TechNova RDC",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E1E1E),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Agence de Solutions Numériques & Tech",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade500,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Badge de vérification (Confiance pour les candidats)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8F2ED),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.verified_user_rounded, color: Color(0xFF0A4D3C), size: 16),
                        SizedBox(width: 6),
                        Text(
                          "Entreprise Vérifiée",
                          style: TextStyle(
                            color: Color(0xFF0A4D3C),
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // ================= 2. INFORMATIONS GÉNÉRALES =================
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Détails de l'entreprise",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E1E1E),
                  ),
                ),
                const SizedBox(height: 12),

                // Grille d'infos rapides
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      _buildInfoRow(Icons.location_on_outlined, "Siège Social", "Kinshasa, Gombe (RDC)"),
                      const Divider(height: 24, thickness: 0.5),
                      _buildInfoRow(Icons.people_alt_outlined, "Taille", "11 - 50 employés"),
                      const Divider(height: 24, thickness: 0.5),
                      _buildInfoRow(Icons.language_outlined, "Site Web", "www.technova.cd"),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // ================= 3. OPTIONS & PARAMÈTRES =================
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Paramètres du compte",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E1E1E),
                  ),
                ),
                const SizedBox(height: 12),

                Container(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      // 1. Modifier le profil
                      _buildMenuTile(Icons.edit_outlined, "Modifier profil Entreprise", () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const EditCompanyProfileScreen()));
                      }),

                      // 2. Sécurité et Identifiant
                      _buildMenuTile(Icons.lock_outline_rounded, "Sécurité et Identifiants", () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const CompanySecurityScreen()));
                      }),

                      // 3. Centre d'assistance
                      _buildMenuTile(Icons.help_outline_rounded, "Centre d'assistance", () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const CompanyHelpCenterScreen()));
                      }),

                      _buildMenuTile(
                        Icons.logout_rounded,
                        "Déconnexion",
                            () {
                          // 1. Fermer l'écran du Dashboard et retourner à l'écran de Login
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(builder: (context) => const LoginScreen()), // Remplace par le nom exact de ton écran de connexion
                                (route) => false, // Cette ligne efface tout l'historique de navigation pour éviter que le recruteur puisse faire "Retour" après s'être déconnecté
                          );
                        },
                        isCritical: true,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  // Composant pour afficher une ligne d'information clé
  Widget _buildInfoRow(IconData icon, String title, String value) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFFF5F5F5),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: const Color(0xFF0A4D3C), size: 20),
        ),
        const SizedBox(width: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
            const SizedBox(height: 2),
            Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: Color(0xFF1E1E1E))),
          ],
        )
      ],
    );
  }

  // Composant pour les lignes cliquables du menu de configuration
  Widget _buildMenuTile(IconData icon, String label, VoidCallback onTap, {bool isCritical = false}) {
    return ListTile(
      onTap: onTap,
      leading: Icon(
        icon,
        color: isCritical ? Colors.red.shade700 : const Color(0xFF0A4D3C),
        size: 22,
      ),
      title: Text(
        label,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: isCritical ? Colors.red.shade700 : const Color(0xFF1E1E1E),
        ),
      ),
      trailing: isCritical
          ? null
          : Icon(Icons.chevron_right_rounded, color: Colors.grey.shade400, size: 20),
    );
  }
}