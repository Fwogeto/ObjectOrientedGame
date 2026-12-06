//Assignment start
float playerX;
float playerY;
PImage background;
PImage player;
PImage[] runPose;
PImage slidePose;
PVector position;
PVector velocity;
PVector acceleration;
int playerFrame;
boolean goRight = false;
boolean goLeft = false;
boolean slide;
boolean jump = false;
int direction = 1;

void setup() {
  size(1000, 400);
  background = loadImage("lab.png");
  playerX = width/2;
  playerY = 300;
  imageMode(CENTER);
<<<<<<< HEAD
  playerR = loadImage("idle.png");
  playerL = loadImage("idleL.png");
=======
  player = loadImage("idle.png");
  
  slidePose = loadImage("slide.png");
  
>>>>>>> 297b06b57f3519f339663b52d8b53dc64d62107e
  runPose = new PImage[6];
  runPose[0] = loadImage("run.png");
  runPose[1] = loadImage("run2.png");
  runPose[2] = loadImage("run3.png");
  runPose[3] = loadImage("run4.png");
  runPose[4] = loadImage("run5.png");
  runPose[5] = loadImage("run6.png");
  
<<<<<<< HEAD
<<<<<<< HEAD
 
  runPoseL = new PImage[6];
  
  runPoseL[0] = loadImage("runL.png");
  runPoseL[1] = loadImage("runL2.png");
  runPoseL[2] = loadImage("runL3.png");
  runPoseL[3] = loadImage("runL4.png");
  runPoseL[4] = loadImage("runL5.png");
  runPoseL[5] = loadImage("runL6.png");  
=======
>>>>>>> 297b06b57f3519f339663b52d8b53dc64d62107e
  position = new PVector(width/2, height/2); 
=======
  position = new PVector(playerX, playerY); 
  velocity = new PVector(0, 0);
  acceleration = new PVector(0, 1);
>>>>>>> movement
}

void draw() {
  image(background, width/2, height/2, width, height);
  
  if (frameCount % 5 == 0) {
    playerFrame = (playerFrame + 1) % runPose.length;
  }
  
<<<<<<< HEAD
<<<<<<< HEAD
  if (goRight) {
   
    image(runPose[playerFrame], width/2, height/2);
  } else if (goLeft) {
    image(runPoseL[playerFrame], width/2, height/2);
=======
=======

  if (goRight == true) {

    velocity.x = 3;
    position.add(velocity);
    
  } else if (goLeft == true) {
    
    velocity.x = -3;
    position.add(velocity);
    
  }  else if (slide == true && direction == 1) {
    
    velocity.x = 5;
    position.add(velocity);
  } else if (slide == true && direction == -1) {
    
    velocity.x = -5;
    position.add(velocity);
  }
  
>>>>>>> movement
  pushMatrix();
  translate(position.x, position.y);
  scale(direction, 1);
  
  if (goRight || goLeft) {
    image(runPose[playerFrame], 0, 0);
<<<<<<< HEAD
  } else if (jump) {
    image(jumpPose, 0, 0);
>>>>>>> 297b06b57f3519f339663b52d8b53dc64d62107e
=======
    
  } else if (slide) {
    image(slidePose, 0, 0);
    
>>>>>>> movement
  } else {
    image(player, 0, 0);
  }
  
  popMatrix();
}

void keyPressed() {
  if (key == 'd') {
    goRight = true;
    direction = 1;
  }
  
  if (key == 'a') {
    goLeft = true;
    direction = -1;
  }
  
  if (key == 's') {
    slide = true;
    goRight = false;
    goLeft = false;
  }
  
}

void keyReleased() {
  goRight = false;
  goLeft = false;
  slide = false;
}
