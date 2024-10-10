class Flashlight{
  
  boolean on;
  
  float x, y, w;
  
  
  // Constructors
  Flashlight(){
    on = false;
    x = mouseX;
    y = mouseY;
    w = 500;
  }
 
  //Functions
  void turnOn(){
    on = true;
  }
  
  void turnOff(){
    on = false;
  }
  
  void movementLogic(){
    x = mouseX;
    y = mouseY;
  }
  
  void display(){
    if(!on){
      background(0);
    }
    else{
      //noFill();
      //strokeWeight(1);
      //stroke(255,75,75);
      movementLogic();
      //circle(x, y, w);
      image(flashlightMask, mouseX, mouseY);
    }
  }
  
  //Accessors
 
}
