import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tic_tac_toe/view_model/game_status_checker.dart';

void main() {
  group('Tic Tac Toe Game Logic Tests', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    // Test 1: Winning Conditions
    group('Winning Conditions', () {
      test('Player X wins with top row', () {
        List<String> board = ['x', 'x', 'x', '', '', '', '', '', ''];
        bool result = GameStatusChecker.checkWinner(board, 'x');
        expect(result, true);
      });

      test('Player O wins with middle row', () {
        List<String> board = ['', '', '', 'o', 'o', 'o', '', '', ''];
        bool result = GameStatusChecker.checkWinner(board, 'o');
        expect(result, true);
      });

      test('Player X wins with bottom row', () {
        List<String> board = ['', '', '', '', '', '', 'x', 'x', 'x'];
        bool result = GameStatusChecker.checkWinner(board, 'x');
        expect(result, true);
      });

      test('Player O wins with left column', () {
        List<String> board = ['o', '', '', 'o', '', '', 'o', '', ''];
        bool result = GameStatusChecker.checkWinner(board, 'o');
        expect(result, true);
      });

      test('Player X wins with middle column', () {
        List<String> board = ['', 'x', '', '', 'x', '', '', 'x', ''];
        bool result = GameStatusChecker.checkWinner(board, 'x');
        expect(result, true);
      });

      test('Player O wins with right column', () {
        List<String> board = ['', '', 'o', '', '', 'o', '', '', 'o'];
        bool result = GameStatusChecker.checkWinner(board, 'o');
        expect(result, true);
      });

      test('Player X wins with diagonal (top-left to bottom-right)', () {
        List<String> board = ['x', '', '', '', 'x', '', '', '', 'x'];
        bool result = GameStatusChecker.checkWinner(board, 'x');
        expect(result, true);
      });

      test('Player O wins with diagonal (top-right to bottom-left)', () {
        List<String> board = ['', '', 'o', '', 'o', '', 'o', '', ''];
        bool result = GameStatusChecker.checkWinner(board, 'o');
        expect(result, true);
      });

      test('No winner when pattern is incomplete', () {
        List<String> board = ['x', 'x', '', 'o', 'o', '', '', '', ''];
        expect(GameStatusChecker.checkWinner(board, 'x'), false);
        expect(GameStatusChecker.checkWinner(board, 'o'), false);
      });
    });

    // Test 2: Valid Moves
    group('Valid Moves', () {
      test('Move is valid when square is empty', () {
        List<String> board = ['x', '', '', '', 'o', '', '', '', ''];
        // Check if position 1 (empty) is valid
        bool isValid = board[1] == '';
        expect(isValid, true);
      });

      test('Move is invalid when square is occupied', () {
        List<String> board = ['x', '', '', '', 'o', '', '', '', ''];
        // Check if position 0 (has 'x') is invalid
        bool isValid = board[0] == '';
        expect(isValid, false);

        // Check if position 4 (has 'o') is invalid
        isValid = board[4] == '';
        expect(isValid, false);
      });

      test('All moves are valid on empty board', () {
        List<String> board = ['', '', '', '', '', '', '', '', ''];

        // Check all 9 positions are empty
        for (int i = 0; i < 9; i++) {
          expect(board[i], '');
        }
      });

      test('No moves are valid when board is full', () {
        List<String> board = ['x', 'o', 'x', 'o', 'x', 'o', 'o', 'x', 'o'];

        // Check all positions are occupied
        for (int i = 0; i < 9; i++) {
          expect(board[i] != '', true);
        }
      });

      test('Count available moves correctly', () {
        List<String> board = ['x', '', 'o', '', 'x', '', 'o', '', ''];

        int availableMoves = 0;
        for (int i = 0; i < 9; i++) {
          if (board[i] == '') {
            availableMoves++;
          }
        }
        expect(availableMoves, 5);
      });
    });

    // Test 3: Game State Tracking
    group('Game State Tracking', () {
      test('Game is in progress when no winner and moves available', () {
        List<String> board = ['x', 'o', '', '', 'x', '', '', '', 'o'];

        bool hasWinner =
            GameStatusChecker.checkWinner(board, 'x') ||
            GameStatusChecker.checkWinner(board, 'o');
        bool hasEmptySpaces = board.contains('');

        expect(hasWinner, false);
        expect(hasEmptySpaces, true);
      });

      test('Game is over when X wins', () {
        List<String> board = ['x', 'x', 'x', 'o', 'o', '', '', '', ''];

        bool xWins = GameStatusChecker.checkWinner(board, 'x');
        expect(xWins, true);
      });

      test('Game is over when O wins', () {
        List<String> board = ['o', 'x', 'x', 'o', 'x', '', 'o', '', ''];

        bool oWins = GameStatusChecker.checkWinner(board, 'o');
        expect(oWins, true);
      });

      test('Game is draw when board is full and no winner', () {
        List<String> board = ['x', 'o', 'x', 'o', 'x', 'o', 'o', 'x', 'o'];

        bool hasWinner =
            GameStatusChecker.checkWinner(board, 'x') ||
            GameStatusChecker.checkWinner(board, 'o');
        bool isFull = !board.contains('');

        expect(hasWinner, false);
        expect(isFull, true);
      });

      test('Count moves correctly', () {
        List<String> board1 = ['x', '', '', '', '', '', '', '', ''];
        List<String> board2 = ['x', 'o', '', '', '', '', '', '', ''];
        List<String> board3 = ['x', 'o', 'x', 'o', 'x', '', '', '', ''];

        // Count non-empty positions
        int moves1 = 0, moves2 = 0, moves3 = 0;

        for (String cell in board1) {
          if (cell != '') moves1++;
        }
        for (String cell in board2) {
          if (cell != '') moves2++;
        }
        for (String cell in board3) {
          if (cell != '') moves3++;
        }

        expect(moves1, 1);
        expect(moves2, 2);
        expect(moves3, 5);
      });

      test('Track empty board state', () {
        List<String> board = ['', '', '', '', '', '', '', '', ''];

        bool hasWinner =
            GameStatusChecker.checkWinner(board, 'x') ||
            GameStatusChecker.checkWinner(board, 'o');
        int moveCount = 0;
        for (String cell in board) {
          if (cell != '') moveCount++;
        }

        expect(hasWinner, false);
        expect(moveCount, 0);
      });
    });

    // Test 4: Score Tracking (Simple version)
    group('Score Tracking', () {
      test('Player wins increases player score', () async {
        List<String> board = ['x', 'x', 'x', '', '', '', '', '', ''];

        final result = await GameStatusChecker.checkGameStatus(
          board: board,
          playerSide: 'x',
          playerName: 'TestPlayer',
          currentPlayerScore: 0,
          currentAiScore: 0,
        );

        expect(result['winner'], 'TestPlayer wins!');
        expect(result['playerScore'], 1);
        expect(result['aiScore'], 0);
      });

      test('AI wins increases AI score', () async {
        List<String> board = ['o', 'o', 'o', '', '', '', '', '', ''];

        final result = await GameStatusChecker.checkGameStatus(
          board: board,
          playerSide: 'x', // Player is X, so O winning means AI wins
          playerName: 'TestPlayer',
          currentPlayerScore: 0,
          currentAiScore: 0,
        );

        expect(result['winner'], 'AI wins!');
        expect(result['playerScore'], 0);
        expect(result['aiScore'], 1);
      });

      test('Draw does not change scores', () async {
        List<String> board = ['x', 'o', 'x', 'o', 'x', 'o', 'o', 'x', 'o'];

        final result = await GameStatusChecker.checkGameStatus(
          board: board,
          playerSide: 'x',
          playerName: 'TestPlayer',
          currentPlayerScore: 0,
          currentAiScore: 0,
        );

        expect(result['winner'], 'Draw!');
        expect(result['playerScore'], 0);
        expect(result['aiScore'], 0);
      });
    });
  });
}
