class Projectile {
  PVector velocity;
  PVector position;
  int projectileDamage;
  boolean bulletAlive = true;


  Projectile (float x, float y) {
    position = new PVector(x, y);
    velocity = new PVector(10 * direction, 0);
    alive = true;
    projectileDamage = 10;
  }

  void move(Enemy enemy) {

    position.add(velocity);
    float distance = enemy.position.x - position.x;

    if (distance <= 20 && distance >= -20) {
      bulletAlive = false;
      enemy.skeletonHealth = enemy.skeletonHealth - projectileDamage;
    }
  }

  void display() {
    fill(255);
    ellipse(position.x, position.y, 10, 10);
  }
}
