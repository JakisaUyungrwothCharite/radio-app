import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:radio_flutter/source/soourceRadio.dart';
import 'package:radio_flutter/widgets/waveform_widget.dart';

class PlayerScreen extends StatelessWidget {
  const PlayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ✅ Écouter les changements du provider
    final provider = Provider.of<RadioProvider>(context, listen: true);

    return Scaffold(
      backgroundColor: const Color(0xFFF2D1C9),
      body: Column(
        children: [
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

          const SizedBox(height: 40),

          // LOGO IMAGE - CORRIGÉ
          Container(
            height: 160,
            width: 160,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child:
                provider.currentRadio?.favicon != null &&
                    provider.currentRadio!.favicon.isNotEmpty
                ? Image.network(
                    provider.currentRadio!.favicon,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.radio, size: 80);
                    },
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) {
                        return child;
                      }
                      return Center(
                        child: CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded /
                                    loadingProgress.expectedTotalBytes!
                              : null,
                        ),
                      );
                    },
                  )
                : const Icon(Icons.radio, size: 80),
          ),

          const SizedBox(height: 20),

          // INFORMATIONS DE LA STATION
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black,
              ), // Style du libellé "Station:"
            ),
          ),
          Text(
            "Station: ${provider.currentRadio?.name ?? "Aucune"}",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFFA65C41),
            ),
          ),

          Text(
            "Pays: ${provider.currentRadio?.country ?? 'N/A'}",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFFA65C41),
            ),
          ),

          Text(
            "Genre: ${provider.currentRadio?.genre ?? 'N/A'}",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFFA65C41),
            ),
          ),

          const SizedBox(height: 10),

          WaveAnimation(isPlaying: provider.isPlaying),

          const Spacer(),

          // BOTTOM PANEL - CONTRÔLES
          Container(
            height: 400,
            decoration: const BoxDecoration(
              color: Color(0xFFEABBA0),
              borderRadius: BorderRadius.vertical(top: Radius.circular(50)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // BOUTON PRÉCÉDENT
              Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle, // Forme circulaire
                    border: Border.all(
                      color: const Color(0xFFCA855E), // Couleur du contour
                      width: 2.0, // Épaisseur du contour
                    ),
                    // Optionnel : Color(0xFFF5E6DA) pour un fond léger
                    color: Colors.transparent, 
                  ),
                  child: IconButton(
                    icon: const Icon(
                      Icons.skip_previous,
                      size: 40,
                      color: Color(0xFF6B3E2E),
                    ),
                    onPressed: provider.isLoading ? null : provider.previous,
                  ),
                ),


                // BOUTON PLAY/PAUSE
                GestureDetector(
                  onTap: provider.isLoading
                      ? null
                      : () async {
                          if (provider.isPlaying) {
                            await provider.pause();
                          } else {
                            await provider.play();
                          }
                        },
                  child: Container(
                    height: 80,
                    width: 80,
                    decoration: const BoxDecoration(
                      color: Color(0xFF6B3E2E),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      provider.isPlaying ? Icons.pause : Icons.play_arrow,
                      color: const Color(0XFFD18052),
                      size: 40,
                    ),
                  ),
                ),

                // BOUTON SUIVANT
                 
                Container(
                  
                   decoration: BoxDecoration(
                    shape: BoxShape.circle, // Forme circulaire
                    border: Border.all(
                      color: const Color(0xFFCA855E), // Couleur du contour     
                      
                     ), // Épaisseur du contour
                    ),
                  child: IconButton(
                    icon: const Icon(
                      Icons.skip_next,
                      size: 40,
                      color: Color(0xFF6B3E2E),
                    ),
                    onPressed: provider.isLoading ? null : provider.next,
                  ),
                ),
                
              ],
            ),
          ),
        ],
      ),
    );
  }
}
