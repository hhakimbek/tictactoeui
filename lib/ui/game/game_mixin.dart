import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tictactoeui/components/texts.dart';
import 'package:tictactoeui/ui/game/game_screen.dart';

mixin GameMixin on State<GameScreen>{
  final List<String> board = List.filled(9, '');
  bool isOTurn = true;
  int oScore = 0;
  int xScore = 0;
  String statusText = AppTexts.turnOfPlayerO;
  bool roundFinished = false;

  static const List<List<int>> winPatterns = <List<int>>[
    <int>[0, 1, 2],
    <int>[3, 4, 5],
    <int>[6, 7, 8],
    <int>[0, 3, 6],
    <int>[1, 4, 7],
    <int>[2, 5, 8],
    <int>[0, 4, 8],
    <int>[2, 4, 6],
  ];

  void handleTap(int index) {
    if (board[index].isNotEmpty || roundFinished) {
      return;
    }

    setState(() {
      board[index] = isOTurn ? 'O' : 'X';
      checkResult();
      if (!roundFinished) {
        isOTurn = !isOTurn;
        statusText = isOTurn ? AppTexts.turnOfPlayerO : AppTexts.turnOfPlayerX;
      }
    });
  }

  void checkResult() {
    for (final pattern in winPatterns) {
      final String first = board[pattern[0]];
      if (first.isEmpty) {
        continue;
      }

      if (first == board[pattern[1]] && first == board[pattern[2]]) {
        roundFinished = true;
        if (first == 'O') {
          oScore++;
          statusText = AppTexts.winOfPlayerO;
        } else {
          xScore++;
          statusText = AppTexts.winOfPlayerX;
        }
        return;
      }
    }

    if (!board.contains('')) {
      roundFinished = true;
      statusText = 'Draw!';
    }
  }

  void clearBoard() {
    setState(() {
      for (int i = 0; i < board.length; i++) {
        board[i] = '';
      }
      roundFinished = false;
      isOTurn = true;
      statusText = AppTexts.turnOfPlayerO;
    });
  }

  void resetAll() {
    setState(() {
      for (int i = 0; i < board.length; i++) {
        board[i] = '';
      }
      oScore = 0;
      xScore = 0;
      roundFinished = false;
      isOTurn = true;
      statusText = AppTexts.turnOfPlayerO;
    });
  }

  Color cellColor(String value) {
    if (value == 'O') {
      return Colors.redAccent;
    }
    return Colors.white;
  }
}