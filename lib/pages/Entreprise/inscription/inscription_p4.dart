import 'package:flutter/material.dart';

import 'inscription_p5.dart';

class CompanySignup4Screen extends StatefulWidget {
  const CompanySignup4Screen({super.key});

  @override
  State<CompanySignup4Screen> createState() =>
      _CompanySignup4ScreenState();
}

class _CompanySignup4ScreenState
    extends State<CompanySignup4Screen> {
  final TextEditingController presentationController =
  TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F2),

      body: SafeArea(
        child: Column(
          children: [
            /// CONTENU
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),

                      /// HEADER
                      Row(
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              color: const Color(0xFFE7EFEC),
                              shape: BoxShape.circle,
                            ),
                            child: IconButton(
                              onPressed: () {},
                              icon: const Icon(
                                Icons.arrow_back,
                                color: Color(0xFF0A4733),
                                size: 20,
                              ),
                            ),
                          ),

                          const SizedBox(width: 14),

                          const Text(
                            "Inscription Entreprise",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF081C15),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),

                      /// STEPPER
                      Row(
                        children: [
                          buildStep(
                            icon: Icons.check,
                            active: true,
                          ),

                          buildLine(),

                          buildStep(
                            icon: Icons.check,
                            active: true,
                          ),

                          buildLine(),

                          buildStep(
                            icon: Icons.check,
                            active: true,
                          ),

                          buildLine(),

                          buildStepNumber(
                            number: "4",
                            active: true,
                          ),

                          buildLine(inactive: true),

                          buildStepNumber(
                            number: "5",
                            active: false,
                          ),
                          buildLine(inactive: true),

                          buildStepNumber(
                            number: "6",
                            active: false,
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),

                      /// TITRE
                      const Text(
                        "Profil entreprise",
                        style: TextStyle(
                          fontSize: 31,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF014737),
                        ),
                      ),

                      const SizedBox(height: 6),

                      const Text(
                        "Étape 4 sur 6",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 15,
                        ),
                      ),

                      const SizedBox(height: 30),

                      const Divider(),

                      const SizedBox(height: 18),

                      /// LOGO LABEL
                      const Text(
                        "Logo de l'entreprise",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1F2937),
                        ),
                      ),

                      const SizedBox(height: 16),

                      /// LOGO + BUTTON
                      Row(
                        children: [
                          Container(
                            width: 88,
                            height: 88,
                            decoration: BoxDecoration(
                              color: const Color(0xFF014737),
                              borderRadius:
                              BorderRadius.circular(18),
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.business_outlined,
                                color: Colors.white,
                                size: 34,
                              ),
                            ),
                          ),

                          const SizedBox(width: 18),

                          OutlinedButton(
                            onPressed: () {},
                            style: OutlinedButton.styleFrom(
                              padding:
                              const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 16,
                              ),
                              side: const BorderSide(
                                color: Color(0xFF014737),
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius.circular(14),
                              ),
                            ),
                            child: const Text(
                              "Téléverser un logo",
                              style: TextStyle(
                                color: Color(0xFF014737),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),

                      /// LABEL
                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: const [
                          Text(
                            "Présentation de l'entreprise *",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF1F2937),
                            ),
                          ),

                          Text(
                            "0/500",
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      /// TEXTFIELD
                      TextField(
                        controller: presentationController,
                        maxLines: 7,
                        style: TextStyle(
                          color: Colors.black,
                        ),
                        decoration: InputDecoration(
                          hintText:
                          "Décrivez votre entreprise, ses activités, sa mission et sa culture...",
                          hintStyle: const TextStyle(
                            color: Color(0xFFB4B4C4),
                            fontSize: 14,
                          ),

                          filled: true,
                          fillColor: const Color(0xFFF8F8F7),

                          contentPadding:
                          const EdgeInsets.all(16),

                          border: OutlineInputBorder(
                            borderRadius:
                            BorderRadius.circular(18),
                            borderSide: const BorderSide(
                              color: Color(0xFFDADADA),
                            ),
                          ),

                          enabledBorder: OutlineInputBorder(
                            borderRadius:
                            BorderRadius.circular(18),
                            borderSide: const BorderSide(
                              color: Color(0xFFDADADA),
                            ),
                          ),

                          focusedBorder: OutlineInputBorder(
                            borderRadius:
                            BorderRadius.circular(18),
                            borderSide: const BorderSide(
                              color: Color(0xFF014737),
                              width: 2,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ),

            /// BOTTOM BUTTON
            Container(
              padding: const EdgeInsets.fromLTRB(
                18,
                14,
                18,
                22,
              ),
              decoration: const BoxDecoration(
                color: Color(0xFFF4F4F2),
              ),
              child: SizedBox(
                width: double.infinity,
                height: 58,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const CompanySignup5Screen(),
                      ),
                    );
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                    const Color(0xFF014737),

                    elevation: 0,

                    shape: RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(18),
                    ),
                  ),

                  child: const Row(
                    mainAxisAlignment:
                    MainAxisAlignment.center,
                    children: [
                      Text(
                        "Suivant",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      SizedBox(width: 6),

                      Icon(
                        Icons.arrow_forward,
                        color: Colors.white,
                        size: 18,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// STEP VALIDÉ
  Widget buildStep({
    required IconData icon,
    bool active = false,
  }) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: active
            ? const Color(0xFF014737)
            : Colors.grey.shade300,
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        color: Colors.white,
        size: 16,
      ),
    );
  }

  /// STEP NUMBER
  Widget buildStepNumber({
    required String number,
    bool active = false,
  }) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: active
            ? const Color(0xFF014737)
            : const Color(0xFFE5E7EB),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          number,
          style: TextStyle(
            color:
            active ? Colors.white : Colors.grey,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  /// LIGNE
  Widget buildLine({bool inactive = false}) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(
          horizontal: 4,
        ),
        height: 2,
        color: inactive
            ? const Color(0xFFE5E7EB)
            : const Color(0xFF014737),
      ),
    );
  }
}