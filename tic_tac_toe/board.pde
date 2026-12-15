
void playerTurn() {

  if (gameOver) {
    println("The game has ended.");
    return;
  }

  if (key < '0' || key > '8') {
    println("Incorrect key. Press 0 through 8.");
    return;
  }

  int position = key - '0';

  int row = position / 3;
  int col = position % 3;

  if (board[row][col] != EMPTY) {
    println("That square is already occupied.");
    return;
  }

  board[row][col] = PLAYER;

  if (checkWinner(PLAYER)) {
    println("You have won!");
    gameOver = true;
    return;
  }

  if (boardFull()) {
    println("No one has won.");
    gameOver = true;
    return;
  }

  computerTurn();

  if (checkWinner(COMPUTER)) {
    println("The computer has won!");
    gameOver = true;
    return;
  }

  if (boardFull()) {
    println("No one has won.");
    gameOver = true;
    return;
  }

  println("The game is still in play.");
}

void computerTurn() {

  if (boardFull()) {
    return;
  }

  int row;
  int col;

  do {
    row = int(random(3));
    col = int(random(3));
  } while (board[row][col] != EMPTY);

  board[row][col] = COMPUTER;
}

boolean checkWinner(int player) {

  // Check horizontal rows.
  for (int row = 0; row < 3; row++) {

    if (board[row][0] == player &&
        board[row][1] == player &&
        board[row][2] == player) {
      return true;
    }
  }

  // Check vertical columns.
  for (int col = 0; col < 3; col++) {

    if (board[0][col] == player &&
        board[1][col] == player &&
        board[2][col] == player) {
      return true;
    }
  }

  // Check the first diagonal.
  if (board[0][0] == player &&
      board[1][1] == player &&
      board[2][2] == player) {
    return true;
  }

  // Check the second diagonal.
  if (board[0][2] == player &&
      board[1][1] == player &&
      board[2][0] == player) {
    return true;
  }

  return false;
}

boolean boardFull() {

  for (int row = 0; row < ROWS; row++) {
    for (int col = 0; col < COLS; col++) {

      if (board[row][col] == EMPTY) {
        return false;
      }
    }
  }

  return true;
}
