class Environment{
  
  float environmentX, environmentY, x, y, halfWidthGround, halfHeightGround;
  Ground groundTiles[] = {new Ground(-750, student), new Ground(750, student), new Ground(2250, student)};
  
  Student directionToFollow;
  
  // Constructor
  Environment(Student newStudent){
    student = newStudent;
    environmentX = 0;
    environmentY = 0;
    x = 750;
    y = 737.5;
    halfWidthGround = x/2;
    halfHeightGround = y/2;
  }
  
  // Functions
  
  void display(){
    if(student.directionLeft == true) x -= student.vx;
    if(student.directionRight == true) y -= student.vx;
    
    // Ground
    for(Ground tile : groundTiles){
      tile.display();
    }
  }
}
