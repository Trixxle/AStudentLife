class Environment{
  
  float x, y;
  
  Student directionToFollow;
  
  // Constructor
  Environment(Student newStudent){
    student = newStudent;
    x = 750;
    y = 400;
  }
  
  // Functions
  
  void display(){
    if(student.directionLeft == true) x -= (student.vx * 0.5);
    if(student.directionRight == true) x -= (student.vx * 0.5);
    
    //Sky
    background(PURPLE_NIGHT);
    
    // Moon

    // Scenery
    for(Scenery scene : sceneryTiles){
      scene.display();
    }
    
    // Ground
    for(Ground tile : groundTiles){
      tile.display();
    }
  }
}
