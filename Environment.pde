class Environment{
  
  float environmentX, environmentY, x, y, halfWidthGround, halfHeightGround;
  boolean spawnL, spawnR;
  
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
    spawnL = false;
    spawnR = false;
  }
  
  // Functions
  
  void display(){
    if(student.directionLeft == true) x -= student.vx;
    if(student.directionRight == true) y -= student.vx;
    
    // Ground
    //if(groundTiles.isEmpty()) groundTiles.add(new Ground(student));
      
    //ListIterator<Ground> listIterator = groundTiles.listIterator();
    //while (listIterator.hasNext()) {
    //    Ground tile = listIterator.next();
    //    if (tile.x-tile.halfWidth == 200) {
    //        listIterator.add(new Ground(tile.x-750,student));
    //    }
    //}
    
    // Add ground if needed
    if(spawnL){
      groundTiles.add(new Ground(750-1500, student));
      spawnL = false;
    }
    
    // Remove ground tile if it is not visible
    
    //for (Iterator<Ground> tileItr = groundTiles.iterator(); tileItr.hasNext();) {
    //Ground tileToCheck = tileItr.next();
    //if(tileToCheck.requestSpawnL || tileToCheck.requestSpawnR){
    //  if(tileToCheck.requestSpawnL) spawnL = true;
    //  if(tileToCheck.requestSpawnR) spawnR = true;
    //}
    //if(!tileToCheck.isVisible) {  
    //    tileItr.remove();
    //  }
    //}
    
    for(Ground tile : groundTiles){
      tile.display();
    }
  }
}
