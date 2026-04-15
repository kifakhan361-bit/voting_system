import 'canditate.dart';
import 'voter.dart';
import 'logger.dart';

class VotingSystem with Logger {
  List<Candidate> candidates = [];
  Map<String, Voter> voters = {};

  void addCandidate(String name) {
    candidates.add(Candidate(name));
  }

  void registerVoter(String id) {
    voters[id] = Voter(id);
  }

  void showCandidates() {
    print("\n--- Candidates ---");
    for (int i = 0; i < candidates.length; i++) {
      print("${i + 1}. ${candidates[i].name}");
    }
  }

  void vote(String voterId, int choice) {
    // Validate candidate choice range
    if (choice < 1 || choice > candidates.length) {
      print("Error: Invalid candidate number. Please choose between 1 and ${candidates.length}");
      return;
    }

    if (!voters.containsKey(voterId)) {
      throw Exception("Voter not registered");
    }

    if (voters[voterId]!.hasVoted) {
      throw Exception("You have already voted");
    }

    candidates[choice - 1].addVote();
    voters[voterId]!.hasVoted = true;

    log("Vote recorded for ${candidates[choice - 1].name}");
    print("Vote recorded successfully for ${candidates[choice - 1].name}");
  }

  void showResults() {
    if (candidates.isEmpty) {
      print("Error: No candidates available. Please add candidates first.");
      return;
    }

    print("\n===== Results =====");

    Candidate winner = candidates.first;

    for (var c in candidates) {
      c.displayInfo();

      if (c.votes > winner.votes) {
        winner = c;
      }
    }

    print("\nWinner: ${winner.name}");
  }
}

