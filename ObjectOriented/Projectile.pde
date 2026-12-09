class Projectile {
  PVector velocity;
  PVector position;
  boolean alive;

  
  Projectile (float x, float y) {
    position = new PVector(x, y);
    velocity = new PVector(10 * direction, 0);
  }
  
}
