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
  
  void drawWindows(int xLineStart, int xLineEnd, int yLineStart, int yLineEnd){
    fill(DARK_BLUE);
    for(int i = yLineStart; i < yLineEnd; i += 50){
      for(int j = xLineStart; j <= xLineEnd; j += 45){
        square(x+j, i, 25);
      }
    }
  }
  
  void buildings(){
    fill(DARK_GREY);
    rect(x,175,200,500);
    fill(DARK_BLUE);
    drawWindows(20, 180, 200, 650);
    
    fill(DARK_GREY);
    rect(x+200,325,200,350);
    drawWindows(220, 380, 350, 650);
    
    fill(DARK_GREY);
    rect(x-200,275,200,400);
    drawWindows(-170, -10, 300, 650);
    
    fill(DARK_GREY);
    rect(x-350,100,150,600);
    drawWindows(-330, -200, 120, 650);
    
    fill(DARK_GREY);
    rect(x-550,270,200,600);
    drawWindows(-520, -360, 300, 650);
    
    fill(DARK_GREY);
    rect(x+550,250,200,600);
    drawWindows(570, 730, 270, 650);
  }
  
  void display(){
    if(directionToFollow.directionLeft == true) x -= (directionToFollow.vx * 0.3);
    if(directionToFollow.directionRight == true) x -= (directionToFollow.vx * 0.3);
    checkVisibility();
    //image(groundTile,x,y);
    buildings();
  }
}
