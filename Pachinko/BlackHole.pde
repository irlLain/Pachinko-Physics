class BlackHole {
  PVector position;
  float radius = 20;

//Constructor for black hole
  BlackHole(float x, float y) {
    position = new PVector(x, y);
  }

//Displays hole on screen
  void display() {
    fill(0);
    ellipse(position.x, position.y, radius * 2, radius * 2);
  }

//Returns boolean if contact is made
  boolean absorbs(Ball p) {
    return PVector.dist(position, p.position) < radius;
  }
}
