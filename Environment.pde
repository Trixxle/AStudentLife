class Environment{
  
  float x, y, halfWidth, halfHeight;
  
  Student directionToFollow;
  
  // Constructor
  Environment(Student newStudent){
    directionToFollow = newStudent;
    x = 750;
    y = 737.5;
    halfWidth = x/2;
    halfHeight = y/2;
  }
  
  // Functions
  void edgeCheck(){
  }
  
  void display(){
    if(directionToFollow.directionLeft == true) x -= directionToFollow.vx;
    if(directionToFollow.directionRight == true) x -= directionToFollow.vx;
    for (Iterator<PImage> groundItr = groundTiles.iterator(); groundItr.hasNext();) {
      PImage groundEdgeCheck = groundItr.next();
      
   }
   for(PImage ground : groundTiles){
     image(ground, x, y);
   }
  }
}
