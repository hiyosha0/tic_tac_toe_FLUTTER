import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:tic_tac_toe/drawer_navigation.dart';
import 'package:tic_tac_toe/views/player_score_screen.dart';
import 'package:tic_tac_toe/view_model/game_status_checker.dart';
import 'package:tic_tac_toe/view_model/undo_move.dart';

class GameScreen extends StatefulWidget {
  final String playerSide;
  final bool isAi;
  final String playerName;
  final String difficulty;
  const GameScreen({
    super.key,
    required this.playerSide,
    required this.isAi,
    required this.playerName,
    required this.difficulty,
  });

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  List<String> board = List.filled(9, '');
  String currentPlayer = 'x';
  String winner = '';
  int playerScore = 0;
  int aiScore = 0;
  late String playerOneName;
  String playerTwoName = 'AI';
  List<int> moveHistory = []; // Track moves for undo functionality
  int aiMoveCount =
      0; // Track AI moves for medium difficulty alternating strategy

  void checkGameStatus() async {
    final result = await GameStatusChecker.checkGameStatus(
      board: board,
      playerSide: widget.playerSide,
      playerName: widget.playerName,
      currentPlayerScore: playerScore,
      currentAiScore: aiScore,
    );

    setState(() {
      winner = result['winner'];
      playerScore = result['playerScore'];
      aiScore = result['aiScore'];
    });
  }

  void makeMove(int index) {
    if (board[index] == '' && winner == '') {
      setState(() {
        board[index] = currentPlayer;
        moveHistory.add(index); // Record player move
        checkGameStatus();
        if (winner == '') {
          currentPlayer = currentPlayer == 'x' ? 'o' : 'x';
        }
      });

      // AI makes move after a short delay
      if (widget.isAi && currentPlayer != widget.playerSide && winner == '') {
        Future.delayed(Duration(milliseconds: 500), () {
          if (mounted) {
            aiMove();
          }
        });
      }
    }
  }

  // Easy AI: Random moves
  void easyAiMove() {
    List<int> availableMoves = [];
    for (int i = 0; i < 9; i++) {
      if (board[i] == '') {
        availableMoves.add(i);
      }
    }
    if (availableMoves.isNotEmpty) {
      int randomIndex = (availableMoves..shuffle()).first;
      setState(() {
        board[randomIndex] = currentPlayer;
        moveHistory.add(randomIndex); // Record AI move
        checkGameStatus();
        if (winner == '') {
          currentPlayer = currentPlayer == 'x' ? 'o' : 'x';
        }
      });
    }
  }

  // Medium AI: Alternates between random moves and hard AI strategy
  void mediumAiMove() {
    aiMoveCount++; // Increment AI move counter

    // Alternate between random and strategic moves
    // Odd moves (1st, 3rd, 5th, etc.) = random
    // Even moves (2nd, 4th, 6th, etc.) = hard AI strategy
    if (aiMoveCount % 2 == 1) {
      // Make a random move
      makeRandomMove();
    } else {
      // Use hard AI strategy
      hardAiMoveLogic();
    }
  }

  // Helper function for random moves
  void makeRandomMove() {
    List<int> availableMoves = [];
    for (int i = 0; i < 9; i++) {
      if (board[i] == '') {
        availableMoves.add(i);
      }
    }
    if (availableMoves.isNotEmpty) {
      int randomIndex = (availableMoves..shuffle()).first;
      makeAiMove(randomIndex);
    }
  }

  // Hard AI logic without the wrapper (used by both hard and medium AI)
  void hardAiMoveLogic() {
    String aiPlayer = currentPlayer;
    String opponent = widget.playerSide;

    // 1. If AI can win, play the winning move
    int winMove = findWinningMove(aiPlayer);
    if (winMove != -1) {
      makeAiMove(winMove);
      return;
    }

    // 2. If opponent can win, block them
    int blockMove = findWinningMove(opponent);
    if (blockMove != -1) {
      makeAiMove(blockMove);
      return;
    }

    // 3. Look for a move that creates two lines of two in a row
    int forkMove = findForkMove(aiPlayer);
    if (forkMove != -1) {
      makeAiMove(forkMove);
      return;
    }

    // 4. Block opponent
    int blockForkMove = findForkMove(opponent);
    if (blockForkMove != -1) {
      makeAiMove(blockForkMove);
      return;
    }

    // 5. If center is free, play there
    if (board[4] == '') {
      makeAiMove(4);
      return;
    }

    // 6. If opponent has played in a corner, play the opposite corner
    int oppositeCornerMove = findOppositeCornerMove(opponent);
    if (oppositeCornerMove != -1) {
      makeAiMove(oppositeCornerMove);
      return;
    }

    // 7. If there's a free corner, play there
    List<int> corners = [0, 2, 6, 8];
    for (int corner in corners) {
      if (board[corner] == '') {
        makeAiMove(corner);
        return;
      }
    }

    // 8. Otherwise, play on any empty square
    for (int i = 0; i < 9; i++) {
      if (board[i] == '') {
        makeAiMove(i);
        return;
      }
    }
  }

