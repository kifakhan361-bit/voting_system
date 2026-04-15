import 'dart:io';
import 'package:voting_system/voting_system.dart';

void main(List<String> arguments) {
  VotingSystem system = VotingSystem();

  // Admin adds candidates
  system.addCandidate("Alice");
  system.addCandidate("Bob");
  system.addCandidate("Charlie");

  // Register voters
  system.registerVoter("V101");
  system.registerVoter("V102");
  system.registerVoter("V103");

  print("Voting System Started!");

  while (true) {
    print("\n===== Voting Menu =====");
    print("1. Show Candidates");
    print("2. Vote");
    print("3. Show Results");
    print("4. Exit");

    stdout.write("Enter choice: ");
    String? input = stdin.readLineSync();
    
    if (input == null || input.isEmpty) {
      print("Invalid input. Please try again.");
      continue;
    }
    
    int? choice = int.tryParse(input);
    
    if (choice == null) {
      print("Invalid input. Please enter a number.");
      continue;
    }

    switch (choice) {
      case 1:
        system.showCandidates();
        break;

      case 2:
        stdout.write("Enter Voter ID: ");
        String? id = stdin.readLineSync();
        
        if (id == null || id.isEmpty) {
          print("Invalid Voter ID.");
          break;
        }

        system.showCandidates();

        stdout.write("Enter candidate number: ");
        String? cInput = stdin.readLineSync();
        
        if (cInput == null || cInput.isEmpty) {
          print("Invalid candidate number.");
          break;
        }
        
        int? c = int.tryParse(cInput);
        
        if (c == null) {
          print("Invalid candidate number.");
          break;
        }

        try {
          system.vote(id, c);
        } catch (e) {
          print("Error: $e");
        }
        break;

      case 3:
        system.showResults();
        break;

      case 4:
        print("Exiting...");
        return;

      default:
        print("Invalid option");
    }
  }
}

