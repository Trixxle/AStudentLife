class Student {
  float health = 100.00;
  boolean gender = false; // False is male, true is female
  
  // Image variables
  int currentFrame; 
  boolean lookingDirection = false; // False is left, true is right;
  int frameSequence;
  int frameOffset;
  int frameHold = 0;
  boolean frameRan = false; // Used for out of bounds protection during sprite sequences
  
  // Misc
  boolean beingAttacked = false;
  boolean debugging = false;
  
  float halfWidth, halfHeight;
  String collisionSide;
  
  boolean isOnGround = false;
  
  // Used to make the world move
  boolean directionLeft = false;
  boolean directionRight = false;
  
  float closestPlatformDistance;
  
  WorldSounds worldSounds;
  
  float w, h, x, y, vx, vy, accelerationX, accelerationY, speedLimit;

  // Constructors
  Student(WorldSounds newWorldSounds) {
    w = 50;
    h = 80;
    x = 50;
    y = GROUND_LEVEL;
    vx = 0;
    vy = 0;
    accelerationX = 0;
    accelerationY = 0;
    speedLimit = 5;
    
    halfWidth = w/2;
    halfHeight = h/2;
    
    collisionSide = "";
    currentFrame = 0;
    lookingDirection = true;
    frameSequence = 4; // temp value
    frameOffset = 0;
    
    worldSounds = newWorldSounds;
    
    //position.x = 50;
    //position.y = GROUND_LEVEL  - size/2;
    spawn(x, y);
  }

  // Functions
  
  // Sets the gender of the player to male if any of the weather conditions in the function are met.
  // If these are not met the student is female.
  // The weather conditions are in Dutch as that is the language the API uses.
  void setGender(String currentWeather){
    switch(currentWeather){
      case "zonnig":
        gender = true;
        break;
      case "regen":
        gender = true;
        break;
      case "hagel":
        gender = true;
        break;
      case "sneeuw":
        gender = true;
        break;
      case "lichtbewolkt":
        gender = true;
        break;
      case "halfbewolkt_regen":
        gender = true;
        break;
      case "nachtmist":
        gender = true;
        break;
      case "nachtbewolkt":
        gender = true;
        break;
    }
  }
  
  
  // The following function is supposed to do the same as the function above, but more efficiently. Unfortunately, for some reason, it doesn't work
  
 //void setGender(String currentWeather){
 //  String[] genderWeather = {"zonnig", "regen", "hagel", "sneeuw", "lichtbewolkt", "halfbewolkt_regen", "nachtmist", "nachtbewolkt"};
 //  for(String weatherToCheck : genderWeather){
 //    printArray(weatherToCheck);
 //    if(weatherToCheck == currentWeather) gender = true;
 //  }
 // }
  
  void spawn(float newX, float newY) {
    x = newX;
    y = newY;
  }

  void collideCheck() {
    // Left
    if(x < 0 + 200){
      //vx *= BOUNCE;
      x = 0 + 200;
      directionLeft = true;
    }
    else directionLeft = false;
    
    // Right
    if(x + w > width - 200){
      //vx *= BOUNCE;
      x = width - 200 - w;
      directionRight = true;
    }
    else directionRight = false;
    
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
    if(left && !right){
      accelerationX = -0.2;
      FRICTION = 1;
      lookingDirection = false;
    }
    if(right && !left){
      accelerationX = 0.2;
      FRICTION = 1;
      lookingDirection = true;
    }
    if(!left && !right){
      accelerationX = 0;
    }
    if(up && !down && isOnGround){
      //accelerationY = -0.2;
      //GRAVITY = 0;
      vy = JUMP_SPEED;
      isOnGround = false;
      FRICTION = 1;
      worldSounds.playJumpSound(1);
    }
    if(down && !up){
      //accelerationY = 0.2;
      //FRICTION = 1;
    }
    if(!up && !down){
      //accelerationY = 0;
    }
    if(!up && !down && !left && !right){
      FRICTION = 0.96;
      //GRAVITY = 0.3;
    }
    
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
    
    // With jumping implemented this is not required
    //if(vy < -speedLimit) vy = -speedLimit;
    
    // Correct minimum speeds
    if(abs(vx) < 0.2) vx = 0;
    
    // Update player position with acceleration values
    x += vx;
    y += vy;
    
    collideCheck();
  }

  void removeHealth(float healthToRemove) {
    health = health - healthToRemove;
  }

  void display() {
    if (debugging) {
      noFill();
      stroke( beingAttacked ? color( 255, 0, 0 ) : color( 255, 0, 255 ) );
      strokeWeight( beingAttacked ? 2 : 1 );
      //circle( position.x, position.y, size );
      rect(x,y,w,h);
    }
    
    movementLogic();
    
    if(!gender) displayMaleSprites();
    else displayFemaleSprites();
  }
  
  void displayMaleSprites(){
    // Sprites walking right
    if(lookingDirection && abs(vx) > 0 && abs(vy) == 0){
      frameSequence = 6;
      if(currentFrame + 13 > 32) currentFrame = 19;
      image(spriteImagesStudent[currentFrame+13], x + halfWidth, y + 32);    
    }
    
    // Sprite walking left
    else if(!lookingDirection && abs(vx) > 0 && abs(vy) == 0){
      frameSequence = 6;
      if(currentFrame + 22 > 32) currentFrame = 10;
      image(spriteImagesStudent[currentFrame+22], x + halfWidth, y + 32);    
    }
    
    // Sprites jumping right
    else if(lookingDirection && vy < 0){
      frameSequence = 3;
      if(currentFrame + 0 > 32) currentFrame = 32;
      image(spriteImagesStudent[currentFrame+0], x + halfWidth, y + 32);    
    }
    
    // Sprites falling right
    else if(lookingDirection && vy > 0){
      frameSequence = 2;
      if(currentFrame + 3 > 32) currentFrame = 29;
      image(spriteImagesStudent[currentFrame+3], x + halfWidth, y + 32);
    }
    
    // Sprites jumping left
    else if(!lookingDirection && vy < 0){
      frameSequence = 3;
      if(currentFrame + 30 > 32) currentFrame = 2;
      image(spriteImagesStudent[currentFrame+30], x + halfWidth, y + 32);    
    }
    
    // Sprites falling left
    else if(!lookingDirection && vy > 0){
      frameSequence = 2;
      if(currentFrame + 28 > 32) currentFrame = 4;
      image(spriteImagesStudent[currentFrame+28], x + halfWidth, y + 32);
    }
    
    // Sprites idling
    else if(abs(vx) == 0 && abs(vy) ==0){
      frameSequence = 4;
      if(currentFrame + 5 > 32) currentFrame = 27;
      image(spriteImagesStudent[currentFrame+5], x + halfWidth, y + 32);
    }
    
    if(frameHold == 8){
      currentFrame = (currentFrame + 1) % frameSequence;
      frameHold = 0;
    }
    ++frameHold;
  }

  void displayFemaleSprites(){
    // Sprites walking right
    if(lookingDirection && abs(vx) > 0 && abs(vy) == 0){
      frameSequence = 8;
      if(frameRan) currentFrame = 0;
      image(spriteImagesStudent[currentFrame+12], x + halfWidth, y + 32);    
      frameRan = true;
    }
    
    // Sprite walking left
    else if(!lookingDirection && abs(vx) > 0 && abs(vy) == 0){
      frameSequence = 8;
      if(frameRan) currentFrame = 0;
      image(spriteImagesStudent[currentFrame+26], x + halfWidth, y + 32);    
      frameRan = true;
    }
    
    // Sprites jumping right
    else if(lookingDirection && vy < 0){
      frameSequence = 3;
      if(frameRan) currentFrame = 0;
      image(spriteImagesStudent[currentFrame+0], x + halfWidth, y + 32);    
      frameRan = true;
    }
    
    // Sprites falling right
    else if(lookingDirection && vy > 0){
      frameSequence = 3;
      if(frameRan) currentFrame = 0;
      image(spriteImagesStudent[currentFrame+3], x + halfWidth, y + 32);
      frameRan = true;
    }
    
    // Sprites jumping left
    else if(!lookingDirection && vy < 0){
      frameSequence = 3;
      if(frameRan) currentFrame = 0;
      image(spriteImagesStudent[currentFrame+20], x + halfWidth, y + 32);    
      frameRan = true;
    }
    
    // Sprites falling left
    else if(!lookingDirection && vy > 0){
      frameSequence = 3;
      if(frameRan) currentFrame = 0;
      image(spriteImagesStudent[currentFrame+23], x + halfWidth, y + 32);
      frameRan = true;
    }
    
    // Sprites idling
    else if(abs(vx) == 0 && abs(vy) ==0){
      frameSequence = 6;
      if(frameRan) currentFrame = 0;
      image(spriteImagesStudent[currentFrame+6], x + halfWidth, y + 32);
      frameRan = true;
    }
    
    if(frameHold == 6){
      currentFrame = (currentFrame + 1) % frameSequence;
      frameHold = 0;
    }
    ++frameHold;
    frameRan = false;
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
