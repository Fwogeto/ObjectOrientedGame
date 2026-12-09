class Enemy {
  PVector velocity;
  PVector position;
  PImage skeleton;
  int maxHealth = 50;
  int skeletonDamage;
  boolean alive = false;
  
  Enemy (float x, float y) {
    position = new PVector(x, y);
    velocity = new PVector(3, 0);
    alive = true;
    skeletonDamage = 10;
    skeleton = loadImage("skeleton-idle1.png");
  }
  
  void move(PVector playerPosition) {
    float distance = playerPosition.x - position.x;
    
    if (distance > 5) {
      velocity.x = velocity.x;
    } else if (distance < -1) {
      velocity.x = velocity.x * -1;
    } else {
      velocity.x = 0;
    }
    
    position.add(velocity);
  }
  
  void display() {
    imageMode(CENTER);
    image(skeleton, position.x, position.y);
  }
}
