import 'package:flutter/material.dart';

import 'form_offre.dart';
import 'notification.dart';
import 'onglet_candidat.dart';
import 'onglet_profil.dart';

class CompanyDashboardScreen extends StatefulWidget {
  const CompanyDashboardScreen({super.key});

  @override
  State<CompanyDashboardScreen> createState() => _CompanyDashboardScreenState();
}

class _CompanyDashboardScreenState extends State<CompanyDashboardScreen> {
  // Index de navigation : 0 = Dashboard, 1 = Candidats, 2 = Profil Entreprise
  int currentIndex = 0;

  // Données fictives des offres publiées par l'entreprise
  final List<Map<String, dynamic>> jobs = [
    {
      "title": "Développeur Full Stack",
      "date": "10 mai 2026",
      "candidates": 24,
      "status": "Active",
      "progress": 0.75,
      "total": "24/50",
    },
    {
      "title": "Chef de Projet Agile",
      "date": "5 mai 2026",
      "candidates": 18,
      "status": "Active",
      "progress": 0.45,
      "total": "18/50",
    },
    {
      "title": "Designer UX/UI",
      "date": "1 mai 2026",
      "candidates": 9,
      "status": "En attente",
      "progress": 0.25,
      "total": "9/50",
    },
  ];

  void _showOptionsBottomSheet(BuildContext context, Map<String, dynamic> job) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent, // Permet de gérer les coins arrondis personnalisés
      builder: (context) {
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(28),
              topRight: Radius.circular(28),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min, // S'adapte à la taille du contenu
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Petite barre grise horizontale pour le style "feuille coulissante"
              Center(
                child: Container(
                  width: 40,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Titre de rappel de l'offre ciblée
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  job['title'],
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E1E1E),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Divider(height: 1),
              const SizedBox(height: 8),

              // OPTION 1 : MODIFIER
              ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F2ED),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.edit_outlined, color: Color(0xFF0A4D3C), size: 20),
                ),
                title: const Text(
                  "Modifier l'offre",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
                onTap: () {
                  Navigator.pop(context); // Ferme le BottomSheet
                  // TODO [Front]: Naviguer vers l'écran de modification ou afficher une boîte
                },
              ),

              const SizedBox(height: 4),

              // OPTION 2 : SUPPRIMER
              ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFEBEB),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.delete_outline_rounded, color: Colors.red, size: 20),
                ),
                title: const Text(
                  "Supprimer l'offre",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.red),
                ),
                onTap: () {
                  Navigator.pop(context); // Ferme le BottomSheet
                  // TODO [Groupe/Logique]: Retirer l'élément de la liste 'jobs' et faire un setState
                },
              ),
              const SizedBox(height: 12),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      // ================= NAVIGATION BAR (BAS) =================
      bottomNavigationBar: Container(
        height: 74,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(26),
            topRight: Radius.circular(26),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            // Onglet 0 : Tableau de bord principal
            navItem(0, Icons.dashboard_outlined, Icons.dashboard_rounded, "Dashboard"),
            // Onglet 1 : Suivi global de tous les candidats ayant postulé
            navItem(1, Icons.people_outline, Icons.people_rounded, "Candidats"),
            // Onglet 2 : Informations de l'entreprise (TechNova RDC)
            navItem(2, Icons.business_outlined, Icons.business_rounded, "Profil"),
          ],
        ),
      ),

      // CONTENU DYNAMIQUE DE L'ONGLET SÉLECTIONNÉ
      body: SafeArea(
        child: IndexedStack(
          index: currentIndex,
          children: [
            _buildDashboardView(), // Index 0
            const CompanyApplicantsView(),
            CompanyProfileView()
          ],
        ),
      ),
    );
  }

  // ================= VUE 1 : TABLEAU DE BORD PRINCIPAL =================
  Widget _buildDashboardView() {
    return Column(
      children: [
        // ================= EN-TÊTE VERT DE LA PAGE =================
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(18, 20, 18, 26),
          decoration: const BoxDecoration(
            color: Color(0xFF0A4D3C), // Vert CongoMatch
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(28),
              bottomRight: Radius.circular(28),
            ),
          ),
          child: Column(
            children: [
              // BARRE LOGO + NOM + CLOCHETTE
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      // Badge Logo Entreprise
                      Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF5AE21), // Jaune/Or CongoMatch
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Center(
                          child: Text(
                            "TN",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      // Infos salutations
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Bienvenue,",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            "TechNova RDC",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),

                  // Icône Notifications avec badge d'alerte
                  // Icône Notifications avec badge d'alerte (Ligne 116 environ)
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const CompanyNotificationsScreen()),
                      );
                    },
                    child: Stack(
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(
                            Icons.notifications_none,
                            color: Colors.white,
                          ),
                        ),
                        Positioned(
                          right: 10,
                          top: 10,
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: Color(0xFFF5AE21),
                              shape: BoxShape.circle,
                            ),
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),

              const SizedBox(height: 20),

              // BARRE DE RECHERCHE INTERNE
              Container(
                height: 54,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.search,
                      color: Colors.white70,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        style: const TextStyle(color: Colors.white),
                        onChanged: (value) {
                          // TODO: [LOGIQUE] Filtrer la liste des offres ou des candidats en temps réel
                        },
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Rechercher un candidat, une offre...",
                          hintStyle: TextStyle(
                            color: Colors.white.withOpacity(0.65),
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // BOUTON "PUBLIER UNE OFFRE"
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF5AE21),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    elevation: 0,
                  ),
                  onPressed: () {
                    Navigator.push(context,
                      MaterialPageRoute(builder: (context) => CreateJobScreen()),
                    );
                    // TODO: [NAVIGATION] Ouvrir le formulaire de création d'offre étape 1 (job-post-1)
                  },
                  icon: const Icon(Icons.add, color: Colors.white),
                  label: const Text(
                    "Publier une offre",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),

        // ================= ZONE DÉROULANTE (STATISTIQUES & CARTES) =================
        Expanded(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Vue d'ensemble",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E1E1E),
                  ),
                ),
                const SizedBox(height: 16),

                // LIGNE DES CARTES DE STATISTIQUES
                Row(
                  children: [
                    statCard(
                      Icons.work_outline,
                      "8",
                      "Offres actives",
                      const Color(0xFFE8F2ED),
                      const Color(0xFF0A4D3C),
                    ),
                    const SizedBox(width: 12),
                    statCard(
                      Icons.people_outline,
                      "156",
                      "Candidatures",
                      const Color(0xFFEFF6F1),
                      const Color(0xFF0A4D3C),
                    ),
                    const SizedBox(width: 12),
                    statCard(
                      Icons.calendar_today_outlined,
                      "12",
                      "Entretiens",
                      const Color(0xFFFFF3DF),
                      const Color(0xFFF5AE21),
                    ),
                  ],
                ),

                const SizedBox(height: 26),

                // TITRE SECTION : OFFRES ACTIVES
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Mes offres actives",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E1E1E),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        // TODO: [LOGIQUE] Afficher la totalité des offres créées (actives et archivées)
                      },
                      child: Text(
                        "Tout voir",
                        style: TextStyle(
                          color: Colors.orange.shade700,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    )
                  ],
                ),

                const SizedBox(height: 8),

                // LISTE DES OFFRES EN COURS (PROFIL EMPLOYEUR)
                ListView.builder(
                  itemCount: jobs.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final job = jobs[index];
                    bool isActive = job['status'] == "Active";

                    return Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.03),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          )
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Titre du poste + Statut + Options
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      job['title'],
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 17,
                                        color: Color(0xFF1E1E1E),
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.calendar_today_outlined,
                                          size: 14,
                                          color: Colors.grey.shade500,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          job['date'],
                                          style: TextStyle(
                                            color: Colors.grey.shade500,
                                            fontSize: 12,
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Icon(
                                          Icons.people_alt_outlined,
                                          size: 14,
                                          color: Colors.grey.shade500,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          "${job['candidates']} candidats",
                                          style: TextStyle(
                                            color: Colors.grey.shade500,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),

                              // Badge Statut
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: isActive ? const Color(0xFFE8F2ED) : const Color(0xFFFFF3DF),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  job['status'],
                                  style: TextStyle(
                                    color: isActive ? const Color(0xFF0A4D3C) : Colors.orange.shade800,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 11,
                                  ),
                                ),
                              ),

                              const SizedBox(width: 8),

                              // Menu d'options rapides de la carte
                              GestureDetector(
                                onTap: () {
                                  _showOptionsBottomSheet(context, job);
                                  // TODO: [LOGIQUE] Ouvrir un BottomSheet pour (Modifier, Clôturer, Supprimer) l'offre
                                },
                                child: Container(
                                  width: 32,
                                  height: 32,
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade100,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: const Icon(
                                    Icons.more_vert,
                                    size: 18,
                                    color: Colors.grey,
                                  ),
                                ),
                              )
                            ],
                          ),

                          const SizedBox(height: 18),

                          // Jauge de progression du volume de candidatures reçues
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Candidatures reçues",
                                style: TextStyle(
                                  color: Colors.grey.shade500,
                                  fontSize: 13,
                                ),
                              ),
                              Text(
                                job['total'],
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF0A4D3C),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 8),

                          // Barre de progression linéaire
                          InkWell(
                            onTap: () {
                              // TODO: Naviguer vers l'onglet Candidats (Index 1) filtré pour cette offre précise
                              setState(() {
                                currentIndex = 1;
                              });
                            },
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: LinearProgressIndicator(
                                value: job['progress'],
                                minHeight: 6,
                                backgroundColor: Colors.grey.shade200,
                                valueColor: const AlwaysStoppedAnimation<Color>(
                                  Color(0xFF0A4D3C),
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    );
                  },
                )
              ],
            ),
          ),
        )
      ],
    );
  }

  // ================= COMPOSANT : COMPTEUR DE STATISTIQUES =================
  Widget statCard(IconData icon, String number, String label, Color bg, Color iconColor) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 8,
              offset: const Offset(0, 3),
            )
          ],
        ),
        child: Column(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: iconColor, size: 20),
            ),
            const SizedBox(height: 14),
            Text(
              number,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E1E1E),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= COMPOSANT : BOUTON DE NAVIGATION DU BAS =================
  Widget navItem(int index, IconData unselectedIcon, IconData selectedIcon, String label) {
    bool isSelected = currentIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          currentIndex = index; // Change de vue dynamiquement
        });
      },
      child: Container(
        color: Colors.transparent, // Augmente la zone de clic réactive
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isSelected ? selectedIcon : unselectedIcon,
              color: isSelected ? const Color(0xFF0A4D3C) : Colors.grey.shade500,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                color: isSelected ? const Color(0xFF0A4D3C) : Colors.grey.shade500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}