//Assignment start
ArrayList<Projectile> bullets = new ArrayList<Projectile>();
float playerX;
float playerY;
PImage shootPose;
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
int playerHealth = 50;
boolean alive = true;
boolean isPlaying = true;
Enemy enemy;

void setup() {
  size(1000, 400);
  background = loadImage("lab.png");
  playerX = width/2;
  playerY = 300;
  imageMode(CENTER);
  player = loadImage("idle.png");

  slidePose = loadImage("slide.png");

  shootPose = loadImage("shoot.png");

  runPose = new PImage[6];
  runPose[0] = loadImage("run.png");
  runPose[1] = loadImage("run2.png");
  runPose[2] = loadImage("run3.png");
  runPose[3] = loadImage("run4.png");
  runPose[4] = loadImage("run5.png");
  runPose[5] = loadImage("run6.png");

  position = new PVector(playerX, playerY);
  velocity = new PVector(0, 0);
  acceleration = new PVector(0, 1);
  enemy = new Enemy(random(0, 1000), 300);
}

void draw() {
  if (isPlaying == true) {
    image(background, width/2, height/2, width, height);

    if (frameCount % 5 == 0) {
      playerFrame = (playerFrame + 1) % runPose.length;
    }

    if (playerHealth <= 0) {
      alive = false;
      isPlaying = false;
    }

    if (goRight == true) {

      velocity.x = 3;
      position.add(velocity);
    } else if (goLeft == true) {

      velocity.x = -3;
      position.add(velocity);
    } else if (slide == true && direction == 1) {

      velocity.x = 5;
      position.add(velocity);
    } else if (slide == true && direction == -1) {

      velocity.x = -5;
      position.add(velocity);
    }

    if (alive == true) {
      pushMatrix();
      translate(position.x, position.y);
      scale(direction, 1);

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

    for (int i = 0; i < bullets.size(); i++) {
      if (bullets.get(i).bulletAlive == true) {
        bullets.get(i).move(enemy);

        if (bullets.get(i).bulletAlive == true) {
          bullets.get(i).display();
        }
      }
    }

    if (alive) {
      enemy.move(position);
    }

    if (enemy.enemyAlive == false) {
      enemy = new Enemy(random(0, width), 300);
    }

    enemy.display();
  } else {
    textSize(18);
    text("PRESS THE SPACE BAR TO RESPAWN", width/2, height/2 + 50);
  }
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

  if (key == ' ') {
    isPlaying = true;
    playerHealth = 50;
    alive = true;
    isPlaying = true;
    position.set(width/2, 300);
    velocity.set(0, 0);
    enemy = new Enemy(random(0, 1000), 300);
  }
}

void keyReleased() {
  goRight = false;
  goLeft = false;
  slide = false;
}

void mousePressed() {
  bullets.add(new Projectile(position.x, position.y));
}
