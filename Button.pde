class Button{
  boolean pressed = false;
  float x, y, w, h, halfWidth, halfHeight;
  String name;
  
  // Constructor
  Button(float newX, float newY, float newW, float newH, String newName){
    x = newX;
    y = newY;
    w = newW;
    h = newH;
    halfWidth = w/2;
    halfHeight = h/2;
    name = newName;
  }
  
  // Misc functions
  
  void buttonPressed(int cursorX, int cursorY){
    print("\n" + cursorX + " " + cursorY);
    if(cursorX >= x && cursorX <= x + w && cursorY >= y && cursorY <= y + h){
      pressed = true;
    }
  }
  
  void display(){
    noStroke();
    fill(WHITE);
    rect(x,y,w,h);
    fill(255,5,5);
    text(name, x + halfWidth - name.length() * 5, y + halfHeight + 5);
  }
}
