import 'package:shared_preferences/shared_preferences.dart';

class PlayerScore {
  final String playerName;
  final int wins;
  final int losses;
  final int draws;
  final int totalScore;

  PlayerScore({
    required this.playerName,
    required this.wins,
    required this.losses,
    required this.draws,
    required this.totalScore,
  });

  Map<String, dynamic> toJson() {
    return {
      'playerName': playerName,
      'wins': wins,
      'losses': losses,
      'draws': draws,
      'totalScore': totalScore,
    };
  }

  factory PlayerScore.fromJson(Map<String, dynamic> json) {
    return PlayerScore(
      playerName: json['playerName'],
      wins: json['wins'],
      losses: json['losses'],
      draws: json['draws'],
      totalScore: json['totalScore'],
    );
  }
}

class ScoreStore {
  static const String _playersKey = 'all_players_scores';

  // Get player-specific keys
  static String _getWinsKey(String playerName) => '${playerName}_wins';
  static String _getLossesKey(String playerName) => '${playerName}_losses';
  static String _getDrawsKey(String playerName) => '${playerName}_draws';
  static String _getTotalScoreKey(String playerName) =>
      '${playerName}_total_score';

  // Save win for specific player
  static Future<void> saveWin(String playerName) async {
    final prefs = await SharedPreferences.getInstance();
    final currentWins = prefs.getInt(_getWinsKey(playerName)) ?? 0;
    final currentScore = prefs.getInt(_getTotalScoreKey(playerName)) ?? 0;
    await prefs.setInt(_getWinsKey(playerName), currentWins + 1);
    await prefs.setInt(_getTotalScoreKey(playerName), currentScore + 1);
    await _updatePlayersList(playerName);
  }

  // Save loss for specific player
  static Future<void> saveLoss(String playerName) async {
    final prefs = await SharedPreferences.getInstance();
    final currentLosses = prefs.getInt(_getLossesKey(playerName)) ?? 0;
    await prefs.setInt(_getLossesKey(playerName), currentLosses + 1);
    await _updatePlayersList(playerName);
  }

  // Save draw for specific player
  static Future<void> saveDraw(String playerName) async {
    final prefs = await SharedPreferences.getInstance();
    final currentDraws = prefs.getInt(_getDrawsKey(playerName)) ?? 0;
    await prefs.setInt(_getDrawsKey(playerName), currentDraws + 1);
    await _updatePlayersList(playerName);
  }

  // Get wins for specific player
  static Future<int> getWins(String playerName) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_getWinsKey(playerName)) ?? 0;
  }

  // Get losses for specific player
  static Future<int> getLosses(String playerName) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_getLossesKey(playerName)) ?? 0;
  }

  // Get draws for specific player
  static Future<int> getDraws(String playerName) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_getDrawsKey(playerName)) ?? 0;
  }

  // Get total score for specific player
  static Future<int> getTotalScore(String playerName) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_getTotalScoreKey(playerName)) ?? 0;
  }

  // Get complete player score
  static Future<PlayerScore> getPlayerScore(String playerName) async {
    final wins = await getWins(playerName);
    final losses = await getLosses(playerName);
    final draws = await getDraws(playerName);
    final totalScore = await getTotalScore(playerName);

    return PlayerScore(
      playerName: playerName,
      wins: wins,
      losses: losses,
      draws: draws,
      totalScore: totalScore,
    );
  }

  // Get all players' scores
  static Future<List<PlayerScore>> getAllPlayersScores() async {
    final prefs = await SharedPreferences.getInstance();
    final playersJson = prefs.getStringList(_playersKey) ?? [];

    List<PlayerScore> playerScores = [];
    for (String playerName in playersJson) {
      final playerScore = await getPlayerScore(playerName);
      playerScores.add(playerScore);
    }

    // Sort by total score descending
    playerScores.sort((a, b) => b.totalScore.compareTo(a.totalScore));
    return playerScores;
  }

  // Update players list
  static Future<void> _updatePlayersList(String playerName) async {
    final prefs = await SharedPreferences.getInstance();
    final players = prefs.getStringList(_playersKey) ?? [];

    if (!players.contains(playerName)) {
      players.add(playerName);
      await prefs.setStringList(_playersKey, players);
    }
  }

  // Reset scores for specific player
  static Future<void> resetPlayerScores(String playerName) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_getWinsKey(playerName));
    await prefs.remove(_getLossesKey(playerName));
    await prefs.remove(_getDrawsKey(playerName));
    await prefs.remove(_getTotalScoreKey(playerName));

    // Remove from players list
    final players = prefs.getStringList(_playersKey) ?? [];
    players.remove(playerName);
    await prefs.setStringList(_playersKey, players);
  }

  // Reset all scores for all players
  static Future<void> resetAllScores() async {
    final prefs = await SharedPreferences.getInstance();
    final players = prefs.getStringList(_playersKey) ?? [];

    for (String playerName in players) {
      await prefs.remove(_getWinsKey(playerName));
      await prefs.remove(_getLossesKey(playerName));
      await prefs.remove(_getDrawsKey(playerName));
      await prefs.remove(_getTotalScoreKey(playerName));
    }

    await prefs.remove(_playersKey);
  }

  // Legacy methods for backward compatibility (using first player or empty if none)
  static Future<void> saveLegacyWin() async {
    final players = await _getPlayersList();
    if (players.isNotEmpty) {
      await saveWin(players.first);
    }
  }

  static Future<void> saveLegacyLoss() async {
    final players = await _getPlayersList();
    if (players.isNotEmpty) {
      await saveLoss(players.first);
    }
  }

  static Future<void> saveLegacyDraw() async {
    final players = await _getPlayersList();
    if (players.isNotEmpty) {
      await saveDraw(players.first);
    }
  }

  static Future<int> getLegacyWins() async {
    final players = await _getPlayersList();
    if (players.isNotEmpty) {
      return await getWins(players.first);
    }
    return 0;
  }

  static Future<int> getLegacyLosses() async {
    final players = await _getPlayersList();
    if (players.isNotEmpty) {
      return await getLosses(players.first);
    }
    return 0;
  }

  static Future<int> getLegacyDraws() async {
    final players = await _getPlayersList();
    if (players.isNotEmpty) {
      return await getDraws(players.first);
    }
    return 0;
  }

  static Future<int> getLegacyTotalScore() async {
    final players = await _getPlayersList();
    if (players.isNotEmpty) {
      return await getTotalScore(players.first);
    }
    return 0;
  }

  static Future<void> resetScores() async {
    await resetAllScores();
  }

  static Future<List<String>> _getPlayersList() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_playersKey) ?? [];
  }
}
