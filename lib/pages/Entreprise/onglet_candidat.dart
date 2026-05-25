import 'package:flutter/material.dart';

class CompanyApplicantsView extends StatefulWidget {
  const CompanyApplicantsView({super.key});

  @override
  State<CompanyApplicantsView> createState() => _CompanyApplicantsViewState();
}

class _CompanyApplicantsViewState extends State<CompanyApplicantsView> {
  // Index du filtre sélectionné : 0 = Tous, 1 = À l'étude, 2 = Entretien, 3 = Accepté
  int selectedFilterIndex = 0;
  final List<String> filters = ["Tous", "À l'étude", "Entretien", "Accepté"];

  // Liste fictive des candidats ayant postulé chez TechNova RDC
  final List<Map<String, dynamic>> applicants = [
    {
      "name": "Christian Mukendi",
      "role": "Développeur Mobile Flutter",
      "targetJob": "Développeur Full Stack",
      "status": "À l'étude",
      "matchScore": 95,
      "date": "Hier",
      "initials": "CM"
    },
    {
      "name": "Sephora Mbala",
      "role": "UI/UX Designer",
      "targetJob": "Designer UX/UI",
      "status": "Entretien",
      "matchScore": 88,
      "date": "Il y a 2 jours",
      "initials": "SM"
    },
    {
      "name": "Nathan Ikolo",
      "role": "Full Stack Dev",
      "targetJob": "Développeur Full Stack",
      "status": "Tous", // Équivalent à en attente
      "matchScore": 72,
      "date": "Il y a 3 jours",
      "initials": "NI"
    },
    {
      "name": "Arlette Kabedi",
      "role": "Scrum Master / PM",
      "targetJob": "Chef de Projet Agile",
      "status": "Accepté",
      "matchScore": 91,
      "date": "Il y a 1 semaine",
      "initials": "AK"
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Filtrer dynamiquement la liste selon l'onglet sélectionné
    List<Map<String, dynamic>> filteredApplicants = applicants.where((applicant) {
      if (selectedFilterIndex == 0) return true; // "Tous"
      return applicant['status'] == filters[selectedFilterIndex];
    }).toList();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 24),
          // ================= TITRE DE LA VUE =================
          const Text(
            "Candidatures",
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E1E1E),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            "Suivez et gérez les profils postulants",
            style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
          ),

          const SizedBox(height: 20),

          // ================= BARRE DE RECHERCHE CANDIDAT =================
          Container(
            height: 50,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.02),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                )
              ],
            ),
            child: Row(
              children: [
                Icon(Icons.search, color: Colors.grey.shade400, size: 22),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "Rechercher un nom ou un poste...",
                      hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // ================= FILTRES HORIZONTAUX (CHIPS) =================
          SizedBox(
            height: 38,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: filters.length,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                bool isSelected = selectedFilterIndex == index;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedFilterIndex = index;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 10),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      color: isSelected ? const Color(0xFF0A4D3C) : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected ? Colors.transparent : Colors.grey.shade200,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        filters[index],
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.grey.shade600,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 20),

          // ================= LISTE DES CANDIDATS FILTRÉS =================
          Expanded(
            child: filteredApplicants.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
              itemCount: filteredApplicants.length,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.only(bottom: 20),
              itemBuilder: (context, index) {
                final applicant = filteredApplicants[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.02),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      )
                    ],
                  ),
                  child: Row(
                    children: [
                      // 1. Avatar en initiales (Design épuré)
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE8F2ED),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Center(
                          child: Text(
                            applicant['initials'],
                            style: const TextStyle(
                              color: Color(0xFF0A4D3C),
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),

                      // 2. Infos textuelles du candidat
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              applicant['name'],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Color(0xFF1E1E1E),
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              applicant['role'],
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(height: 6),
                            // Badge de l'offre ciblée
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade100,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                "Poste : ${applicant['targetJob']}",
                                style: TextStyle(
                                  color: Colors.grey.shade700,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // 3. Score de Matching & Indicateur temporel
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          // Badge Score de matching (Vert si > 85%, orange sinon)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: applicant['matchScore'] >= 85
                                  ? const Color(0xFFE8F2ED)
                                  : const Color(0xFFFFF3DF),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              "${applicant['matchScore']}% Match",
                              style: TextStyle(
                                color: applicant['matchScore'] >= 85
                                    ? const Color(0xFF0A4D3C)
                                    : Colors.orange.shade800,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            applicant['date'],
                            style: TextStyle(
                              color: Colors.grey.shade400,
                              fontSize: 11,
                            ),
                          ),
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

  // Widget affiché s'il n'y a aucun candidat dans le filtre sélectionné
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.people_outline_rounded, size: 64, color: Colors.grey.shade300),
          const SizedBox(height: 14),
          Text(
            "Aucun candidat trouvé",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            "Les postulations de cette catégorie s'afficheront ici.",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey.shade400, fontSize: 13),
          ),
        ],
      ),
    );
  }
}