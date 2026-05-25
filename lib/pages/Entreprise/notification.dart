import 'package:flutter/material.dart';

class CompanyNotificationsScreen extends StatefulWidget {
  const CompanyNotificationsScreen({super.key});

  @override
  State<CompanyNotificationsScreen> createState() => _CompanyNotificationsScreenState();
}

class _CompanyNotificationsScreenState extends State<CompanyNotificationsScreen> {
  // Liste fictive des notifications reçues par TechNova RDC
  final List<Map<String, dynamic>> notifications = [
    {
      "id": 1,
      "title": "Nouvelle candidature reçue",
      "description": "Christian Mukendi a postulé pour le poste de Développeur Full Stack.",
      "time": "Il y a 10 min",
      "type": "candidacy", // Type candidature (Vert)
      "isUnread": true,
    },
    {
      "id": 2,
      "title": "Alerte Matching Élevé 🚀",
      "description": "Le profil de Sephora Mbala correspond à 95% à votre offre de UI/UX Designer.",
      "time": "Il y a 2 heures",
      "type": "match", // Type matching premium (Jaune)
      "isUnread": true,
    },
    {
      "id": 3,
      "title": "Entretien confirmé",
      "description": "Nathan Ikolo a accepté votre invitation pour un entretien ce vendredi à 14h.",
      "time": "Hier",
      "type": "interview", // Type entretien (Bleu)
      "isUnread": false,
    },
    {
      "id": 4,
      "title": "Mise à jour du système",
      "description": "L'application CongoMatch a été mise à jour vers la version 1.2 pour plus de fluidité.",
      "time": "Il y a 3 jours",
      "type": "system", // Type info système (Gris)
      "isUnread": false,
    },
  ];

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
          "Notifications",
          style: TextStyle(color: Color(0xFF1E1E1E), fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
        actions: [
          // Bouton pour tout marquer comme lu
          TextButton(
            onPressed: () {
              setState(() {
                for (var notification in notifications) {
                  notification['isUnread'] = false;
                }
              });
            },
            child: const Text(
              "Tout lire",
              style: TextStyle(color: Color(0xFF0A4D3C), fontWeight: FontWeight.w600, fontSize: 13),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: notifications.isEmpty
          ? _buildEmptyNotifications()
          : ListView.builder(
        itemCount: notifications.length,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        itemBuilder: (context, index) {
          final notif = notifications[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              // Si la notification n'est pas lue, on met une légère bordure verte
              border: Border.all(
                color: notif['isUnread'] ? const Color(0xFF0A4D3C).withOpacity(0.15) : Colors.transparent,
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.01),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Icone de gauche stylisée selon le type
                _buildNotificationIcon(notif['type']),
                const SizedBox(width: 14),

                // Contenu textuel
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              notif['title'],
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                color: notif['isUnread'] ? const Color(0xFF0A4D3C) : const Color(0xFF1E1E1E),
                              ),
                            ),
                          ),
                          // Pastille rouge si non lu
                          if (notif['isUnread'])
                            Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        notif['description'],
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 13,
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        notif['time'],
                        style: TextStyle(
                          color: Colors.grey.shade400,
                          fontSize: 11,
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
    );
  }

  // Génère un conteneur d'icône coloré selon le type de notification
  Widget _buildNotificationIcon(String type) {
    IconData iconData;
    Color bgColor;
    Color iconColor;

    switch (type) {
      case "candidacy":
        iconData = Icons.description_rounded;
        bgColor = const Color(0xFFE8F2ED); // Vert très clair
        iconColor = const Color(0xFF0A4D3C);
        break;
      case "match":
        iconData = Icons.auto_awesome_rounded;
        bgColor = const Color(0xFFFFF3DF); // Jaune/Orange clair
        iconColor = const Color(0xFFF5AE21);
        break;
      case "interview":
        iconData = Icons.calendar_today_rounded;
        bgColor = const Color(0xFFE8F0FE); // Bleu clair
        iconColor = const Color(0xFF1A73E8);
        break;
      default:
        iconData = Icons.notifications_none_rounded;
        bgColor = const Color(0xFFF5F5F5); // Gris clair
        iconColor = Colors.grey;
    }

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(iconData, color: iconColor, size: 20),
    );
  }

  // Écran vide s'il n'y a aucune notification
  Widget _buildEmptyNotifications() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.notifications_off_outlined, size: 64, color: Colors.grey.shade300),
          const SizedBox(height: 14),
          Text(
            "Votre boîte est vide",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 4),
          Text(
            "Toutes vos alertes s'afficheront ici.",
            style: TextStyle(color: Colors.grey.shade400, fontSize: 13),
          ),
        ],
      ),
    );
  }
}