//Class to apply dampening forcr
class DampingForceGenerator implements ForceGenerator {
    float dampingFactor;

  //Constructor for class
    DampingForceGenerator(float dampingFactor) {
        this.dampingFactor = 0.98;
    }

//Overrides force method to apply dampening
  @Override
  public void applyForce(Ball ball) {
    if (ball == null || ball.velocity == null) return; //prevents null point exception error
    ball.velocity.mult(dampingFactor);
  }
}
