class Enemy {
  PVector velocity;
  PVector position;
  PImage skeleton;
  int maxHealth = 50;
  int skeletonDamage;
  boolean alive = false;
  
  Enemy (float x, float y) {
    position = new PVector(x, y);
    velocity = new PVector(0, 0);
    alive = true;
    skeletonDamage = 10;
    skeleton = loadImage("skeleton-idle1.png");
  }
  
  void move(PVector playerPosition) {
  }
  
  void display() {
    imageMode(CENTER);
    image(skeleton, position.x, position.y);
  }
}