  // Hard AI: Always uses advanced strategic logic
  void hardAiMove() {
    hardAiMoveLogic();
  }

  // Helper method to make AI move and update game state
  void makeAiMove(int position) {
    setState(() {
      board[position] = currentPlayer;
      moveHistory.add(position);
      checkGameStatus();
      if (winner == '') {
        currentPlayer = currentPlayer == 'x' ? 'o' : 'x';
      }
    });
  }

  // Find a winning move for the given player
  int findWinningMove(String player) {
    for (int i = 0; i < 9; i++) {
      if (board[i] == '') {
        board[i] = player;
        if (GameStatusChecker.checkWinner(board, player)) {
          board[i] = ''; // Reset the position
          return i;
        }
        board[i] = ''; // Reset the position
      }
    }
    return -1; // No winning move found
  }

  // Find a move that creates a fork (two ways to win)
  int findForkMove(String player) {
    for (int i = 0; i < 9; i++) {
      if (board[i] == '') {
        board[i] = player;
        int winningMoves = countWinningMoves(player);
        board[i] = ''; // Reset the position

        if (winningMoves >= 2) {
          return i;
        }
      }
    }
    return -1; // No fork move found
  }

  // Count how many winning moves a player has
  int countWinningMoves(String player) {
    int count = 0;
    for (int i = 0; i < 9; i++) {
      if (board[i] == '') {
        board[i] = player;
        if (GameStatusChecker.checkWinner(board, player)) {
          count++;
        }
        board[i] = ''; // Reset the position
      }
    }
    return count;
  }

  // Find opposite corner move if opponent is in a corner
  int findOppositeCornerMove(String opponent) {
    Map<int, int> oppositeCorners = {
      0: 8, // Top-left -> Bottom-right
      2: 6, // Top-right -> Bottom-left
      6: 2, // Bottom-left -> Top-right
      8: 0, // Bottom-right -> Top-left
    };

    for (int corner in oppositeCorners.keys) {
      if (board[corner] == opponent) {
        int opposite = oppositeCorners[corner]!;
        if (board[opposite] == '') {
          return opposite;
        }
      }
    }
    return -1; // No opposite corner move available
  }

  void aiMove() {
    if (winner == '') {
      // Only move if game isn't over
      switch (widget.difficulty.toLowerCase()) {
        case 'easy':
          easyAiMove();
          break;
        case 'medium':
          mediumAiMove();
          break;
        case 'hard':
          hardAiMove();
          break;
        default:
          easyAiMove();
      }
    }
  }

  void undoMove() {
    final result = UndoMove.undoLastMoves(
      currentBoard: board,
      currentMoveHistory: moveHistory,
      playerSide: widget.playerSide,
      currentWinner: winner,
    );

    if (result.canUndo) {
      setState(() {
        board = result.updatedBoard;
        moveHistory = result.updatedMoveHistory;
        currentPlayer = result.updatedCurrentPlayer;
        winner = result.updatedWinner;
      });
    }
  }

  void resetBoard() {
    setState(() {
      board = List.filled(9, '');
      winner = '';
      moveHistory.clear(); // Clear move history
      aiMoveCount = 0; // Reset AI move counter for medium difficulty
      currentPlayer = widget.playerSide; // Player always goes first
    });
  }

