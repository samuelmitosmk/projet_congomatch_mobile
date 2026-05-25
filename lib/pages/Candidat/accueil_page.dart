import 'package:congomatch/pages/Candidat/parcour_academique.dart';
import 'package:flutter/material.dart';
import 'package:congomatch/pages/Candidat/detail_offre.dart';

import '../page_Connexion.dart';
import 'change_mpass.dart';
import 'edit_info_personnelle.dart';

class CandidateHomeScreen extends StatefulWidget {
  const CandidateHomeScreen({super.key});

  @override
  State<CandidateHomeScreen> createState() => _CandidateHomeScreenState();
}

class _CandidateHomeScreenState extends State<CandidateHomeScreen> {
  int selectedCategory = 0;

  // Cette variable permet de savoir quel onglet du bas est sélectionné
  // 0 = Accueil, 1 = Postulations, 2 = Notifications, 3 = Profil
  int _currentIndex = 0;

  final List<String> categories = [
    "Tous",
    "Kinshasa",
    "À distance",
    "IT",
    "Finance",
  ];

  final List<Map<String, dynamic>> jobs = [
    {
      "logo": "T",
      "company": "TechNova RDC",
      "title": "Développeur Full Stack",
      "location": "Kinshasa",
      "salary": "\$1 500 - \$2 500/mois",
      "description": "Développement d'apps web avec React et Node.js pour des clients africains.",
      "tag": "IT",
    },
    {
      "logo": "B",
      "company": "BanqueVert Congo",
      "title": "Analyste Financier Senior",
      "location": "Kinshasa",
      "salary": "\$2 000 - \$3 200/mois",
      "description": "Analyse des marchés financiers et conseil en investissements stratégiques.",
      "tag": "Finance",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),

      // Le bouton flottant s'affiche UNIQUEMENT sur l'accueil (_currentIndex == 0)
      floatingActionButton: _currentIndex == 0
          ? FloatingActionButton.extended(
        backgroundColor: const Color(0xFFF5A623),
        elevation: 2,
        onPressed: () {},
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          "Publier mon profil",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      )
          : null,

      // BARRE DE NAVIGATION COMMUNE TOUT EN BAS
      bottomNavigationBar: Container(
        height: 70,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(22),
            topRight: Radius.circular(22),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            navItem(0, Icons.home_rounded, Icons.home_outlined, "Accueil"),
            navItem(1, Icons.description, Icons.description_outlined, "Postulations"),
            navItem(2, Icons.notifications, Icons.notifications_none, "Notifs"),
            navItem(3, Icons.person, Icons.person_outline, "Profil"),
          ],
        ),
      ),

      // CORPS DE LA PAGE Dynamique : change selon l'onglet cliqué
      body: SafeArea(
        child: IndexedStack(
          index: _currentIndex,
          children: [
            _buildHomeContent(),         // Si _currentIndex == 0 -> Contenu Accueil
            _buildPostulationsContent(), // Si _currentIndex == 1 -> Contenu Postulations
            _buildNotificationsContent(),
            _buildProfilContent(),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // VUE 1 : LE CONTENU DE L'ACCUEIL
  // ==========================================
  Widget _buildHomeContent() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),

          // HEADER
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Bienvenue,",
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Marie Kabila 👋",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0B4D3B),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE7EFEA),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.notifications_none,
                      color: Color(0xFF0B4D3B),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: const Color(0xFF0B4D3B),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Center(
                      child: Text(
                        "MK",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 20),

          // SEARCH BAR
          Container(
            height: 56,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Row(
              children: [
                Icon(Icons.search, color: Colors.grey.shade500),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "Rechercher un emploi, une compétence",
                      hintStyle: TextStyle(
                        color: Colors.grey.shade400,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: const Color(0xFF0B4D3B),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.tune,
                    color: Colors.white,
                    size: 18,
                  ),
                )
              ],
            ),
          ),

          const SizedBox(height: 20),

          // CATEGORIES
          SizedBox(
            height: 38,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                bool selected = selectedCategory == index;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedCategory = index;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 10),
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    decoration: BoxDecoration(
                      color: selected ? const Color(0xFF0B4D3B) : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: selected ? const Color(0xFF0B4D3B) : Colors.grey.shade300,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      categories[index],
                      style: TextStyle(
                        color: selected ? Colors.white : Colors.grey.shade700,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 24),

          // TITLE
          const Text(
            "Offres recommandées",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E1E1E),
            ),
          ),

          const SizedBox(height: 18),

          // JOB LIST
          Expanded(
            child: ListView.builder(
              itemCount: jobs.length,
              itemBuilder: (context, index) {
                final job = jobs[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 18),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              color: const Color(0xFF0B4D3B),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Center(
                              child: Text(
                                job['logo'],
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  job['title'],
                                  style: const TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  job['company'],
                                  style: TextStyle(
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFF2D8),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              job['tag'],
                              style: const TextStyle(
                                color: Colors.orange,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          )
                        ],
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Icon(Icons.location_on_outlined, size: 16, color: Colors.grey.shade500),
                          const SizedBox(width: 4),
                          Text(job['location'], style: TextStyle(color: Colors.grey.shade600)),
                          const SizedBox(width: 10),
                          Icon(Icons.attach_money, size: 16, color: Colors.grey.shade500),
                          Text(job['salary'], style: TextStyle(color: Colors.grey.shade600)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(job['description'], style: TextStyle(color: Colors.grey.shade600, height: 1.4)),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF0B4D3B),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            onPressed: () {
                              // Navigue vers la page de détail en passant les infos du job sélectionné
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => JobDetailScreen(job: job),
                                ),
                              );
                            },
                            child: const Text(
                              "Postuler",
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                          ),
                          Row(
                            children: [
                              actionButton(Icons.bookmark_border),
                              const SizedBox(width: 10),
                              actionButton(Icons.favorite_border),
                            ],
                          )
                        ],
                      )
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // VUE 2 : CONTENU DE LA PAGE POSTULATIONS
  // ==========================================
  Widget _buildPostulationsContent() {
    final List<Map<String, dynamic>> activeApplications = [
      {
        "logo": "T",
        "company": "TechNova RDC",
        "title": "Développeur Full Stack",
        "status": "En cours",
        "statusColor": const Color(0xFFF5A623),
        "date": "Postulé le 18 Mai 2026",
      },
    ];

    final List<Map<String, dynamic>> historyApplications = [
      {
        "logo": "B",
        "company": "BanqueVert Congo",
        "title": "Analyste Financier Senior",
        "status": "Accepté",
        "statusColor": const Color(0xFF2E7D32),
        "date": "Clôturé le 12 Avril 2026",
      },
    ];

    return DefaultTabController(
      length: 2, // Les 2 onglets : Active et Historique
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            const Text(
              "Mes Postulations",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xFF0B4D3B)),
            ),
            const SizedBox(height: 16),

            // SÉLECTEUR D'ONGLETS ARRONDIS
            Container(
              height: 48,
              decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(14)),
              child: TabBar(
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                indicator: BoxDecoration(color: const Color(0xFF0B4D3B), borderRadius: BorderRadius.circular(12)),
                labelColor: Colors.white,
                unselectedLabelColor: Colors.grey.shade600,
                labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                tabs: const [
                  Tab(text: "Active"),
                  Tab(text: "Historique"),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // CONTENU DE CHAQUE ONGLET
            Expanded(
              child: TabBarView(
                children: [
                  _buildAppList(activeApplications),
                  _buildAppList(historyApplications),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }


  // ==========================================
  // VUE 3 : CONTENU DE LA PAGE NOTIFICATIONS
  // ==========================================
  Widget _buildNotificationsContent() {
    // Liste fictive des notifications pour le design de l'application
    final List<Map<String, dynamic>> notifications = [
      {
        "icon": Icons.workspace_premium_rounded,
        "iconColor": const Color(0xFFF5A623), // Couleur Or/Jaune CongoMatch
        "bgColor": const Color(0xFFFFF9E6),
        "title": "Nouveau Match ! 🎉",
        "description": "L'entreprise TechNova RDC a consulté votre profil et souhaite planifier un entretien avec vous.",
        "time": "Il y a 10 min",
        "isUnread": true,
      },
      // {
      //   "icon": Icon(Icons.briefcase_outline),
      //   "iconColor": const Color(0xFF0B4D3B), // Vert CongoMatch
      //   "bgColor": const Color(0xFFE7EFEA),
      //   "title": "Nouvelle offre disponible",
      //   "description": "Une offre de 'Développeur Mobile' correspondant à vos compétences a été publiée par Vodacom Congo.",
      //   "time": "Il y a 2 heures",
      //   "isUnread": true,
      // },
      {
        "icon": Icons.check_circle_outline_rounded,
        "iconColor": Colors.grey.shade600,
        "bgColor": const Color(0xFFF4F4F4),
        "title": "Candidature transmise",
        "description": "Votre postulation pour le poste d'Analyste Financier chez BanqueVert Congo a bien été envoyée.",
        "time": "Il y a 1 jour",
        "isUnread": false,
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),

          // LIGNE DE TITRE + BOUTON TOUT LIRE
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Notifications",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0B4D3B),
                ),
              ),
              TextButton(
                onPressed: () {
                  // TODO: [LOGIQUE] Marquer toutes les notifications comme lues
                },
                child: const Text(
                  "Tout marquer lu",
                  style: TextStyle(
                    color: Color(0xFF0B4D3B),
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // LISTE DES NOTIFICATIONS
          Expanded(
            child: notifications.isEmpty
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.notifications_off_outlined, size: 54, color: Colors.grey.shade400),
                  const SizedBox(height: 12),
                  Text(
                    "Vous n'avez aucune notification",
                    style: TextStyle(color: Colors.grey.shade500, fontSize: 14, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            )
                : ListView.builder(
              itemCount: notifications.length,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.only(bottom: 20),
              itemBuilder: (context, index) {
                final notif = notifications[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    // Si la notification est non-lue, on peut ajouter une légère bordure ou un indicateur
                    border: notif['isUnread']
                        ? Border.all(color: const Color(0xFF0B4D3B).withOpacity(0.15), width: 1.5)
                        : null,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Rond de l'icône à gauche
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: notif['bgColor'],
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          notif['icon'],
                          color: notif['iconColor'],
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 14),

                      // Contenu textuel
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  notif['title'],
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: notif['isUnread'] ? FontWeight.bold : FontWeight.w600,
                                    color: const Color(0xFF1E1E1E),
                                  ),
                                ),
                                Text(
                                  notif['time'],
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Colors.grey.shade400,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              notif['description'],
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey.shade600,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }


  // ==========================================
  // VUE 4 : CONTENU DE LA PAGE PROFIL
  // ==========================================
  Widget _buildProfilContent() {
    final List<String> skills = ["Flutter", "Dart", "Firebase", "UI/UX Design", "Git"];

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),

          // TITRE PRINCIPAL
          const Text(
            "Mon Profil",
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0B4D3B),
            ),
          ),
          const SizedBox(height: 24),

          // CARD EN-TÊTE : AVATAR + INFOS
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: [
                // Grand Avatar circulaire avec initiales
                Container(
                  width: 80,
                  height: 80,
                  decoration: const BoxDecoration(
                    color: Color(0xFF0B4D3B),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Text(
                      "MK",
                      style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                // Nom complet
                const Text(
                  "Marie Kabila",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1E1E1E)),
                ),
                const SizedBox(height: 6),
                // Spécialité ou Titre Pro
                Text(
                  "Développeuse d'applications mobiles",
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade600, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 12),
                // Ville / Localisation
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.location_on_outlined, size: 16, color: Colors.grey.shade500),
                    const SizedBox(width: 4),
                    Text(
                      "Kinshasa, RDC",
                      style: TextStyle(color: Colors.grey.shade600, fontSize: 13, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // SECTION : LE CV DU CANDIDAT
          const Text(
            "Mon Curriculum Vitae (CV)",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1E1E1E)),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.picture_as_pdf_rounded, color: Colors.red.shade700),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "CV_Marie_Kabila.pdf",
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF1E1E1E)),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Ajouté le 15 Mai 2026",
                        style: TextStyle(fontSize: 12, color: Colors.grey.shade400),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {
                    // TODO: [LOGIQUE] Modifier ou téléverser un autre fichier CV
                  },
                  icon: const Icon(Icons.edit_outlined, color: Color(0xFF0B4D3B)),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // SECTION : COMPÉTENCES AFFICHÉES EN WRAP
          const Text(
            "Compétences",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1E1E1E)),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: skills.map((skill) {
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE7EFEA), // Fond vert très clair
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    skill,
                    style: const TextStyle(
                      color: Color(0xFF0B4D3B),
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 24),

          // SECTION : OPTIONS ET PARAMÈTRES
          const Text(
            "Paramètres du compte",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1E1E1E)),
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                _buildMenuTile(
                    Icons.person_outline_rounded,
                    "Modifier mes informations personnelles",
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const EditPersonalInfoScreen()),
                      );
                    }


                ),
                const Divider(height: 1, indent: 56, color: Color(0xFFF1F3F2)),
                _buildMenuTile(
                    Icons.school_outlined,
                    "Parcours académique & Diplômes",
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const AcademicPathScreen()),
                      );
                    }
                ),
                const Divider(height: 1, indent: 56, color: Color(0xFFF1F3F2)),


                _buildMenuTile(
                  Icons.lock_outline_rounded,
                  "Changer mon mot de passe",
                      () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const ChangePasswordScreen()),
                    );
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),

          // BOUTON DE DÉCONNEXION EN BAS
          SizedBox(
            width: double.infinity,
            height: 56,
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: Colors.red.shade50,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              onPressed: () {
                // TODO: [NAVIGATION] Redirection vers l'écran de Login
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()), // Remplace par le nom exact de ton écran de connexion
                      (route) => false, // Cette ligne efface tout l'historique de navigation pour éviter que le recruteur puisse faire "Retour" après s'être déconnecté
                );
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.logout_rounded, color: Colors.red.shade700, size: 20),
                  const SizedBox(width: 10),
                  Text(
                    "Se déconnecter",
                    style: TextStyle(color: Colors.red.shade700, fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 90), // Espace de sécurité pour ne pas être masqué par la barre du bas
        ],
      ),
    );
  }


  // Composant réutilisable pour dessiner les options du menu
  Widget _buildMenuTile(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color(0xFFE8F2ED), // Ton fond vert clair signature
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(icon, color: const Color(0xFF0A4D3C), size: 22),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Color(0xFF1E1E1E),
        ),
      ),
      trailing: Icon(
        Icons.chevron_right_rounded,
        color: Colors.grey.shade400,
        size: 22,
      ),

      // ❌ L'ERREUR VIENT SÛREMENT D'ICI : Tu as probablement oublié d'associer le onTap
      onTap: onTap, //  Cette ligne transmet l'action de navigation au clic !
    );
  }




  Widget _buildAppList(List<Map<String, dynamic>> list) {
    return ListView.builder(
      itemCount: list.length,
      itemBuilder: (context, index) {
        final app = list[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 14),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
          child: Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(color: const Color(0xFFE7EFEA), borderRadius: BorderRadius.circular(12)),
                child: Center(child: Text(app['logo'], style: const TextStyle(color: Color(0xFF0B4D3B), fontWeight: FontWeight.bold, fontSize: 18))),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(app['title'], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(app['company'], style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
                    const SizedBox(height: 4),
                    Text(app['date'], style: TextStyle(fontSize: 11, color: Colors.grey.shade400)),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(color: app['statusColor'].withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                child: Text(app['status'], style: TextStyle(color: app['statusColor'], fontWeight: FontWeight.bold, fontSize: 11)),
              ),
            ],
          ),
        );
      },
    );
  }

  // ==========================================
  // ÉLÉMENT COMPOSANT DE NAVIGATION (BAS)
  // ==========================================
  Widget navItem(int index, IconData selectedIcon, IconData unselectedIcon, String label) {
    bool isActive = _currentIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = index; // Change la vue actuelle au clic !
        });
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            isActive ? selectedIcon : unselectedIcon,
            color: isActive ? const Color(0xFF0B4D3B) : Colors.grey,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: isActive ? const Color(0xFF0B4D3B) : Colors.grey,
              fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget actionButton(IconData icon) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, size: 18, color: Colors.grey.shade600),
    );
  }
}