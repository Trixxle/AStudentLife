class Scenery{
  float x, y;
  Student directionToFollow;
  
  // Constructor
  Scenery(float newX, Student newStudent){
    directionToFollow = newStudent;
    x = newX;
    y = 400;
  }
  
  void checkVisibility(){
    if(x-750 >= 1500){
      float previous = 999999;
      float distance = 0;
      int index = 0;
      int closest = 0;
      for(Scenery tile : sceneryTiles){
        distance = abs(0-tile.x);
        if(distance < previous){
          previous = distance;
          closest = index;
        }
        ++index;
      }
      x = sceneryTiles[closest].x-1498;   
    }
    if(x+750 <= 0){
      float previous = 999999;
      float distance = 0;
      int index = 0;
      int closest = 0;
      for(Scenery tile : sceneryTiles){
        distance = abs(1500-tile.x);
        if(distance < previous){
          previous = distance;
          closest = index;
        }
        ++index;
      }
      x = sceneryTiles[closest].x + 1495;
    }
  }
  
  void buildings(){
    fill(DARK_GREY);
    rect(x,175,200,500);
    rect(x+250,325,200,350);
    fill(DARK_BLUE);
    for(int i = 200; i < 650; i += 50){
      for(int j = 20; j <= 180; j += 45){
        square(x+j, i, 25);
      }
    }
  }
  
  void sky(){
    background(PURPLE_NIGHT);
  }
  
  void display(){
    if(directionToFollow.directionLeft == true) x -= (directionToFollow.vx * 0.3);
    if(directionToFollow.directionRight == true) x -= (directionToFollow.vx * 0.3);
    checkVisibility();
    //image(groundTile,x,y);
    sky();
    buildings();
  }
}
