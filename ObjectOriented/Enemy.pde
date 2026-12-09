class Enemy {
  PVector velocity;
  PVector position;
  PImage skeleton;
  int maxHealth = 50;
  int skeletonDamage;
  boolean alive = false;
  
  Enemy (float x, float y) {
    position = new PVector(x, y);
    velocity = new PVector(5 * direction, 0);
    alive = true;
    skeletonDamage = 10;
  }
  
}
