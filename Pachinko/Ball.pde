//Superclass for balls
class Ball {
    PVector position, velocity, acceleration;
    float mass;
    float bounceFactor = -1; //Determines bounce of the ball

//Ball constructor
    Ball(float x, float y, float vx, float vy, float m) {
        position = new PVector(x, y);
        velocity = new PVector(vx, vy);
        acceleration = new PVector(0, 0);
        mass = m;
    }

//Calculates and applys acceleration
    void applyForce(PVector force) {
        PVector accel = PVector.div(force, mass); //Newtons 2nd law: a = F/m
        acceleration.add(accel); // Add acceleration
    }

//Updates the position of the ball based on velocity
 void update() {
    velocity.add(acceleration);
    position.add(velocity);
    velocity.mult(0.98);
    acceleration.mult(0);
}

//Displays the ball
    void display() {
        fill(255);
        ellipse(position.x, position.y, BALL_RADIUS, BALL_RADIUS);
    }
}
