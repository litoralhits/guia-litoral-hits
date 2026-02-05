import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../services/radio_player_service.dart';

class MiniPlayer extends StatelessWidget {
  const MiniPlayer({super.key});

  @override
  Widget build(BuildContext context) {
    final radio = context.watch<RadioPlayerService>();
    return Container(
      color: Colors.black87,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            const Icon(Icons.radio, color: Colors.white),
            const SizedBox(width: 8),
            const Expanded(
              child: Text('Guia Litoral Hits', style: TextStyle(color: Colors.white)),
            ),
            IconButton(
              onPressed: radio.toggle,
              icon: Icon(
                radio.isPlaying ? Icons.pause_circle : Icons.play_circle,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
