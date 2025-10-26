import 'dart:io';
import 'dart:math';

List<String> choices = ["rock", "paper", "scissors", "lizard", "spock"];

void clearScreen() {
  // ANSI escape code to clear screen and move cursor to top-left
  print('\x1B[2J\x1B[0;0H');
}

Map<String, String> asciiArt = {
  "rock": """
    _______
---'   ____)
      (_____)
      (_____)
      (____)
---.__(___)
  """,
  "paper": """
     _______
---'    ____)____
           ______)
          _______)
         _______)
---.__________)
  """,
  "scissors": """
    _______
---'   ____)____
          ______)
       __________)
      (____)
---.__(___)
  """,
  "lizard": """
    _._     _,-'""`-._
   (,-.`._,'(       |\\`-/|
       `-.-' \\ )-`( , o o)
             `-    \\`_`"'-
  """,
  "spock": """
       _
      /(|
     (  :
    __\\  \\  _____
  (____)  `|
 (____)|   |
  (____).__|
   (___)__.|
  """
};

final rules = {
  "rock": {"scissors", "lizard"},
  "paper": {"rock", "spock"},
  "scissors": {"paper", "lizard"},
  "lizard": {"spock", "paper"},
  "spock": {"scissors", "rock"}
};

String getWinExplanation(String winner, String loser) {
  Map<String, Map<String, String>> explanations = {
    "rock": {
      "scissors": "Rock crushes Scissors",
      "lizard": "Rock crushes Lizard"
    },
    "paper": {
      "rock": "Paper covers Rock",
      "spock": "Paper disproves Spock"
    },
    "scissors": {
      "paper": "Scissors cut Paper",
      "lizard": "Scissors decapitate Lizard"
    },
    "lizard": {
      "paper": "Lizard eats Paper",
      "spock": "Lizard poisons Spock"
    },
    "spock": {
      "scissors": "Spock smashes Scissors",
      "rock": "Spock vaporizes Rock"
    }
  };

  return explanations[winner]![loser]!;
}

String getPlayerChoice() {
  print("Choose: (1)Rock, (2)Paper, (3)Scissors, (4)Lizard, (5)Spock");
  String? input = stdin.readLineSync()?.toLowerCase().trim();

  while (input == null || !isValidChoice(input)) {
    print("Invalid choice. Try again: (1)Rock, (2)Paper, (3)Scissors, (4)Lizard, (5)Spock");
    input = stdin.readLineSync()?.toLowerCase().trim();
  }

  return parseChoice(input);
}

bool isValidChoice(String input) {
  // Check if it's a valid number (1-5)
  if (input == '1' || input == '2' || input == '3' || input == '4' || input == '5') {
    return true;
  }
  // Check if it's a valid letter shortcut
  if (input == 'r' || input == 'p' || input == 's' || input == 'l' || input == 'k') {
    return true;
  }
  // Check if it's the full word
  if (choices.contains(input)) {
    return true;
  }
  return false;
}

String parseChoice(String input) {
  // Map numbers to choices
  Map<String, String> numberMap = {
    '1': 'rock',
    '2': 'paper',
    '3': 'scissors',
    '4': 'lizard',
    '5': 'spock'
  };

  // Map letters to choices
  Map<String, String> letterMap = {
    'r': 'rock',
    'p': 'paper',
    's': 'scissors',
    'l': 'lizard',
    'k': 'spock'
  };

  if (numberMap.containsKey(input)) {
    return numberMap[input]!;
  } else if (letterMap.containsKey(input)) {
    return letterMap[input]!;
  } else {
    return input; // Already a full word
  }
}

String getBotChoice() {
  return choices[Random().nextInt(choices.length)];
}

int getRoundResult(String player, String bot) {
  if (player == bot) return 0;
  if (rules[player]!.contains(bot)) return 1;
  return -1;
}

void playCountdownAnimation() {
  List<String> countdown = ["rock", "paper", "scissors", "lizard", "spock"];
  for (int i = 0; i < 5; i++) {
    clearScreen();
    print("${countdown[i].toUpperCase()}!");
    print(asciiArt[countdown[i]]);
    sleep(Duration(milliseconds: 400));
  }
  clearScreen();
  print("SHOOT!");
  sleep(Duration(milliseconds: 300));
}

Map<String, int> referee(int result, int playerScore, int botScore, String player, String bot) {
  if (result == 0) {
    print("It's a tie!");
  } else if (result == 1) {
    print(getWinExplanation(player, bot));
    print("You win this round!");
    playerScore++;
  } else {
    print(getWinExplanation(bot, player));
    print("Bot wins this round!");
    botScore++;
  }
  return {"player": playerScore, "bot": botScore};
}

void main() {
  int playerScore = 0;
  int botScore = 0;

  print("Welcome to Rock-Paper-Scissors-Lizard-Spock!");
  print("First to 5 wins!\n");

  while (playerScore < 5 && botScore < 5) {
    clearScreen();
    print("Score: You $playerScore - Bot $botScore\n");

    String player = getPlayerChoice();
    String bot = getBotChoice();

    playCountdownAnimation();

    print("\nYou chose $player:");
    print(asciiArt[player]);

    print("Bot chose $bot:");
    print(asciiArt[bot]);

    int result = getRoundResult(player, bot);
    var scores = referee(result, playerScore, botScore, player, bot);
    playerScore = scores["player"]!;
    botScore = scores["bot"]!;

    print("\nPress Enter to continue...");
    stdin.readLineSync();
  }

  print(playerScore == 5 ? "You won the game!" : "Bot won the game!");
}