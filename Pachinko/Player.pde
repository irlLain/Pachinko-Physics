//Player class, handles all gameplay conditions
class Player {
    int score;
    int funds;
    ArrayList<Ball> balls;
    ArrayList<ConjoinedBall> conjoinedBalls;
    int ballCost;
    boolean gameOver = false;

//Constructor to hold starting values in the game.
    Player() {
        score = 0;
        funds = 10;
        balls = new ArrayList<Ball>();
        conjoinedBalls = new ArrayList<ConjoinedBall>();
    }

//Used to spawn a ball
    void spawnBall() {
      //When a ball is spawned, its added to an array for tracking, and added to the force registry
        if (funds >= ballCost) {
            Ball newBall = new Ball(50, 50, random(5, 10), 0, 0.3);
            balls.add(newBall);
            forceRegistry.add(newBall, gravityGenerator);
            funds -= ballCost;
        }
    }

//Checks if game is over, and updates ball movements if the game is still in play
    void update() {
      if(gameOver) return;
        for (Ball ball : balls) {
            ball.update();
        }
        for (ConjoinedBall cb : conjoinedBalls) {
            cb.update();
        }        
        checkGameOver();
    }
    
    //Checks for balls currently in play and if the player has funds they can afford to spend, if not ends the game
    void checkGameOver() {
        int cost = getBallCost();
        if (funds < cost && balls.isEmpty()) {
            gameOver = true;
        }
    }
    
    //Getter for ball cost
    int getBallCost() {
      ballCost = score/100+1;
        return (ballCost);
    }

//Displays the gaames balls in play, or the game over screen
    void display() {
      if(gameOver){
        displayGameOver();
      } else{
        for (Ball ball : balls) {
            ball.display();
        }
        for (ConjoinedBall cb : conjoinedBalls) {
            cb.display();
        }
      }
    }
    
    //Displays game over screen if the 
    void displayGameOver() {
      fill(10, 0, 130);
      rectMode(CENTER);
      rect(width / 2, height / 2, 300, 200, 20);
      fill(255);
      textSize(50);
      textAlign(CENTER, CENTER);
      text("GAME OVER", width / 2, height / 2);
      textSize(30);
      text("Score: " + score, width / 2, height / 2 + 50);
    }

//Getter for ball array
    ArrayList<Ball> getBalls() {
        return balls;
    }

//Checks if balls have fallen into any of the holes at the bottom of the screen
//To make code more modular, this could be moved to the collision handler class, yet I have ran out of time
    void checkHoles(Box[] holes) {
        for (int i = balls.size() - 1; i >= 0; i--) {
            Ball ball = balls.get(i);

            //loops through all the boxes to determine their perimeter
            for (Box hole : holes) {
                float leftEdge = hole.x;
                float rightEdge = hole.x + BOX_WIDTH;
                float topEdge = hole.y;
                float bottomEdge = hole.y + 50;

                //Checks if balls are within the boxes
                if (ball.position.x + BALL_RADIUS > leftEdge &&
                    ball.position.x - BALL_RADIUS < rightEdge &&
                    ball.position.y + BALL_RADIUS > topEdge &&
                    ball.position.y - BALL_RADIUS < bottomEdge) {

                    balls.remove(i);

                    //Spawns bonus ball if the hole is a bonus hole
                    if (hole.isBonus) {
                        funds += 2;
                        BonusBall bonusBall = new BonusBall(random(50, width - 50), 50);
                        balls.add(bonusBall);
                        forceRegistry.add(bonusBall, gravityGenerator);
    
                    } else {
                      //if not a bonus hole, increase score and funds
                        score += 10;
                        funds += 2;
                        
                        //checks if score has increased by 50, if so spawns a conjoined ball
                        if (score % 50 == 0){
                          ConjoinedBall joined = new ConjoinedBall(random(50, width - 50), 50, forceRegistry, gravityGenerator, balls);
                          conjoinedBalls.add(joined);
                          forceRegistry.add(joined.ball1, gravityGenerator);
                          forceRegistry.add(joined.ball2, gravityGenerator);
                        }
                    }
                    break;
                }
            }
        }

        //Remove conjoined balls if either enters
        for (int i = conjoinedBalls.size() - 1; i >= 0; i--) {
            ConjoinedBall cb = conjoinedBalls.get(i);
            for (Box hole : holes) {
                float leftEdge = hole.x;
                float rightEdge = hole.x + BOX_WIDTH;
                float topEdge = hole.y;
                float bottomEdge = hole.y + 50;

                if ((cb.ball1.position.x + BALL_RADIUS > leftEdge &&
                     cb.ball1.position.x - BALL_RADIUS < rightEdge &&
                     cb.ball1.position.y + BALL_RADIUS > topEdge &&
                     cb.ball1.position.y - BALL_RADIUS < bottomEdge) ||
                    (cb.ball2.position.x + BALL_RADIUS > leftEdge &&
                     cb.ball2.position.x - BALL_RADIUS < rightEdge &&
                     cb.ball2.position.y + BALL_RADIUS > topEdge &&
                     cb.ball2.position.y - BALL_RADIUS < bottomEdge)) {

                    balls.remove(cb.ball1);
                    balls.remove(cb.ball2);
                    conjoinedBalls.remove(i);
                    break;
                }
            }
        }
    }
    

  //Checks for balls netering the black hole, destroys the ball if they enter
  //Aagin this could be in the collision handler
    void checkBlackHoles(BlackHole[] blackHoles) {
        for (int i = balls.size() - 1; i >= 0; i--) {
            Ball ball = balls.get(i);
            for (BlackHole blackHole : blackHoles) {
                if (ball.position.dist(blackHole.position) < blackHole.radius) {
                    balls.remove(i);
                    break;
                }
            }
        }
        //Remove conjoined balls if either enter
        for (int i = conjoinedBalls.size() - 1; i >= 0; i--) {
            ConjoinedBall cb = conjoinedBalls.get(i);
            for (BlackHole blackHole : blackHoles) {
                if (cb.ball1.position.dist(blackHole.position) < blackHole.radius ||
                    cb.ball2.position.dist(blackHole.position) < blackHole.radius) {

                    //Ensures BOTH balls are removed
                    balls.remove(cb.ball1);
                    balls.remove(cb.ball2);
                    conjoinedBalls.remove(i);
                    break;
                }
            }
        }
    }
}
