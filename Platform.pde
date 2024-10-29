class Platform{
  float w,h,x,y;
  String typeof;
  float halfWidth, halfHeight;
  color fillColor;
  Student directionToFollow;
  
  // Constructors
  Platform(float newX, float newY, float newW, float newH, String newTypeof, Student newStudent){
    w = newW;
    h = newH;
    x = newX;
    y = newY;
    fillColor = color(LIGHT_GREY);
    typeof = newTypeof;
    directionToFollow = newStudent;
    
    halfWidth = w/2;
    halfHeight = h/2;
  }
  
  void display(){
    if(directionToFollow.directionLeft == true) x -= directionToFollow.vx;
    if(directionToFollow.directionRight == true) x -= directionToFollow.vx;
    noStroke();
    fill(fillColor);
    rect(x,y,w,h);
    image(platformImage, x + halfWidth, y + halfHeight);
  }
}
