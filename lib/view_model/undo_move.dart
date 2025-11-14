class UndoMoveResult {
  final List<String> updatedBoard;
  final List<int> updatedMoveHistory;
  final String updatedCurrentPlayer;
  final String updatedWinner;
  final bool canUndo;

  UndoMoveResult({
    required this.updatedBoard,
    required this.updatedMoveHistory,
    required this.updatedCurrentPlayer,
    required this.updatedWinner,
    required this.canUndo,
  });
}

class UndoMove {
  /// Undoes the last two moves (player move + AI move) from the game
  /// Returns UndoMoveResult with updated game state
  static UndoMoveResult undoLastMoves({
    required List<String> currentBoard,
    required List<int> currentMoveHistory,
    required String playerSide,
    required String currentWinner,
  }) {
    // Check if we can undo (need at least 2 moves)
    if (currentMoveHistory.length < 2) {
      return UndoMoveResult(
        updatedBoard: List.from(currentBoard),
        updatedMoveHistory: List.from(currentMoveHistory),
        updatedCurrentPlayer: playerSide,
        updatedWinner: currentWinner,
        canUndo: false,
      );
    }

    // Create copies to avoid modifying original data
    List<String> newBoard = List.from(currentBoard);
    List<int> newMoveHistory = List.from(currentMoveHistory);

    // Remove last two moves (AI move first, then player move)
    int aiMoveIndex = newMoveHistory.removeLast();
    int playerMoveIndex = newMoveHistory.removeLast();

    // Clear the board positions
    newBoard[aiMoveIndex] = '';
    newBoard[playerMoveIndex] = '';

    return UndoMoveResult(
      updatedBoard: newBoard,
      updatedMoveHistory: newMoveHistory,
      updatedCurrentPlayer: playerSide, // Player's turn again
      updatedWinner: '', // Reset winner
      canUndo: true,
    );
  }

  /// Checks if undo is possible (requires at least 2 moves)
  static bool canUndoMove(List<int> moveHistory) {
    return moveHistory.length >= 2;
  }

  /// Undoes only the last move (for single player )
  static UndoMoveResult undoSingleMove({
    required List<String> currentBoard,
    required List<int> currentMoveHistory,
    required String currentPlayer,
    required String currentWinner,
  }) {
    // Check if we can undo (need at least 1 move)
    if (currentMoveHistory.isEmpty) {
      return UndoMoveResult(
        updatedBoard: List.from(currentBoard),
        updatedMoveHistory: List.from(currentMoveHistory),
        updatedCurrentPlayer: currentPlayer,
        updatedWinner: currentWinner,
        canUndo: false,
      );
    }

    // Create copies to avoid modifying original data
    List<String> newBoard = List.from(currentBoard);
    List<int> newMoveHistory = List.from(currentMoveHistory);

    // Remove last move
    int lastMoveIndex = newMoveHistory.removeLast();

    // Clear the board position
    newBoard[lastMoveIndex] = '';

    // Switch current player back
    String nextPlayer = currentPlayer == 'x' ? 'o' : 'x';

    return UndoMoveResult(
      updatedBoard: newBoard,
      updatedMoveHistory: newMoveHistory,
      updatedCurrentPlayer: nextPlayer,
      updatedWinner: '', // Reset winner
      canUndo: true,
    );
  }

  /// Gets the number of moves that can be undone
  static int getUndoableMovesCount(List<int> moveHistory) {
    return moveHistory.length;
  }

  /// Checks if the game state allows for undo (no winner yet)
  static bool isUndoAllowed(String winner) {
    return winner.isEmpty;
  }
}
