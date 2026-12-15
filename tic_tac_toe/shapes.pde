
void drawBoard() {
  stroke(0);
  strokeWeight(3);

  for (int i = 1; i < 3; i++) {

    line(i * SQUARE_SIZE, 0,
         i * SQUARE_SIZE, CANVAS_SIZE);

    line(0, i * SQUARE_SIZE,
         CANVAS_SIZE, i * SQUARE_SIZE);
  }
}

void drawX(int row, int col) {
  float x = col * SQUARE_SIZE;
  float y = row * SQUARE_SIZE;

  stroke(0);
  strokeWeight(5);

  line(x + 30, y + 30,
       x + SQUARE_SIZE - 30,
       y + SQUARE_SIZE - 30);

  line(x + SQUARE_SIZE - 30, y + 30,
       x + 30, y + SQUARE_SIZE - 30);
}

void drawO(int row, int col) {
  float x = col * SQUARE_SIZE + SQUARE_SIZE / 2;
  float y = row * SQUARE_SIZE + SQUARE_SIZE / 2;

  stroke(0);
  strokeWeight(5);
  noFill();

  ellipse(x, y, SQUARE_SIZE - 60,
                SQUARE_SIZE - 60);
}
