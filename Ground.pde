class Ground{
  float x, y;
  Student directionToFollow;
  
  // Constructor
  Ground(float newX, Student newStudent){
    directionToFollow = newStudent;
    x = newX;
    y = 800-62.5;
  }
  
  Ground(Student newStudent){
    directionToFollow = newStudent;
    x = 750;
    y = 800-62.5;

  }
  
  void checkVisibility(){
    if(x-750 > 1500){
      float previous = 999999;
      float distance = 0;
      int index = 0;
      int closest = 0;
      for(Ground tile : groundTiles){
        distance = abs(0-tile.x);
        if(distance < previous){
          previous = distance;
          closest = index;
        }
        ++index;
      }
      x = groundTiles[closest].x-750;   
    }
    if(x+750 < 0){
      float previous = 999999;
      float distance = 0;
      int index = 0;
      int closest = 0;
      for(Ground tile : groundTiles){
        distance = abs(1500-tile.x);
        if(distance < previous){
          previous = distance;
          closest = index;
        }
        ++index;
      }
      x = groundTiles[closest].x + 1500;
    }
  }
  
  
  void display(){
    if(directionToFollow.directionLeft == true) x -= directionToFollow.vx;
    if(directionToFollow.directionRight == true) x -= directionToFollow.vx;
    checkVisibility();
    image(groundTile,x,y);
  }
}
