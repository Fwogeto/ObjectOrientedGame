class Projectile {
  PVector velocity;
  PVector position;
  boolean alive;

  
  Projectile (float x, float y) {
    position = new PVector(x, y);
    velocity = new PVector(10 * direction, 0);
    alive = true;
  }
  
  void move() {
    position.add(velocity);
  }
  
  void display() {
    fill(255);
    ellipse(position.x, position.y, 10, 10);
  }
}
