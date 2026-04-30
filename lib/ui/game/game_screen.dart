import 'package:flutter/material.dart';
import 'package:tictactoeui/components/colors.dart';
import 'package:tictactoeui/components/texts.dart';
import 'package:tictactoeui/ui/game/game_mixin.dart';
import 'package:tictactoeui/ui/game/widgets/score_column.dart';
import 'package:tictactoeui/ui/game/widgets/tap_box.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> with GameMixin {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(AppTexts.game),
        centerTitle: true,
        backgroundColor: AppColors.background,
        actions: [
          IconButton(
            onPressed: resetAll,
            icon: const Icon(Icons.refresh),
            tooltip: AppTexts.resetGame,
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: <Widget>[
                  ScoreColumn(label: 'Player O', score: oScore),
                  ScoreColumn(label: 'Player X', score: xScore),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.builder(
                itemCount: 9,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                ),
                itemBuilder: (BuildContext context, int index) {
                  final String value = board[index];
                  return TapBox(value: value, index: index, onTap: handleTap, cellColor: cellColor);
                },
              ),
            ),
            Text(
              statusText,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            if (roundFinished)
              TextButton(
                onPressed: clearBoard,
                child: Text(AppTexts.nextRound),
              ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}


