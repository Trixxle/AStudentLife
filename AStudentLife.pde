import java.util.Iterator;
import java.util.ListIterator;

// Colors for quick color usage

// Global world variables
PImage flashlightMask;
PImage groundTile;

float GRAVITY = 0.3;
float FRICTION = 0.96;
float BOUNCE = -0.7;
float GROUND_LEVEL = 700.00;
float JUMP_SPEED = -10;
int frames = 24;
int monstersAmount = 0;

boolean timeLock = false;
int timeWhenLocked = 0;
  
boolean left = false;
boolean right = false;
boolean up = false;
boolean down = false;
boolean space = false;
boolean mouse = false;

int spawnTime = 0;
int monsterSpawnRate = 80;

Student student = new Student();
ArrayList<Monster> monsters = new ArrayList<Monster>();
Flashlight flashlight = new Flashlight();
Environment environment = new Environment(student);
ArrayList<Ground> groundTiles = new ArrayList<Ground>();

//Iterator<Monster> monsterItr = monsters.iterator();

// Platforms
Platform[] platforms = {new Platform(360, 550, 200, 25, "safe", student), new Platform(940, 550, 200, 25, "safe", student), new Platform(650, 450, 200, 25, "safe", student), new Platform(360, 350, 200, 25, "safe", student),
new Platform(940, 350, 200, 25, "safe", student), new Platform(1230, 550, 200, 25, "safe", student), new Platform(1810, 550, 200, 25, "safe", student), new Platform(1520, 450, 200, 25, "safe", student)};

void setup(){
  //frameRate(90);
  flashlightMask = loadImage("FlashlightMask.png");
  groundTile = loadImage("ground.png");
  groundTiles.add(new Ground(student));
 
  imageMode(CENTER);
  size(1500,800);
  textSize(24);
  
  //spriteImages = new PImage[frames];
  //for(int i = 0; i < frames; ++i){
  //spriteImages[i] = loadImage("student"+nf(i+1,4)+".png");
  //}
}

void draw(){
  if(spawnTime % monsterSpawnRate == 0 && !timeLock && spawnTime != 0){
    timeLock = true;
    timeWhenLocked = spawnTime;
    //monsters[monstersAmount] = new Monster(student);
    monsters.add(new Monster(student, flashlight));
    ++monstersAmount;
  }
  
  ++spawnTime;
  
  if(spawnTime == timeWhenLocked + 1 || (timeWhenLocked == 59 && spawnTime == 0)) timeLock = false;
  
  student.debugging = true;
  for(Monster monster : monsters){
    monster.debugging = true;
  }
    
  background(0);
  
  environment.display();
  
  student.display();
 
  for(Monster monster : monsters){
    monster.collisionSide = platformCollision(monster, closestPlatform(monster, platforms));
    monster.display();
  }
  
  for(Platform platform : platforms){
    platform.display();
  }
  
  student.collisionSide = platformCollision(student, closestPlatform(student, platforms));

  // GAME OVER
  if(student.isHealthEmpty()){
    exit();
  }
        
  flashlight.display();
  
  displayPositionData();
    
  displayPlayerHealth();
  
  // Remove Dead Monsters
  for (Iterator<Monster> monsterItr = monsters.iterator(); monsterItr.hasNext();) {
    Monster monsterDeadCheck = monsterItr.next();
    if(monsterDeadCheck.isDead) {
        monsterItr.remove();
        --monstersAmount;
    }
  }
  monsterSpawnRate *= 1.005; //<>//
}

void displayPlayerHealth(){
  noStroke();
  fill(255, 0, 0);
  rect(50,50,student.getHealth()*2,25);
}

void displayPositionData(){
  fill(255, 255, 255);
  String s = "\nvx: "+student.vx+" vy: "+student.vy + "\ncollisionSide: "+student.collisionSide;
  String s2 = "\nHealth: " + student.getHealth() + "\nMonsters: " + monstersAmount + "  Seconds: " + second();
  String direction = "\nLeft: " + student.directionLeft + "\nRight: " + student.directionRight;
  text(s, 50, 80);
  text(s2, 50, 140);
  text(direction, 50, 200);
}

void keyPressed() {
  switch(keyCode){
    case 65: // Left
    left = true;
      break;
    case 68: // Right
    right = true;
      break;
    case 87: // Up
    up = true;
      break;
    case 83: // down
    down = true;
      break;
    case 32: // Space
    up = true;
      break;
  }
}

void keyReleased() {
  switch(keyCode){
    case 65: // Left
    left = false;
      break;
    case 68: // Right
    right = false;
      break;
    case 87: // Up
    up = false;
      break;
    case 83: // down
    down = false;
      break;
    case 32: // Space
    up = false;
      break;
  }
}

void mousePressed() {
  if(mouseButton == LEFT) flashlight.turnOn();
}

void mouseReleased() {
  if(mouseButton == LEFT) flashlight.turnOff();
}
