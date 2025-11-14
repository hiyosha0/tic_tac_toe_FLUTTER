import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tic_tac_toe/models/score_store_model.dart';
import 'package:hugeicons/hugeicons.dart';

class ScoreBoard extends StatefulWidget {
  final int playerScore;
  final String playerOneName;
  final String playerTwoName;
  final String? winner;
  const ScoreBoard({
    super.key,
    this.playerScore = 0,
    this.playerOneName = '',
    this.winner,
    this.playerTwoName = '',
  });

  @override
  State<ScoreBoard> createState() => _ScoreBoardState();
}

class _ScoreBoardState extends State<ScoreBoard> {
  int noOfWins = 0;
  int noOfLosses = 0;
  int noOfDraws = 0;
  int totalScore = 0;
  bool showAllPlayers = false;
  List<PlayerScore> allPlayersScores = [];

  // Load scores from persistent storage for current player
  Future<void> loadCurrentPlayerScores() async {
    if (widget.playerOneName.isNotEmpty) {
      final wins = await ScoreStore.getWins(widget.playerOneName);
      final losses = await ScoreStore.getLosses(widget.playerOneName);
      final draws = await ScoreStore.getDraws(widget.playerOneName);
      final score = await ScoreStore.getTotalScore(widget.playerOneName);

      setState(() {
        noOfWins = wins;
        noOfLosses = losses;
        noOfDraws = draws;
        totalScore = score;
      });
    }
  }

  // Load all players' scores
  Future<void> loadAllPlayersScores() async {
    final scores = await ScoreStore.getAllPlayersScores();
    setState(() {
      allPlayersScores = scores;
    });
  }

