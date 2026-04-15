import 'package:voting_system/voting_system.dart';
import 'package:test/test.dart';

void main() {
  test('VotingSystem basic test', () {
    VotingSystem system = VotingSystem();
    
    system.addCandidate("Alice");
    system.addCandidate("Bob");
    
    system.registerVoter("V101");
    
    expect(system.candidates.length, 2);
    expect(system.voters.containsKey("V101"), true);
  });

  test('VotingSystem vote test - registered voter', () {
    VotingSystem system = VotingSystem();
    
    system.addCandidate("Alice");
    system.addCandidate("Bob");
    
    system.registerVoter("V101");
    
    // Vote for candidate 1 (Alice)
    system.vote("V101", 1);
    
    // Verify the vote was recorded
    expect(system.candidates[0].votes, 1);
    expect(system.voters["V101"]!.hasVoted, true);
  });

  test('VotingSystem vote test - unregistered voter throws error', () {
    VotingSystem system = VotingSystem();
    
    system.addCandidate("Alice");
    system.addCandidate("Bob");
    
    system.registerVoter("V101");
    
    // Try to vote with unregistered voter - should throw error
    expect(() => system.vote("V999", 1), throwsA(isA<Exception>()));
  });
}