  @override
  void initState() {
    super.initState();
    playerOneName = widget.playerName;
    aiMoveCount = 0; // Initialize AI move counter

    // PLAYER ALWAYS GOES FIRST regardless of side choice
    // Set currentPlayer to player's chosen side so they go first
    currentPlayer = widget.playerSide;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff622CEC),
        toolbarHeight: 50.0,
        iconTheme: IconThemeData(color: Color(0xffFFD361)),
        leading: Builder(
          builder: (context) => IconButton(
            icon: HugeIcon(
              icon: HugeIcons.strokeRoundedMenuCircle,
              color: Color(0xffFFD361),
              size: 28.0,
              strokeWidth: 3,
            ),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),
      drawer: DrawerNavigation(),
      backgroundColor: Color(0xff622CEC),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 70),
            child: Column(
              children: [
                Text(
                  'player - $playerOneName',
                  style: GoogleFonts.bungee(fontSize: 24, color: Colors.white),
                ),
                SizedBox(height: 5),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(5.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    HugeIcon(
                      icon: HugeIcons.strokeRoundedSpartanHelmet,
                      size: 45,
                      color: Color(0xffFFD361),
                      strokeWidth: 2,
                    ),
                    SizedBox(height: 5),
                    Text(
                      '$playerOneName-${widget.playerSide}',
                      style: GoogleFonts.bungee(
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      '$playerScore',
                      style: GoogleFonts.bungee(
                        fontSize: 25,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(20.0),

                  child: Column(
                    children: [
                      Text(
                        'Difficulty',
                        style: GoogleFonts.bungee(
                          fontSize: 16,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        widget.difficulty,
                        style: GoogleFonts.bungee(
                          fontSize: 18,
                          color: Color(0xffFFD361),
                        ),
                      ),
                    ],
                  ),
                ),

                Column(
                  children: [
                    HugeIcon(
                      icon: HugeIcons.strokeRoundedSpartanHelmet,
                      size: 45,
                      color: Color(0xffFFD361),
                      strokeWidth: 2,
                    ),
                    SizedBox(height: 10),
                    Text(
                      '$playerTwoName-${widget.playerSide == 'x' ? 'o' : 'x'}',
                      style: GoogleFonts.bungee(
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      '$aiScore',
                      style: GoogleFonts.bungee(
                        fontSize: 25,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          SizedBox(height: 10),
          Card(
            color: Colors.deepPurple.shade200,
            elevation: 10,
            margin: EdgeInsets.all(20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            child: GridView.builder(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
              ),
              itemCount: 9,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () => makeMove(index),
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: index < 6
                            ? BorderSide(width: 12, color: Color(0xff622CEC))
                            : BorderSide.none,
                        right: index < 9 && index % 3 != 2
                            ? BorderSide(width: 12, color: Color(0xff622CEC))
                            : BorderSide.none,
                      ),
                    ),
                    child: Center(
                      child: board[index] == 'x'
                          ? Image.asset('assets/images/cross.png', width: 80)
                          : board[index] == 'o'
                          ? Image.asset('assets/images/noughts.png', width: 80)
                          : null,
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 10),
          Text(
            winner,
            style: GoogleFonts.bungee(
              fontSize: 24,
              color: Colors.lightGreenAccent,
            ),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(150, 50),
                  backgroundColor: Colors.orange,
                  elevation: 5,
                ),

                onPressed:
                    UndoMove.canUndoMove(moveHistory) &&
                        UndoMove.isUndoAllowed(winner)
                    ? undoMove
                    : null,
                label: Text(
                  'Undo',
                  style: GoogleFonts.bungee(
                    fontSize: 20,
                    color: Color(0xFF622CEC),
                  ),
                ),
                icon: HugeIcon(
                  icon: HugeIcons.strokeRoundedUndo03,
                  size: 24.0,
                  color: Color(0xFF622CEC),
                  strokeWidth: 3,
                ),
              ),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(150, 50),
                  backgroundColor: Colors.yellow,
                  elevation: 5,
                ),
                onPressed: resetBoard,
                label: Text(
                  'Restart ',
                  style: GoogleFonts.bungee(
                    fontSize: 20,
                    color: Color(0xFF622CEC),
                  ),
                ),
                icon: HugeIcon(
                  icon: HugeIcons.strokeRoundedUndo,
                  size: 24.0,
                  color: Color(0xff622CEC),
                  strokeWidth: 3,
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(150, 50),
                    backgroundColor: Colors.lightGreenAccent,
                    elevation: 5,
                  ),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => ScoreBoard(
                          playerScore: playerScore,
                          playerOneName: playerOneName,
                          playerTwoName: playerTwoName,
                          winner: winner,
                        ),
                      ),
                    );
                  },
                  label: Text(
                    'Scores',
                    style: GoogleFonts.bungee(
                      fontSize: 20,
                      color: Color(0xFF622CEC),
                    ),
                  ),
                  icon: HugeIcon(
                    icon: HugeIcons.strokeRoundedRacingFlag,
                    size: 24.0,
                    color: Color(0xFF622CEC),
                    strokeWidth: 3,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
