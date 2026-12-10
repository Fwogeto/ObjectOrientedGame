//Array list to store all bullets (projectile )
ArrayList<Projectile> bullets = new ArrayList<Projectile>();

//Player coordinates
float playerX;
float playerY;

//All the sprites
PImage shootPose;
PImage background;
PImage player;
PImage slidePose;

//Array for run sprites for each frame of run
PImage[] runPose;

//PVectors for position and velocity (I gave up on acceleration because I gave up on jump)
PVector position;
PVector velocity;

//Variable for the current frame of the player run sprite
int playerFrame;

//Booleans for movement
boolean goRight = false;
boolean goLeft = false;
boolean slide;

//Player initial direction
//Absolute life saver, got this from the example in the class I missed
//Before I had separate flipped sprites
int direction = 1;

//Players initial health
int playerHealth = 50;

//Player starts off alive
boolean alive = true;

//Game state kind of similar to the one in the week 11 example
boolean isPlaying = true;

//Enemy object
Enemy enemy;

void setup() {
  
  //Window size so I could avoid the screen scrolling
  size(1000, 400);
  
  //Background image
  background = loadImage("lab.png");
  
  //Sets initial player coordinates
  playerX = width/2;
  playerY = 300;
  
  //Images are relative to the center
  imageMode(CENTER);
  
  //Loads player slide and shoot sprites as well as its idle sprite
  player = loadImage("idle.png");
  slidePose = loadImage("slide.png");
  shootPose = loadImage("shoot.png");

  //An array that store each running frame
  runPose = new PImage[6];
  runPose[0] = loadImage("run.png");
  runPose[1] = loadImage("run2.png");
  runPose[2] = loadImage("run3.png");
  runPose[3] = loadImage("run4.png");
  runPose[4] = loadImage("run5.png");
  runPose[5] = loadImage("run6.png");

  //Players position and velocity initialized
  position = new PVector(playerX, playerY);
  velocity = new PVector(0, 0);
  
  //Enemy is spawned at a random x location
  enemy = new Enemy(random(0, width), 300);
}

void draw() {
  
  //Only runs if isPlaying is true
  //Kind of wish I did this first instead of figuring out later because it would have
  //made testing easier
  if (isPlaying == true) {
    
    //Background is set to the size of the canvas
    image(background, width/2, height/2, width, height);

    //Got this from sprite swapping example
    //Every 5 frames the next sprite swaps
    if (frameCount % 5 == 0) {
      playerFrame = (playerFrame + 1) % runPose.length;
    }

    //Logic for whether or not player is alive
    //They obviously die at 0 health
    //Also stops the program when you die
    if (playerHealth <= 0) {
      alive = false;
      isPlaying = false;
    }
    
    //If goRight is true (d key)
    if (goRight == true) {
      
      //Velocity is set to 3
      velocity.x = 3;
      
      //Position is updated
      position.add(velocity);
      
    } else if (goLeft == true) { //If go Left is true (a key)

      //Velocity is set to -3
      velocity.x = -3;
      
      //Position is updated
      position.add(velocity);
    } else if (slide == true && direction == 1) { //If go slide is true (s key)

      //Velocity is 5 which is faster than walking so this I thought was cool
      velocity.x = 5;
      
      //Position is updated
      position.add(velocity);
      
    } else if (slide == true && direction == -1) { //Same for opposite direction

      velocity.x = -5;
      position.add(velocity);
    }

    //Draws the character sprite only if alive
    if (alive == true) {
      pushMatrix();
      translate(position.x, position.y);
      scale(direction, 1);

      //Changes the sprite based on action
      if (goRight || goLeft) {
        image(runPose[playerFrame], 0, 0);
      } else if (slide) {
        image(slidePose, 0, 0);
      } else if (mousePressed) {
        image(shootPose, 0, 0);
      } else {
        image(player, 0, 0);
      }

      popMatrix();
    }

    //This gave me flashbacks to computer science but actually it was not bat at all I'd say
    //Loops through all the projectiles in array list
    for (int i = 0; i < bullets.size(); i++) {
      
      //Moves bullet if it is still alive (has not hit enemy)
      if (bullets.get(i).bulletAlive == true) {
        bullets.get(i).move(enemy);

        //Displays bullet
        if (bullets.get(i).bulletAlive == true) {
          bullets.get(i).display();
        }
      }
    }

    //Enemy moves to player if player is alive
    if (alive) {
      enemy.move(position);
    }

    //Auto spawn enemy logic
    //Spawns enemy as soon as one dies at some random x position
    if (enemy.enemyAlive == false) {
      enemy = new Enemy(random(0, width), 300);
    }

    //Enemy is drawn
    enemy.display();
    
    //Code outputs if game is stopped which only happens if player is dead
  } else {
    textSize(18);
    text("PRESS THE SPACE BAR TO RESPAWN", width/2, height/2 + 50);
  }
}

void keyPressed() {
  
  //If d is pressed goRight is true in the positive AKA right direction
  if (key == 'd') {
    goRight = true;
    direction = 1;
  }

  //If a is pressed goLeft is true in the negative AKA left direction
  if (key == 'a') {
    goLeft = true;
    direction = -1;
  }

  //If s is pressed slide is true and it overrides the go right and left
  if (key == 's') {
    slide = true;
    goRight = false;
    goLeft = false;
  }

  //If space is pressed all variables get reset so it "restarts the game"
  if (key == ' ') {
    isPlaying = true;
    playerHealth = 50;
    alive = true;
    isPlaying = true;
    position.set(width/2, 300);
    velocity.set(0, 0);
    enemy = new Enemy(random(0, width), 300);
  }
}

//GoRight and left and slide are false when the keys are released to avoid weird not wanted movements
void keyReleased() {
  goRight = false;
  goLeft = false;
  slide = false;
}

//When mouse Pressed a new projectile is added to the array list from the position of the player
void mousePressed() {
  bullets.add(new Projectile(position.x, position.y));
}
