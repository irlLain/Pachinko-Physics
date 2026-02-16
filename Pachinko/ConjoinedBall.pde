//subclass of ball, for conjoined balls
class ConjoinedBall extends Ball {
    Ball ball1, ball2;
    Cable cable;

//Constructors for conjoined balls
    ConjoinedBall(float x, float y, ForceRegistry forceRegistry, ForceGenerator gravityGenerator, ArrayList<Ball> balls) {
        super(x, y, 0, 0, 0);

        //Creates 2 balls for connection and cable
        ball1 = new Ball(x - 10, y, random(5, 10), 0, 0.3);
        ball2 = new Ball(x + 10, y, random(5, 10), 0, 0.3);
        cable = new Cable(ball1, ball2, 30, 0.8f);

        balls.add(ball1);
        balls.add(ball2);

        forceRegistry.add(ball1, gravityGenerator);
        forceRegistry.add(ball2, gravityGenerator);
    }

  //Overrides update ball method for new behaviours
  @Override
  void update() {
    cable.enforceConstraint();

    //Applys extra dampening to account for higher velocity due to higher collisions
    float damping = 0.90;
    ball1.velocity.mult(damping);
    ball2.velocity.mult(damping);

    ball1.update();
    ball2.update();
  }

//Overrides display for different appearance
  @Override
  void display() {
    // Blue cable between the two balls
    stroke(0, 0, 255);
    line(ball1.position.x, ball1.position.y, ball2.position.x, ball2.position.y);
    fill(205, 230, 255);
    ellipse(ball1.position.x, ball1.position.y, BALL_RADIUS, BALL_RADIUS);
    ellipse(ball2.position.x, ball2.position.y, BALL_RADIUS, BALL_RADIUS);

    stroke(0);
    fill(255);
  }
}
