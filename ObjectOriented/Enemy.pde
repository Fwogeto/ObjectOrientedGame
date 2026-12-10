//Seperate class for enemy
class Enemy {
  
  //PVectors for position and velocity
  PVector velocity;
  PVector position;
  
  //Skeleton sprite
  PImage skeleton;
  
  //Skeleton health and damage
  int skeletonHealth = 30;
  int skeletonDamage;
  
  //Skeleton default direction
  int enemyDirection = 1;
  
  //Checks if skeleton is alive
  boolean enemyAlive = true;

  //Enemy constructor
  Enemy (float x, float y) {
    position = new PVector(x, y);
    velocity = new PVector(0, 0);
    enemyAlive = true;
    skeletonDamage = 50;
    skeleton = loadImage("skeleton-idle1.png");
  }

  //I am so proud of this class because my planning actually worked and I was beyond shocked
  //Normally it takes so much trial and error
  void move(PVector playerPosition) {
    
    //Checks if skeleton is alive
    if (skeletonHealth <= 0) {
      enemyAlive = false;
      
      //Stops skeleton from doing anything
      return;
    }
    
    //Checks the distance between the player and the skeleton
    float distance = playerPosition.x - position.x;

    //Moves the skeleton towards the player and checks if they are within 20 pixels on both sides
    if (distance > 20) {
      velocity.x = 3;
      enemyDirection = 1;
    } else if (distance < -20) {
      velocity.x = -3;
      enemyDirection = -1;
    } else {
      //Otherwise the skeleton stops moving
      velocity.x = 0;
    }

    //Updates the skeletons position
    position.add(velocity);

    //If skeleton is within player distance, skeleton does damage to player
    //I wish I had more time to figure out a way to do incremental damage and play an animation on a timer
    //But it was easier to make the skeleton instant kill player
    if (distance <= 20 && distance >= -20) {
      playerHealth = playerHealth - skeletonDamage;
    }
  }

  //Displays skeleton only if its alive
  void display() {
    if (enemyAlive == true) {
      pushMatrix();
      translate(position.x, position.y);
      scale(enemyDirection, 1);
      image(skeleton, 0, 0);
      popMatrix();
    } 
  }
}
