//Subclass of force, used to apply gravity
class GravityForceGenerator implements ForceGenerator {
    PVector gravity;

//Constructor for gravity force
    GravityForceGenerator(PVector gravity) {
        this.gravity = gravity;  // Gravity vector
    }

//Adds gravity force to ball, using Newtons 2nd law
    @Override
    public void applyForce(Ball ball) {
        PVector force = PVector.mult(gravity, ball.mass);  //Gravity: F = m x g
        ball.applyForce(force);
    }
}
