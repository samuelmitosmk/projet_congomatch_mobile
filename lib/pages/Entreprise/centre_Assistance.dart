import 'package:flutter/material.dart';

class CompanyHelpCenterScreen extends StatelessWidget {
  const CompanyHelpCenterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F9FA),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF1E1E1E), size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Centre d'assistance",
          style: TextStyle(color: Color(0xFF1E1E1E), fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // En-tête accrocheur d'aide
              const Text("Comment pouvons-nous vous aider aujourd'hui ?", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1E1E1E))),
              const SizedBox(height: 14),

              // Recherche interne d'aide
              Container(
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.01), blurRadius: 10)]),
                child: const TextField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: "Rechercher un guide, un problème...",
                    prefixIcon: Icon(Icons.search, color: Color(0xFF0A4D3C)),
                    contentPadding: EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
              const SizedBox(height: 28),

              const Text("Canaux de Support Rapides", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey)),
              const SizedBox(height: 12),

              // RANGÉE DES SUPPORTS CLIQUEBLES
              Row(
                children: [
                  _buildSupportCard(Icons.support_agent_rounded, "Support Mail", "Réponse sous 24h", const Color(0xFFE8F2ED), const Color(0xFF0A4D3C)),
                  const SizedBox(width: 12),
                  _buildSupportCard(Icons.chat_bubble_outline_rounded, "WhatsApp Tech", "Assistance Directe", const Color(0xFFEFFFEE), Colors.green.shade700),
                ],
              ),
              const SizedBox(height: 28),

              const Text("Questions fréquentes (FAQ)", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey)),
              const SizedBox(height: 12),

              // ACCORDÉONS FAQ DE PRESTIGE
              _buildFaqTile("Comment modifier les critères d'une offre active ?", "Pour modifier une offre, allez sur votre Dashboard principal, cliquez sur les 3 points à droite de l'offre concernée puis sélectionnez 'Modifier l'offre'."),
              _buildFaqTile("Le volume de candidatures est-il limité ?", "Non, chaque offre peut stocker autant de profils que désiré. La jauge affiche un indicateur de traitement de 50 profils recommandés par défaut."),
              _buildFaqTile("Comment contacter un candidat sélectionné ?", "Directement depuis l'onglet 'Candidats' (Index 1) en cliquant sur son profil pour voir ses contacts téléphoniques ou mail."),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSupportCard(IconData icon, String title, String sub, Color bg, Color iconColor) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey.shade100)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: iconColor, size: 22)),
            const SizedBox(height: 14),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            const SizedBox(height: 4),
            Text(sub, style: const TextStyle(color: Colors.grey, fontSize: 11)),
          ],
        ),
      ),
    );
  }

  Widget _buildFaqTile(String question, String answer) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: ExpansionTile(
        title: Text(question, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700, color: Color(0xFF1E1E1E))),
        iconColor: const Color(0xFF0A4D3C),
        collapsedIconColor: Colors.grey,
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: [
          Text(answer, style: TextStyle(color: Colors.grey.shade600, fontSize: 12.5, height: 1.4)),
        ],
      ),
    );
  }
}