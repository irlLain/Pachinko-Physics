//Bonus ball subclass, different colour for differentation
class BonusBall extends Ball {
  
  //Construct for BonusBall
  BonusBall(float x, float y) {
    super(WIDTH - 20, y, random(5, 10), 0, 0.3); // Start from right, move left
    
  }

//Displays bonus balls differently using override method.
  @Override
  void display() {
    fill(255, 215, 0);
    ellipse(position.x, position.y, 20, 20);
  }
}
