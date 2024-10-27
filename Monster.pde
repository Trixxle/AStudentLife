class Monster {
  float health = 100.00;
  
  // Image variables
  int currentFrame; 
  boolean lookingDirection = false; // False is left, true is right;
  int frameSequence;
  int frameOffset;
  
  boolean attacking = false;
  boolean debugging = false;
  boolean isVisible = false;
  boolean isOnGround = false;
  boolean isDead = false;
    
  float halfWidth, halfHeight;
  String collisionSide;
    
  Student target;
  Flashlight flashlightTarget;
  
  float w, h, x, y, vx, vy, accelerationX, accelerationY, speedLimit, personalSpeedDeviation;

  // Constructors
  Monster(Student newTarget, Flashlight newFlashlight) {
    target = newTarget;
    flashlightTarget = newFlashlight;
    personalSpeedDeviation = random(-0.8,0.8);
    w = 50;
    h = 50;
    x = 50;
    y = GROUND_LEVEL;
    vx = 0;
    vy = 0;
    accelerationX = 0;
    accelerationY = 0;
    speedLimit = 4 + personalSpeedDeviation;
    
    halfWidth = w/2;
    halfHeight = h/2;
    
    collisionSide = "";
    currentFrame = 0;
    lookingDirection = true;
    frameSequence = 6; // temp value
    frameOffset = 0;
    
    //position.x = 50;
    //position.y = GROUND_LEVEL  - size/2;
    float leftOrRight = random(-1,1);
    if(leftOrRight < 0) spawn(target.x + random(100, 600), target.y - random(0, 150));
    else spawn(target.x + random(-600, -100), target.y - random(50, 150));
  }

  // Functions
  
  void seenByFlashlight(){
    float distanceFromFlashlight = dist(flashlight.x,flashlight.y,x,y);
    if(distanceFromFlashlight > 500){
      isVisible = false;
      return;
    }
    else{
      isVisible = true;
      if(isHealthEmpty()){
        //monsters.remove(ID);
        isDead = true;
        return;
      }
      else{
        removeHealth((500 - distanceFromFlashlight) * 0.0009);
      }
    }
  }
  
  void playerCollision(){  
  float dx = (x + halfWidth) - (target.x + target.halfWidth);
  float dy = (y + halfHeight) - (target.y + target.halfHeight);
  
  float combinedHalfWidths = halfWidth + target.halfWidth;
  float combinedHalfHeights = halfHeight + target.halfHeight;
  
  if(abs(dx) < combinedHalfWidths) {
    if(abs(dy) < combinedHalfHeights){
      float overlapX = combinedHalfWidths - abs(dx);
      float overlapY = combinedHalfHeights - abs(dy);
      
      if(overlapX >= overlapY){
        if(dy > 0){
          target.removeHealth(0.2);
          attacking = true;
          MONSTER_IS_ATTACKING = true;
        }
        if(dy < 0){
          target.removeHealth(0.2);
          attacking = true;
          MONSTER_IS_ATTACKING = true;
        }
      }
      else{
        if(dx > 0){
          target.removeHealth(0.2);
          attacking = true;
          MONSTER_IS_ATTACKING = true;
        }
        if(dx < 0){
          target.removeHealth(0.2);
          attacking = true;
          MONSTER_IS_ATTACKING = true;
        }
      }
    }
    else{
      // No collision on Y
      attacking = false;
      MONSTER_IS_ATTACKING = false;
    }
  }
  else{
    // No collision on X
    attacking = false;
    MONSTER_IS_ATTACKING = false;
  }
}

  void spawn(float newX, float newY) {
    x = newX;
    y = newY;
  }

  void  collideCheck() {
    // Left
    if(x < 0){
      vx *= BOUNCE;
      x = 0;
    }
    
    // Right
    if(x + w > width){
      vx *= BOUNCE;
      x = width - w;
    }
    
    // Top
    if(y < 0){
      vy *= BOUNCE;
      y = 0;
    }
    
    // Bottom
    if(y + h > GROUND_LEVEL){
      //vy *= BOUNCE;
      //y = GROUND_LEVEL - h;
      if(vy < 1){
        isOnGround = true;
        vy = 0;
      }
      else{
        vy *= BOUNCE/2;
      }
      y = GROUND_LEVEL - h;
    }
    
   platformCollideCheck();
  }
  
  void platformCollideCheck(){
    if(collisionSide == "bottom" && vy >= 0){
      if(vy < 1){
        isOnGround = true;
        vy = 0;
        println("top");
      }
      else{
        vy *= BOUNCE/2;
      }
    }
    else if(collisionSide == "top" && vy <= 0) vy = 0;
    else if(collisionSide == "right" && vx >= 0) vx = 0;
    else if(collisionSide == "left" && vx <= 0) vx = 0;
    
    if(collisionSide != "bottom" && vy > 0) isOnGround = false;
  }

  void movementLogic() {
    
    if(target.x < x){
      accelerationX = -0.2;
      FRICTION = 1;
    }
    if(target.x > x){
      accelerationX = 0.2;
      FRICTION = 1;
    }

    if(target.y < y && abs(target.x - x) < 10 && isOnGround){
      //accelerationY = -0.2;
      //GRAVITY = 0;
      vy = JUMP_SPEED;
      isOnGround = false;
      FRICTION = 1;
    }
    
    if(target.y < y && collisionSide == "bottom"){
      vy = JUMP_SPEED;
      isOnGround = false;
      FRICTION = 1;
    }
    
    /*
    if(!up && !down && !left && !right){
      FRICTION = 0.96;
      //GRAVITY = 0.3;
    }*/
    
    vx += accelerationX;
    vy += accelerationY;
    
    // FRICTION 1 = NO FRICTION
    vx *= FRICTION;
    //vy *= FRICTION;
    
    // Apply GRAVITY
    vy += GRAVITY;
    
    // Limit the speed
    if(vx > speedLimit) vx = speedLimit;
    if(vx < -speedLimit) vx = -speedLimit;
    if(vy > 3 * speedLimit) vy = 3 * speedLimit;
    
    if(left && target.directionLeft){
      vx = 1 + personalSpeedDeviation; // Difference in speed between Monster and Player is 1
    }
    if(right && target.directionRight){
      vx = -1 + personalSpeedDeviation; // Difference in speed between Monster and Player is 1
    }
    
    // With jumping implemented this is not requiredaaaaaaaaaaa
    //if(vy < -speedLimit) vy = -speedLimit;
    
    // Correct minimum speeds
    if(abs(vx) < 0.2) vx = 0;
    
    // Update monster position with acceleration values
    x += vx;
    y += vy;
    
    collideCheck();
  }

  void removeHealth(float healthToRemove) {
    health = health - healthToRemove;
  }
  
  void healthBar(){
    noStroke();
    fill(255, 0, 0);
    rect(x-10, y-20, health * 0.7,5);
  }

  void display() {
    if(debugging) {
      noFill();
      stroke( attacking ? color( 255, 255, 0 ) : color(0, 255, 255) );
      strokeWeight( attacking ? 2 : 1 );
      //circle( position.x, position.y, size );
      rect(x,y,w,h);
    }
    movementLogic();
    playerCollision();
    healthBar();
    if(flashlight.on) seenByFlashlight();
  }

  // Accessors
  float getHealth() {
    return health;
  }

  boolean isHealthFull() {
    if (health >=100.00) return true;
    else return false;
  }

  boolean isHealthEmpty() {
    if (health <= 0.00) return true;
    else return false;
  }

  float getXCoord() {
    return x;
  }

  float getYCoord() {
    return y;
  }
}
