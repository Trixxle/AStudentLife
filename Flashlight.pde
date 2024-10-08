class Flashlight{
  boolean on = false;
  PVector position = new PVector();
  
  
  // Constructors
  Flashlight(){
    position.x = mouseX;
    position.y = mouseY;
  }
 
  //Functions
  void turnOn(){
    on = true;
  }
  
  void turnOff(){
    on = false;
  }
  
  void display(){
    if(!on) return;
    else{
      
    }
  }
  
  //Accessors
 
}
