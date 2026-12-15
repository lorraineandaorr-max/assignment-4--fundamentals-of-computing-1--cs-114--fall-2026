
void drawBoard() {
  stroke(0);
  strokeWeight(BOARD_WEIGHT);

  for (int i = 1; i < COLS; i++) {
    line(i * SQUARE_SIZE, 0,
      i * SQUARE_SIZE, CANVAS_SIZE);
  }

  for (int i = 1; i < ROWS; i++) {
    line(0, i * SQUARE_SIZE,
      CANVAS_SIZE, i * SQUARE_SIZE);
  }
}

void drawX(int row, int col) {
  float x = col * SQUARE_SIZE;
  float y = row * SQUARE_SIZE;

  stroke(0);
  strokeWeight(SHAPE_WEIGHT);

  line(x + SHAPE_PADDING, y + SHAPE_PADDING,
    x + SQUARE_SIZE - SHAPE_PADDING,
    y + SQUARE_SIZE - SHAPE_PADDING);

  line(x + SQUARE_SIZE - SHAPE_PADDING,
    y + SHAPE_PADDING,
    x + SHAPE_PADDING,
    y + SQUARE_SIZE - SHAPE_PADDING);
}

void drawO(int row, int col) {
  float x = col * SQUARE_SIZE + SQUARE_SIZE / 2;
  float y = row * SQUARE_SIZE + SQUARE_SIZE / 2;
  float diameter = SQUARE_SIZE - 2 * SHAPE_PADDING;

  stroke(0);
  strokeWeight(SHAPE_WEIGHT);
  noFill();

  ellipse(x, y, diameter, diameter);
}
