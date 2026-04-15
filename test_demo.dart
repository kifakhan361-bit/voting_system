import 'lib/voting_system.dart';

void main() {
  var system = VotingSystem();
  
  // Setup
  system.addCandidate('Alice');
  system.addCandidate('Bob');
  system.registerVoter('V101');
  
  // Test 1: Registered voter voting
  print('Test 1: Registered voter (V101) voting...');
  system.vote('V101', 1);
  print('Vote recorded for Alice!');
  
  // Test 2: Unregistered voter
  print('\nTest 2: Unregistered voter (V999) trying to vote...');
  try {
    system.vote('V999', 1);
  } catch (e) {
    print('Error: $e');
  }
  
  print('\nAll tests completed!');
}

