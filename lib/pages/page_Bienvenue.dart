// lib/screens/splash_screen.dart
import 'package:flutter/material.dart';
// TODO: Importer votre fichier de gestion des routes ou l'écran suivant
import 'package:congomatch/pages/page_Connexion.dart';
import 'package:congomatch/themes/app_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState() ;

    // Lance la logique de navigation après l'initialisation
    _navigateToNextScreen();
  }

  /// Gère la logique d'attente et de redirection (Firebase Auth)
  /// Gère la logique d'attente et de redirection
  Future<void> _navigateToNextScreen() async {
    // 1. Simule un temps de chargement pour le Splash (3 secondes)
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    // TODO: [LOGIQUE FIREBASE AUTH - À BRANCHER PLUS TARD]
    // Pour le moment, on navigue directement vers l'étape 2 candidate-signup-2

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => const LoginScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Enlever la couleur de fond du scaffold car on utilise une image de fond complète
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          // 1. Fond d'écran : Image avec le dégradé et les motifs géométriques
          const BackgroundPattern(),

          // 2. Contenu principal centré
          SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // --- Le Logo Principal (Icône visage doré) ---
                    // Utilisation d'un ShaderMask pour recréer l'effet de lueur dorée
                    ShaderMask(
                      shaderCallback: (bounds) => const LinearGradient(
                        colors: [AppTheme.accentGold, Color(0xFFFFF3C4)], // Dégradé léger pour lueur
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ).createShader(bounds),
                      child: Image.asset(
                        'assets/images/logo.png',
                        height: 120, // Ajuster selon l'image d'origine
                        fit: BoxFit.contain,
                        color: Colors.white, // Nécessaire pour le ShaderMask
                      ),
                    ),
                    const SizedBox(height: 32),

                    // --- Le Titre : CongoMatch ---
                    Text(
                      'CongoMatch',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: AppTheme.surfaceWhite, // Force la couleur car le thème est "light"
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // --- Le Slogan ---
                    Text(
                      'Connecter les talents\naux opportunités',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppTheme.surfaceWhite, // Force la couleur car le thème est "light"
                        height: 1.3, // Améliore la lisibilité de l'espacement des lignes
                      ),
                    ),
                    const SizedBox(height: 80), // Espace avant le spinner
                  ],
                ),
              ),
            ),
          ),

          // 3. Indicateur de chargement en bas centré
          Positioned(
            bottom: 60,
            left: 0,
            right: 0,
            child: Center(
              child: SizedBox(
                height: 40,
                width: 40,
                child: CircularProgressIndicator(
                  // Utilisation de la couleur Dorée de la charte
                  valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.accentGold),
                  strokeWidth: 3,
                  // Optionnel : Légère lueur (glow) autour du spinner
                  backgroundColor: AppTheme.accentGold.withOpacity(0.1),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Widget séparé pour le fond d'écran complexe afin de garder le build propre.
class BackgroundPattern extends StatelessWidget {
  const BackgroundPattern({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Image.asset(
        // TODO: Demander au designer d'exporter ce fond (dégradé vert + lignes dorées)
        'assets/images/bd_page_Bienvenue.png',
        fit: BoxFit.cover,
        // Assure que l'image se place bien derrière la barre de statut
        alignment: Alignment.center,
      ),
    );
  }
}