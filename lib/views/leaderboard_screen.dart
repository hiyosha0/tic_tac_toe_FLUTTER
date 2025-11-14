import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tic_tac_toe/models/score_store_model.dart';
import 'package:hugeicons/hugeicons.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  List<PlayerScore> allPlayersScores = [];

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
    loadAllPlayersScores();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff622CEC),
        title: Text(
          'Leaderboard',
          style: GoogleFonts.bungee(fontSize: 24, color: Colors.white),
        ),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      backgroundColor: Color(0xff622CEC),
      body: Column(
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
                  onPressed: loadAllPlayersScores,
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
                            'Reset All Scores',
                            style: GoogleFonts.bungee(color: Colors.deepPurple),
                          ),
                          content: Text(
                            'Are you sure you want to reset scores for ALL players? This cannot be undone.',
                            style: GoogleFonts.bungee(
                              color: Colors.grey.shade500,
                            ),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.of(context).pop(false),
                              child: Text(
                                'Cancel',
                                style: GoogleFonts.bungee(
                                  color: Color(0xff622CEC),
                                ),
                              ),
                            ),
                            TextButton(
                              onPressed: () => Navigator.of(context).pop(true),
                              child: Text(
                                'Reset All',
                                style: GoogleFonts.bungee(
                                  color: Color(0xff622CEC),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    );

                    if (confirm == true) {
                      await ScoreStore.resetAllScores();
                      loadAllPlayersScores();
                    }
                  },
                  label: Text(
                    'Reset All',
                    style: GoogleFonts.bungee(
                      fontSize: 18,
                      color: Color(0xff622CEC),
                    ),
                  ),
                  icon: HugeIcon(
                    icon: HugeIcons.strokeRoundedLeftToRightListTriangle,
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
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.emoji_events_outlined,
                          size: 80,
                          color: Color(0xffFFD361),
                        ),
                        SizedBox(height: 20),
                        Text(
                          'No player records found',
                          style: GoogleFonts.bungee(
                            fontSize: 18,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 10),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    itemCount: allPlayersScores.length,
                    itemBuilder: (context, index) {
                      final player = allPlayersScores[index];

                      return Card(
                        margin: EdgeInsets.symmetric(vertical: 8),
                        elevation: 5,
                        color: Colors.white,
                        child: ListTile(
                          title: Text(
                            player.playerName,
                            style: GoogleFonts.bungee(
                              fontWeight: FontWeight.bold,
                              color: Color(0xff622CEC),
                              fontSize: 18,
                            ),
                          ),
                          subtitle: Text(
                            'Wins: ${player.wins} | Losses: ${player.losses} | Draws: ${player.draws}',
                            style: GoogleFonts.bungee(
                              color: Colors.grey[600],
                              fontSize: 14,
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
                                color: Color(0xffFFD361),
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
      ),
    );
  }
}
