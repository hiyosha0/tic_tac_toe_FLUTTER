import 'package:tic_tac_toe/models/score_store_model.dart';

class GameStatusChecker {
  /// Checks the current game status and updates scores accordingly.
  /// Returns a map with winner information and updated scores.
  static Future<Map<String, dynamic>> checkGameStatus({
    required List<String> board,
    required String playerSide,
    required String playerName,
    required int currentPlayerScore,
    required int currentAiScore,
  }) async {
    String winner = '';
    int playerScore = currentPlayerScore;
    int aiScore = currentAiScore;

    if (_checkWinner(board, 'x')) {
      String winnerName = playerSide == 'x' ? playerName : 'AI';
      winner = '$winnerName wins!';
      if (playerSide == 'x') {
        playerScore++;
        // Save win to persistent storage
        await ScoreStore.saveWin(playerName);
      } else {
        aiScore++;
        // Save loss to persistent storage
        await ScoreStore.saveLoss(playerName);
      }
    } else if (_checkWinner(board, 'o')) {
      String winnerName = playerSide == 'o' ? playerName : 'AI';
      winner = '$winnerName wins!';
      if (playerSide == 'o') {
        playerScore++;
        // Save win to persistent storage
        await ScoreStore.saveWin(playerName);
      } else {
        aiScore++;
        // Save loss to persistent storage
        await ScoreStore.saveLoss(playerName);
      }
    } else if (!board.contains('')) {
      winner = 'Draw!';
      // Save draw to persistent storage
      await ScoreStore.saveDraw(playerName);
    }

    return {'winner': winner, 'playerScore': playerScore, 'aiScore': aiScore};
  }

  /// Helper method to check if a player has won
  static bool _checkWinner(List<String> board, String player) {
    List<List<int>> winPatterns = [
      [0, 1, 2], // Top row
      [3, 4, 5], // Middle row
      [6, 7, 8], // Bottom row
      [0, 3, 6], // Left column
      [1, 4, 7], // Middle column
      [2, 5, 8], // Right column
      [0, 4, 8], // Diagonal top-left to bottom-right
      [2, 4, 6], // Diagonal top-right to bottom-left
    ];

    // Check if all three positions in the pattern have the same player
    for (var pattern in winPatterns) {
      if (board[pattern[0]] == player &&
          board[pattern[1]] == player &&
          board[pattern[2]] == player) {
        return true;
      }
    }
    return false;
  }

  /// Public method to check if a player has won (for AI logic)
  static bool checkWinner(List<String> board, String player) {
    return _checkWinner(board, player);
  }
}
