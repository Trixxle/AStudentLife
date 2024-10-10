class Ground{
  float x, y, halfHeight, halfWidth;
  boolean endL, endR, requestSpawnR, requestSpawnL, isVisible, spawnLock;
  Student directionToFollow;
  
  // Constructor
  Ground(float newX, Student newStudent){
    directionToFollow = newStudent;
    x = newX;
    y = 800-62.5;
    halfWidth = x/2;
    halfHeight = y/2;
    endL = false;
    endR = false;
    requestSpawnL = false;
    requestSpawnR = false;
    isVisible = true;
    spawnLock = false;
  }
  
  Ground(Student newStudent){
    directionToFollow = newStudent;
    x = 750;
    y = 800-62.5;
    halfWidth = x/2;
    halfHeight = y/2;
    endL = false;
    endR = false;
    requestSpawnL = false;
    requestSpawnR = false;
    isVisible = true;
    spawnLock = false;
  }
  
  void checkVisibility(){
    if(x-750 > 1500 || x+750 < 0) isVisible = false;
  }
  
  
  void display(){
    if(directionToFollow.directionLeft == true) x -= directionToFollow.vx;
    if(directionToFollow.directionRight == true) x -= directionToFollow.vx;
    if(x-750 > 0 && !spawnLock){
      requestSpawnL = true;
      spawnLock = true;
    }
    if(x+750 < 1500 && !spawnLock){
      requestSpawnR = true;
      spawnLock = true;
    }
    checkVisibility();
    //if(x-1500 > 1500) endL = true;
    //if(x+1500 < 0) endR = true;
    image(groundTile,x,y);
  }
  
}
