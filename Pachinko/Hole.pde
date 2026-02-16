//Box class, used for boxes during the game
class Box {
  float x, y;
  boolean isBonus; //bonus boxes behave differently
  
  //constructors for holes
  Box(float x, float y, boolean bonus) {
    this.x = x;
    this.y = y;
    this.isBonus = bonus;
  }
  
  //Displays the boxes, colour depending on bonus property
  void display() {
    if (isBonus) {
      fill(64, 187, 88);
    } else {
      fill(175, 20, 20);
    }
    rect(x, y, BOX_WIDTH, 50);
  }
}
