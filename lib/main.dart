import 'package:congomatch/pages/Candidat/accueil_page.dart';
import 'package:congomatch/pages/Candidat/change_mpass.dart';
import 'package:congomatch/pages/Candidat/edit_info_personnelle.dart';
import 'package:congomatch/pages/Candidat/parcour_academique.dart';
import 'package:congomatch/pages/Entreprise/accueil_page.dart';
import 'package:congomatch/pages/Entreprise/form_offre.dart';
import 'package:congomatch/pages/page_Bienvenue.dart';
import 'package:congomatch/pages/page_Connexion.dart';
// import 'package:congomatch/pages/Candidat/bienvenue.dart';
import 'package:flutter/material.dart';
import 'themes/app_theme.dart';


// Importe ta future page de connexion ici

void main() {
  runApp(const CongoMatchApp());
}

class CongoMatchApp extends StatelessWidget {
  const CongoMatchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CongoMatch',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme, // Ton thème est branché ici !
      // home:CreateJobScreen(),
      home:LoginScreen(),
      // Ton premier écran est branché ici !

    );
  }
}