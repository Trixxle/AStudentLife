class Button{
  boolean pressed = false;
  float x, y, w, h, halfWidth, halfHeight;
  String name;
  color buttonColor;
  
  // Constructor
  Button(float newX, float newY, float newW, float newH, String newName, color newColor){
    x = newX;
    y = newY;
    w = newW;
    h = newH;
    halfWidth = w/2;
    halfHeight = h/2;
    name = newName;
    buttonColor = newColor;
  }
  
  // Misc functions
  
  void buttonPressed(int cursorX, int cursorY){
    print("\n" + cursorX + " " + cursorY);
    if(cursorX >= x && cursorX <= x + w && cursorY >= y && cursorY <= y + h){
      pressed = true;
    }
  }
  
  void display(){
    stroke(0);
    fill(buttonColor);
    rect(x,y,w,h);
    fill(255,5,5);
    textFont(dayDream);
    text(name, x + halfWidth - name.length() * 9.5, y + halfHeight + 10);
  }
}
