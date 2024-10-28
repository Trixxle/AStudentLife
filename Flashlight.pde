class Flashlight{
  
  boolean on;
  
  
  float x, y, w, opacity, battery;
  
  
  // Constructors
  Flashlight(){
    on = false;
    x = mouseX;
    y = mouseY;
    w = 500;
    opacity = 255;
    battery = 100;
  }
 
  //Functions
  void turnOn(){
    on = true;
  }
  
  void turnOff(){
    on = false;
  }
  
  boolean isBatteryEmpty(){
    if(battery <= 0) return true;
    else return false;
  }
  
  boolean isBatteryFull(){
    if(battery >= 100) return true;
    else return false;
  }
  
  void removeBattery(float batteryToRemove){
    if(!isBatteryEmpty()) battery -= batteryToRemove;
  }
  
  void addBattery(float batteryToAdd){
    if(battery + batteryToAdd > 100) battery = 100;
    else battery += batteryToAdd;
  }
  
  void movementLogic(){
    x = constrain(mouseX,0,width);
    y = constrain(mouseY,0,height);
  }
  
  void display(){
    if(!on){
      fill(0, opacity);
      noStroke();
      image(flashlightMask, x, y);
      rect(0,0,width,height);
      if(opacity < 255) opacity += (255 - opacity) * 0.15;
      if(opacity > 254) opacity = 255;
    }
    else if(!isBatteryEmpty()){
      fill(0, opacity);
      movementLogic();
      noStroke();
      image(flashlightMask, x, y);
      rect(0,0,width,height);
      if(opacity > 0) opacity -= opacity*0.3;
      if(opacity < 1) opacity = 0;
      removeBattery(0.1);
    }
    else turnOff();
  } 
}
