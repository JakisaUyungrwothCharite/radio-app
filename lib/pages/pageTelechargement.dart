import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../source/soourceRadio.dart';
import 'pageLecture.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    // Charger les radios dès l'ouverture
    Future.microtask(() {
      Provider.of<RadioProvider>(context, listen: false).loadRadios();
    });
  }

  @override
  Widget build(BuildContext context) {
    final radioProvider = Provider.of<RadioProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF2D1C9),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            

            // TITRE EN HAUT
            const SizedBox(height: 20),

                /// TITRE AVEC BORDURE NOIRE
                Stack(
                  alignment: Alignment.center,
                  children: [

                    /// BORDURE
                    Text(
                      "RadioApp",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.oleoScriptSwashCaps(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        foreground: Paint()
                          ..style = PaintingStyle.stroke
                          ..strokeWidth = 6
                          ..color = Colors.black,
                      ),
                    ),

                    /// TEXTE INTERIEUR
                    Text(
                      "RadioApp",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.oleoScriptSwashCaps(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFA65C41),
                      ),
                    ),
                  ],
                ),

           


            const SizedBox(height: 10),

            // AFFICHER LE LOADER SI LES RADIOS NE SONT PAS CHARGÉES
            if (radioProvider.isLoading)
              const Expanded(
                child: Center(
                  child: CircularProgressIndicator(
                    color: Color(0xFF6B3E2E),
                  ),
                ),
              )
            else
              // LISTE DES RADIOS
              Expanded(
                child: ListView.builder(
                  itemCount: radioProvider.radios.length,
                  itemBuilder: (context, index) {
                    final radio = radioProvider.radios[index];

                    return ListTile(
                      leading: radio.favicon.isNotEmpty
                          ? Image.network(
                              radio.favicon,
                              width: 40,
                              errorBuilder: (_, __, ___) =>
                                  const Icon(Icons.radio),
                            )
                          : const Icon(Icons.radio),
                      title: Text(radio.name),
                      subtitle: Text(radio.country),
                      onTap: () async {
                        // Sélectionner la radio dans le provider
                        await radioProvider.selectRadio(radio);

                        // Ouvrir le PlayerScreen
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const PlayerScreen(),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}