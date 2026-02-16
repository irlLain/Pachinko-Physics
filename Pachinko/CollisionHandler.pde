class CollisionHandler {
    ForceRegistry forceRegistry;

//Constructor for collision handler
    CollisionHandler(ForceRegistry registry) {
        this.forceRegistry = registry;
    }

//Handles ball collisions with bins and game borders
    void handleCollisions(ArrayList<Ball> balls, ArrayList<Pin> pins) {
      //Loops through all balls and checks for a collision
        for (Ball ball : balls) {
            for (Pin pin : pins) {
                float dist = PVector.dist(ball.position, pin.position);
                //Checks distance between balls and pins
                if (dist < (BALL_RADIUS + (pin.radius * 0.5))) { //0.5 accounts for early collision due to high velocity and frame rate
                    //Pushes balls away from pin adjusting magnitude and applying impulse
                    PVector normal = PVector.sub(ball.position, pin.position);
                    normal.normalize();
                    PVector impulse = PVector.mult(normal, 2);
                    ball.applyForce(impulse);
                }
            }
        
          //Ensure balls don't travel off screen 
          if (ball.position.x < BALL_RADIUS || ball.position.x > width - BALL_RADIUS) {
              ball.velocity.x *= -1; // Reverse X velocity (bounce)
              ball.position.x = constrain(ball.position.x, BALL_RADIUS, width - BALL_RADIUS);
          }
          if (ball.position.y < BALL_RADIUS) {
              ball.velocity.y *= -1;
              ball.position.y = BALL_RADIUS;
          }
          if (ball.position.y > height - BALL_RADIUS) {
              ball.velocity.y *= -1;
              ball.position.y = height - BALL_RADIUS;
          }      
        }
    }
}
