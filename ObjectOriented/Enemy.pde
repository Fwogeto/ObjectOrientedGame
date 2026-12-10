class Enemy {
  PVector velocity;
  PVector position;
  PImage skeleton;
  int skeletonHealth = 30;
  int skeletonDamage;
  int enemyDirection = 1;
  boolean enemyAlive = true;

  Enemy (float x, float y) {
    position = new PVector(x, y);
    velocity = new PVector(0, 0);
    enemyAlive = true;
    skeletonDamage = 50;
    skeleton = loadImage("skeleton-idle1.png");
  }

  void move(PVector playerPosition) {
    if (skeletonHealth <= 0) {
      enemyAlive = false;
      return;
    }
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
    }
  }

  void display() {
    if (enemyAlive == true) {
      pushMatrix();
      translate(position.x, position.y);
      scale(enemyDirection, 1);
      image(skeleton, 0, 0);
      popMatrix();
    } else if (enemyAlive == false) {
      skeletonDamage = 0;
    }
  }
}
