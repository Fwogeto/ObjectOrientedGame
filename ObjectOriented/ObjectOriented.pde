//Assignment start
PImage playerR;
PImage playerL;
PImage[] runPose;
PImage[] runPoseL;
PImage slidePose;
PImage jumpPose;
PVector position;
PVector velocity;
PVector acceleration;
int playerFrame;
boolean goRight = false;
boolean goLeft = false;
boolean slideR;
boolean slideL;
boolean jump;
boolean currentDirection = false;


void setup() {
  size(400, 400);
  imageMode(CENTER);
  playerR = loadImage("idle.png");
  playerL = loadImage("idleL.png");
  runPose = new PImage[6];
  runPose[0] = loadImage("run.png");
  runPose[1] = loadImage("run2.png");
  runPose[2] = loadImage("run3.png");
  runPose[3] = loadImage("run4.png");
  runPose[4] = loadImage("run5.png");
  runPose[5] = loadImage("run6.png");
  
 
  runPoseL = new PImage[6];
  
  runPoseL[0] = loadImage("runL.png");
  runPoseL[1] = loadImage("runL2.png");
  runPoseL[2] = loadImage("runL3.png");
  runPoseL[3] = loadImage("runL4.png");
  runPoseL[4] = loadImage("runL5.png");
  runPoseL[5] = loadImage("runL6.png");  
  position = new PVector(width/2, height/2); 
}

void draw() {
  background(255);
  
  if (frameCount % 5 == 0) {
    playerFrame = (playerFrame + 1) % runPose.length;
  }
  
  if (goRight) {
   
    image(runPose[playerFrame], width/2, height/2);
  } else if (goLeft) {
    image(runPoseL[playerFrame], width/2, height/2);
  } else {
    image(playerR, width/2, height/2);
  }
}

void keyPressed() {
  if (key == 'd') {
    goRight = true;
  }
  
  if (key == 'a') {
    goLeft = true;
  }
  
  if (key == 'd' + 's') {
    slideR = true;
  }
  
  if (key == 'a' + 's') {
    slideL = true;
  }
}

void keyReleased() {
  goRight = false;
  goLeft = false;
}

void currentDirectionR() {
  
}

void currentDirectionL() {
  
}
