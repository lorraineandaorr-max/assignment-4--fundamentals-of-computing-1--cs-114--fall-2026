
int[][] board;
boolean gameOver = false;

void setup() {
  size(500, 500);

  board = new int[ROWS][COLS];

  computerTurn();

  println("Welcome to Tic Tac Toe!");
  println("The computer plays X.");
  println("You play O.");
  println("Press a number from 0 to 8.");
}

void draw() {
  background(255);

  drawBoard();

  for (int row = 0; row < ROWS; row++) {
    for (int col = 0; col < COLS; col++) {

      if (board[row][col] == COMPUTER) {
        drawX(row, col);
      }
      else if (board[row][col] == PLAYER) {
        drawO(row, col);
      }
    }
  }
}

void keyPressed() {
  playerTurn();
}

  



