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
    x = constrain(mouseX,0,width);
    y = constrain(mouseY,0,height);
  }
  
  void display(){
    if(!on){
      background(0);
    }
    else{
      movementLogic();
      image(flashlightMask, x, y);
    }
  } 
}
