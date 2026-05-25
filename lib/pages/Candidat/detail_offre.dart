import 'package:flutter/material.dart';

class JobDetailScreen extends StatelessWidget {
  final Map<String, dynamic> job;

  const JobDetailScreen({super.key, required this.job});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),

      // BARRE SUPÉRIEURE AVEC BOUTON RETOUR
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF0B4D3B)),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark_border_rounded, color: Color(0xFF0B4D3B)),
            onPressed: () {},
          ),
        ],
      ),

      // BOUTON FIXED "POSTULER MAINTENANT" TOUT EN BAS
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(22),
            topRight: Radius.circular(22),
          ),
        ),
        child: SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFF5A623), // Ton orange/or de CongoMatch
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 0,
            ),
            onPressed: () {
              // TODO: [LOGIQUE] Envoyer la candidature ou ouvrir un formulaire
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Votre candidature pour ${job['title']} a été envoyée !"),
                  backgroundColor: const Color(0xFF0B4D3B),
                ),
              );
            },
            child: const Text(
              "Postuler maintenant",
              style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),

      // CORPS DU DÉTAIL DE L'OFFRE
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),

            // EN-TÊTE DE L'OFFRE (LOGO + POSTE + ENTREPRISE)
            Center(
              child: Column(
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: const Color(0xFF0B4D3B),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        job['logo'],
                        style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    job['title'],
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1E1E1E)),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    job['company'],
                    style: TextStyle(fontSize: 15, color: Colors.grey.shade600, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 12),

                  // Badge Tag (ex: IT, Finance)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF2D8),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      job['tag'],
                      style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.bold, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 26),

            // BLOC INFOS RAPIDES (LIEU & SALAIRE)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined, color: Color(0xFF0B4D3B), size: 22),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Lieu", style: TextStyle(fontSize: 12, color: Colors.grey)),
                          Text(job['location'], style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ],
                  ),
                  Container(width: 1, height: 30, color: Colors.grey.shade300),
                  Row(
                    children: [
                      const Icon(Icons.attach_money_rounded, color: Color(0xFF0B4D3B), size: 22),
                      const SizedBox(width: 4),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Salaire", style: TextStyle(fontSize: 12, color: Colors.grey)),
                          Text(job['salary'].split('/')[0], style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // DESCRIPTION DU POSTE
            const Text(
              "Description du poste",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1E1E1E)),
            ),
            const SizedBox(height: 10),
            Text(
              job['description'],
              style: TextStyle(color: Colors.grey.shade700, fontSize: 14, height: 1.5),
            ),
            const SizedBox(height: 16),
            Text(
              "Nous recherchons un profil dynamique, autonome et capable de travailler en équipe pour relever les défis de nos clients en République Démocratique du Congo. Une expérience avec les outils modernes est un atout majeur.",
              style: TextStyle(color: Colors.grey.shade700, fontSize: 14, height: 1.5),
            ),

            const SizedBox(height: 24),

            // EXIGENCES / PRÉREQUIS
            const Text(
              "Exigences de l'offre",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1E1E1E)),
            ),
            const SizedBox(height: 10),
            _buildRequirementItem("Diplôme en Informatique, Gestion ou domaine équivalent."),
            _buildRequirementItem("Maîtrise des technologies mentionnées dans la description."),
            _buildRequirementItem("Résider à Kinshasa ou être disponible pour un travail à distance stable."),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildRequirementItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.check_circle_rounded, color: Color(0xFF0B4D3B), size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(color: Colors.grey.shade700, fontSize: 14, height: 1.3),
            ),
          ),
        ],
      ),
    );
  }
}