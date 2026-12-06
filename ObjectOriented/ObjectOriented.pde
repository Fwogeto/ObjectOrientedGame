//Assignment start
PImage player;
PImage[] runPose;
PImage slidePose;
PImage jumpPose;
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
  size(400, 400);
  imageMode(CENTER);
<<<<<<< HEAD
  playerR = loadImage("idle.png");
  playerL = loadImage("idleL.png");
=======
  player = loadImage("idle.png");
  jumpPose = loadImage("jump.png");
  
>>>>>>> 297b06b57f3519f339663b52d8b53dc64d62107e
  runPose = new PImage[6];
  runPose[0] = loadImage("run.png");
  runPose[1] = loadImage("run2.png");
  runPose[2] = loadImage("run3.png");
  runPose[3] = loadImage("run4.png");
  runPose[4] = loadImage("run5.png");
  runPose[5] = loadImage("run6.png");
  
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
}

void draw() {
  background(255);
  
  if (frameCount % 5 == 0) {
    playerFrame = (playerFrame + 1) % runPose.length;
  }
  
<<<<<<< HEAD
  if (goRight) {
   
    image(runPose[playerFrame], width/2, height/2);
  } else if (goLeft) {
    image(runPoseL[playerFrame], width/2, height/2);
=======
  pushMatrix();
  translate(position.x, position.y);
  scale(direction, 1);
  
  if (goRight || goLeft) {
    image(runPose[playerFrame], 0, 0);
  } else if (jump) {
    image(jumpPose, 0, 0);
>>>>>>> 297b06b57f3519f339663b52d8b53dc64d62107e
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
  
  if (key == ' ') {
    jump = true;
  }
}

void keyReleased() {
  goRight = false;
  goLeft = false;
  jump = false;
}
