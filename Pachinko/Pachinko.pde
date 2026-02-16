//Import needed classes
PVector gravity;
Player player;
Box[] holes;
BlackHole[] blackHoles;
Ball ball;
ForceRegistry forceRegistry;
CollisionHandler collisionHandler;
GravityForceGenerator gravityGenerator;
PImage bgImage;

int NUM_HOLES = 5;
float HOLE_RADIUS = 15;
float BOX_WIDTH;
float BALL_RADIUS = 20;
int WIDTH = 500;
int HEIGHT = 800;

int NUM_PINS_X = 5;
int NUM_PINS_Y = 3;
float PIN_RADIUS = 5;
ArrayList<Pin> pins;


void setup() {
  size(500, 800);
  //Gravity for game physics
  gravity = new PVector(0, 0.3);
  player = new Player();
  bgImage = loadImage("background.png"); 
  
  // Initialise force registry
  forceRegistry = new ForceRegistry();
  //Initalise dampening affect
  DampingForceGenerator damping = new DampingForceGenerator(0.98);
  forceRegistry.add(ball, damping);

  // Initialise collision handler
  collisionHandler = new CollisionHandler(forceRegistry);
  
  // Initialise boxes at the bottom
  BOX_WIDTH = WIDTH / NUM_HOLES;
  holes = new Box[NUM_HOLES];
  for (int i = 0; i < NUM_HOLES; i++) {
    boolean bonus = (i % 2 == 1); // Alternate boxes
    holes[i] = new Box(i * BOX_WIDTH, 800 - 50, bonus);
  }

  // Initialise pins
  pins = new ArrayList<Pin>();
  int x = 50;
  int y = 125;

  //Adds pins on x axis every 100 pixels
  for (int n = 0; n < 3; n++) {
    x = 50;
    for (int i = 0; i < 6; i++) {
      pins.add(new Pin(x, y));
      x += 100;
    }
    y += 160;
  }

//Adds offset pins on every other row
  y = 205;
  for (int n = 0; n < 3; n++) {
    x = 0;
    for (int i = 0; i < 6; i++) {
      pins.add(new Pin(x, y));
      x += 100;
    }
    y += 160;
  }

//Adds black holes to an array for tracking
  blackHoles = new BlackHole[2];
  blackHoles[0] = new BlackHole(100, 600);
  blackHoles[1] = new BlackHole(400, 600);
}


void draw() {
    image(bgImage, 0, 0, width, height);
    fill(165, 132, 82);
    textSize(20);
    //Displays text information to the player
    textAlign(LEFT, CENTER);
    text("Score: " + player.score, 10, 15);
    textAlign(RIGHT, CENTER);
    text("Funds: " + player.funds, WIDTH - 10, 15);
    text("Ball Cost: " + player.getBallCost(), WIDTH - 10, 50);
  
  //Displays boxes at the bottom of the screen
    for (Box hole : holes) {
        hole.display();
    }
  
  //Displays pins
    for (Pin pin : pins) {
        pin.display();
    }
  
  //Displays black holes
    for (BlackHole hole : blackHoles) {
        hole.display();
    }
  
    //Updates all game state checks every frame
    gravityGenerator = new GravityForceGenerator(gravity); 
    forceRegistry.updateForces();
    player.update();
    player.display();
    player.checkBlackHoles(blackHoles);
    player.checkHoles(holes);
    collisionHandler.handleCollisions(player.getBalls(), pins);   
}


// Spawn new particle when space bar is pressed
void keyPressed() {
  if (key == ' ') {
    player.spawnBall();
  }
}
