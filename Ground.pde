class Ground{
  float x, y, halfHeight, halfWidth;
  Student directionToFollow;
  
  // Constructor
  Ground(float newX, Student newStudent){
    directionToFollow = newStudent;
    x = newX;
    y = 800-62.5;
    halfWidth = x/2;
    halfHeight = y/2;
  }
  
  Ground(Student newStudent){
    directionToFollow = newStudent;
    x = 750;
    y = 800-62.5;
    halfWidth = x/2;
    halfHeight = y/2;
  }
  
  void checkVisibility(){
    if(x-750 > 1500){
      x = -750;
    }
    if(x+750 < 0){
      x = 2250;
    }
  }
  
  
  void display(){
    if(directionToFollow.directionLeft == true) x -= directionToFollow.vx;
    if(directionToFollow.directionRight == true) x -= directionToFollow.vx;
    //if(x-750 > 0 && !spawnLock){
    //  requestSpawnL = true;
    //  spawnLock = true;
    //}
    //if(x+750 < 1500 && !spawnLock){
    //  requestSpawnR = true;
    //  spawnLock = true;
    //}
    checkVisibility();
    //if(x-1500 > 1500) endL = true;
    //if(x+1500 < 0) endR = true;
    image(groundTile,x,y);
  }
  
}
