//Pin class for game
class Pin {
    PVector position;
    float radius = 10;

//Constructor for pin class
    Pin(float x, float y) {
        position = new PVector(x, y);
    }
    
//Displays the pins on the board
    void display() {
        fill(10, 0, 130);
        ellipse(position.x, position.y, radius * 2, radius * 2);
    }
}
