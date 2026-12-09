class Enemy {
  PVector velocity;
  PVector position;
  PImage skeleton;
  int maxHealth = 30;
  int skeletonDamage;
  int enemyDirection = 1;
  
  Enemy (float x, float y) {
    position = new PVector(x, y);
    velocity = new PVector(0, 0);
    alive = true;
    skeletonDamage = 50;
    skeleton = loadImage("skeleton-idle1.png");
  }
  
  void move(PVector playerPosition) {
    float distance = playerPosition.x - position.x;
    
    if (distance > 20) {
      velocity.x = 3;
      enemyDirection = 1;
    } else if (distance < -20) {
      velocity.x = -3;
      enemyDirection = -1;
    } else {
      velocity.x = 0;
    }
    
    position.add(velocity);
    
    if (distance <= 20 && distance >= -20) {
      playerHealth = playerHealth - skeletonDamage;
      alive = !alive;
    } 
    
  }
  
  void display() {
    pushMatrix();
    translate(position.x, position.y);
    scale(enemyDirection, 1);
    image(skeleton, 0, 0);
    popMatrix();
  }
}