  @override
  void initState() {
    super.initState();
    loadCurrentPlayerScores();
    loadAllPlayersScores();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff622CEC),
        title: Text(
          showAllPlayers ? 'All Score' : 'Current Score ',
          style: GoogleFonts.bungee(color: Colors.white),
        ),
        iconTheme: IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: HugeIcon(
              icon: showAllPlayers
                  ? HugeIcons.strokeRoundedUser
                  : HugeIcons.strokeRoundedAnalytics01,
              color: Color(0xffFFD361),
              strokeWidth: 2,
              size: 30,
            ),
            onPressed: () {
              setState(() {
                showAllPlayers = !showAllPlayers;
              });
            },
          ),
        ],
      ),
      backgroundColor: Color(0xff622CEC),
      body: showAllPlayers ? _buildAllPlayersView() : _buildCurrentPlayerView(),
    );
  }

  Widget _buildCurrentPlayerView() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Player -  ${widget.playerOneName}',
              style: GoogleFonts.bungee(fontSize: 22, color: Colors.white),
            ),
            SizedBox(height: 12),
            Text(
              'Score - $totalScore',
              style: GoogleFonts.bungee(fontSize: 25, color: Color(0xffFFD361)),
            ),
          ],
        ),
        SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Wins - $noOfWins',
              style: GoogleFonts.bungee(fontSize: 20, color: Colors.white),
            ),
            SizedBox(width: 10),
            Text(
              'Losses - $noOfLosses',
              style: GoogleFonts.bungee(fontSize: 20, color: Colors.white),
            ),
            SizedBox(width: 10),
            Text(
              'Draws - $noOfDraws',
              style: GoogleFonts.bungee(fontSize: 20, color: Colors.white),
            ),
          ],
        ),
        SizedBox(height: 50),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                minimumSize: Size(120, 50),
                backgroundColor: Colors.lightGreenAccent,
                elevation: 5,
              ),
              onPressed: () {
                loadCurrentPlayerScores();
                loadAllPlayersScores();
              },
              label: Text(
                'Refresh',
                style: GoogleFonts.bungee(
                  fontSize: 20,
                  color: Color(0xff622CEC),
                ),
              ),
              icon: HugeIcon(
                icon: HugeIcons.strokeRoundedUndo,
                size: 24.0,
                color: Color(0xff622CEC),
                strokeWidth: 3,
              ),
            ),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                minimumSize: Size(120, 50),
                backgroundColor: Color(0xffFF6161),
                elevation: 5,
              ),
              onPressed: () async {
                // Show confirmation dialog
                bool? confirm = await showDialog<bool>(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: Text(
                        'Reset Player Scores',
                        style: GoogleFonts.bungee(),
                      ),
                      content: Text(
                        'Are you sure you want to reset scores for ${widget.playerOneName}?',
                        style: GoogleFonts.bungee(),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(false),
                          child: Text('Cancel', style: GoogleFonts.bungee()),
                        ),
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(true),
                          child: Text('Reset', style: GoogleFonts.bungee()),
                        ),
                      ],
                    );
                  },
                );

                if (confirm == true) {
                  await ScoreStore.resetPlayerScores(widget.playerOneName);
                  loadCurrentPlayerScores();
                  loadAllPlayersScores();
                }
              },
              label: Text(
                'Reset',
                style: GoogleFonts.bungee(
                  fontSize: 20,
                  color: Color(0xff622CEC),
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
      ],
    );
  }

  Widget _buildAllPlayersView() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(120, 50),
                  backgroundColor: Colors.lightGreenAccent,
                  elevation: 5,
                ),
                onPressed: () {
                  loadCurrentPlayerScores();
                  loadAllPlayersScores();
                },
                label: Text(
                  'Refresh',
                  style: GoogleFonts.bungee(
                    fontSize: 16,
                    color: Color(0xff622CEC),
                  ),
                ),
                icon: HugeIcon(
                  icon: HugeIcons.strokeRoundedUndo,
                  size: 24.0,
                  color: Color(0xff622CEC),
                  strokeWidth: 3,
                ),
              ),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(120, 50),
                  backgroundColor: Color(0xffFF6161),
                  elevation: 5,
                ),
                onPressed: () async {
                  // Show confirmation dialog
                  bool? confirm = await showDialog<bool>(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        title: Text(
                          'Reset All Scores',
                          style: GoogleFonts.bungee(
                            fontSize: 20,
                            color: Color(0xffFF6161),
                          ),
                        ),
                        content: Text(
                          'Are you sure you want to reset scores for ALL players? This cannot be undone.',
                          style: GoogleFonts.bungee(
                            color: Colors.grey.shade600,
                          ),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(false),
                            child: Text('Cancel', style: GoogleFonts.bungee()),
                          ),
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(true),
                            child: Text(
                              'Reset All',
                              style: GoogleFonts.bungee(),
                            ),
                          ),
                        ],
                      );
                    },
                  );

                  if (confirm == true) {
                    await ScoreStore.resetAllScores();
                    loadCurrentPlayerScores();
                    loadAllPlayersScores();
                  }
                },
                label: Text(
                  'Reset All',
                  style: GoogleFonts.bungee(
                    fontSize: 16,
                    color: Color(0xff622CEC),
                  ),
                ),
                icon: HugeIcon(
                  icon: HugeIcons.strokeRoundedRightToLeftListNumber,
                  size: 24.0,
                  color: Color(0xff622CEC),
                  strokeWidth: 3,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: allPlayersScores.isEmpty
              ? Center(
                  child: Text(
                    'No player records found',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                )
              : ListView.builder(
                  itemCount: allPlayersScores.length,
                  itemBuilder: (context, index) {
                    final player = allPlayersScores[index];
                    final isCurrentPlayer =
                        player.playerName == widget.playerOneName;

                    return Card(
                      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      color: isCurrentPlayer
                          ? Colors.yellow.shade100
                          : Colors.white,
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Color(0xff622CEC),
                          child: Text(
                            '${index + 1}',
                            style: GoogleFonts.bungee(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        title: Text(
                          player.playerName,
                          style: GoogleFonts.bungee(
                            fontSize: 22,
                            fontWeight: isCurrentPlayer
                                ? FontWeight.bold
                                : FontWeight.normal,
                            color: isCurrentPlayer
                                ? Color(0xff622CEC)
                                : Colors.black,
                          ),
                        ),
                        subtitle: Text(
                          'W: ${player.wins} | L: ${player.losses} | D: ${player.draws}',
                          style: GoogleFonts.bungee(
                            color: isCurrentPlayer
                                ? Color(0xff622CEC)
                                : Colors.grey[600],
                          ),
                        ),
                        trailing: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Color(0xff622CEC),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '${player.totalScore}',
                            style: GoogleFonts.bungee(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
