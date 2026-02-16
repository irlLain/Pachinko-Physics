//Cable to enable physics between conjoined balls
class Cable {
    Ball ball1, ball2;
    float maxLength;
    float restitution;

//Constructor for cable class
    Cable(Ball b1, Ball b2, float maxLength, float restitution) {
        this.ball1 = b1;
        this.ball2 = b2;
        this.maxLength = 30;
        this.restitution = restitution;
    }

//Ensures balls remain connected
    void enforceConstraint() {
        PVector distance = PVector.sub(ball2.position, ball1.position);
        float currentLength = distance.mag(); //mag to calculate length

//checks distance between balls
        if (currentLength > maxLength) {
          //sets correction value to move the balls by
            PVector correction = distance.setMag(currentLength - maxLength);

            //Corrects the balls distance
            ball1.position.add(correction.mult(0.5f));
            ball2.position.sub(correction.mult(0.5f));

            //Corrects velocity
            PVector relativeVelocity = PVector.sub(ball2.velocity, ball1.velocity);
            float separatingVelocity = relativeVelocity.dot(distance.normalize());

            //checks if balls are moving apart; reduces velocity
            if (separatingVelocity > 0) {
                distance.setMag(separatingVelocity * restitution);
                PVector impulse = distance;
                //applys impulse 
                ball1.velocity.add(impulse);
                ball2.velocity.sub(impulse);
            }
        }
    }
}
