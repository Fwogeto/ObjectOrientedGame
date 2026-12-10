//Seperate class for projectile
class Projectile {
  PVector velocity;
  PVector position;
  int projectileDamage;
  boolean bulletAlive = true;

  //Projectile constructor
  Projectile (float x, float y) {
    position = new PVector(x, y);
    velocity = new PVector(10 * direction, 0);
    alive = true;
    projectileDamage = 10;
  }

  //Passes enemy as an argument so that I could access its position and health
  void move(Enemy enemy) {

    //Updates the projectile velocity
    position.add(velocity);
    
    //Similar to enemy class
    float distance = enemy.position.x - position.x;

    if (distance <= 20 && distance >= -20) {
      
      //Bullet destroyed on impact and deals damage equal to projectile damage to skeleton
      bulletAlive = false;
      enemy.skeletonHealth = enemy.skeletonHealth - projectileDamage;
    }
  }

  void display() {
    fill(255);
    ellipse(position.x, position.y, 10, 10);
  }
}
