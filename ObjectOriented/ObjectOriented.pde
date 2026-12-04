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
  player = loadImage("idle.png");
  jumpPose = loadImage("jump.png");
  
  runPose = new PImage[6];
  runPose[0] = loadImage("run.png");
  runPose[1] = loadImage("run2.png");
  runPose[2] = loadImage("run3.png");
  runPose[3] = loadImage("run4.png");
  runPose[4] = loadImage("run5.png");
  runPose[5] = loadImage("run6.png");
  
  position = new PVector(width/2, height/2); 
}

void draw() {
  background(255);
  
  if (frameCount % 5 == 0) {
    playerFrame = (playerFrame + 1) % runPose.length;
  }
  
  pushMatrix();
  translate(position.x, position.y);
  scale(direction, 1);
  
  if (goRight || goLeft) {
    image(runPose[playerFrame], 0, 0);
  } else if (jump) {
    image(jumpPose, 0, 0);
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
