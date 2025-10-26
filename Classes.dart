import 'dart:math';
import 'dart:io';

enum Choice {rock, paper, scissors, lizard, spock}

dynamic beats(Choice a, Choice b) {
  if (a == b) return "tie";
    switch (a) {
      case Choice.rock:
       return b == Choice.scissors || b == Choice.lizard;
      case Choice.paper:
       return b == Choice.rock || b == Choice.spock;
      case Choice.scissors:
       return b == Choice.paper || b == Choice.lizard;
      case Choice.lizard:
       return b == Choice.spock || b == Choice.paper;
      case Choice.spock:
       return b == Choice.scissors || b == Choice.rock;
    }
}

class Player {
  String name;
  int score = 0;
  bool isHuman;

  Player(this.name, {this.isHuman = false});
  
  get Choices => null;

  dynamic input() {
    if(isHuman) {
      print("Choose one of the numbers: Rock Paper Scissors Lizard Spock");
      String? input = stdin.readLineSync()?.toLowerCase();
      switch (input) {
        case 'rock': return Choice.rock;
        case 'paper': return Choice.paper;
        case 'scissors': return Choice.scissors;
        case 'lizard': return Choice.lizard;
        case 'spock': return Choice.spock;
          // ignore: dead_code
          default:
           print ("Invalid input. Please choose from Rock, Paper, Scissors, Lizard, or Spock");
           input = stdin.readLineSync()?.toLowerCase();
      }
    }
  }
}

void main() {
  print(beats(Choice.rock, Choice.paper));
}