//Force registry class, applys forces to objects
class ForceRegistry {
    private ArrayList<ForceRegistration> registrations;

//Constructor for force registry
    class ForceRegistration {
        Ball ball;
        ForceGenerator forceGen;

        ForceRegistration(Ball ball, ForceGenerator forceGen) {
            this.ball = ball;
            this.forceGen = forceGen;
        }
    }

//Adds force to list of forces in the registry
    ForceRegistry() {
        registrations = new ArrayList<ForceRegistration>();
    }

//Applys forces to new ball when added to the force registry
//Such as damping or gravity
    void add(Ball ball, ForceGenerator forceGen) {
        registrations.add(new ForceRegistration(ball, forceGen));
    }

//Used to reomve forces from a ball when its removed from the game
    void remove(Ball ball, ForceGenerator forceGen) {
        registrations.removeIf(fr -> fr.ball == ball && fr.forceGen == forceGen);
    }

//Applys all forces in array to object
    void updateForces() {
        for (ForceRegistration fr : registrations) {
            fr.forceGen.applyForce(fr.ball);
        }
    }
}
