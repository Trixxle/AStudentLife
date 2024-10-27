import java.util.Iterator;
import java.util.ListIterator;

// Colors for quick color usage

color LIGHT_GREY = color(50,50,50);
color DARK_GREY = color(20,20,20);
color BRICK_BROWN = color(67,51,40);
color WHITE = color(255,255,255);
color DARK_BLUE = color(39,73,95);
color PURPLE_NIGHT = color(22,12,41);
color MOON_COLOR = color(255, 228, 173);
color RED = color(255,0,0);

// Global world variables
PImage flashlightMask;
PImage groundTile;
PImage sceneryTile;

float GRAVITY = 0.3;
float FRICTION = 0.96;
float BOUNCE = -0.7;
float GROUND_LEVEL = 700.00;
float JUMP_SPEED = -10;
int frames = 24;
int monstersAmount = 0;
int playerScore = 0;

float GLOBAL_WORLD_COORDINATE = 0;
boolean MONSTER_IS_ATTACKING = false;
  
boolean left = false;
boolean right = false;
boolean up = false;
boolean down = false;
boolean space = false;
boolean mouse = false;
boolean GLOBAL_WALL = false;
boolean restartGame = false;
boolean gameOver = false;
boolean firstGame = true;
boolean instructions = false;

boolean timeLock = false;
float timeWhenLocked = 0;
float spawnTime = 0;
float monsterSpawnRate = 501;

Student student = new Student();
ArrayList<Monster> monsters = new ArrayList<Monster>();
Flashlight flashlight = new Flashlight();
Ground groundTiles[] = {new Ground(-750, student), new Ground(750, student)};
Scenery sceneryTiles[] = {new Scenery(-750, student), new Scenery(750, student)};
Environment environment = new Environment(student);
Weather weather;

//ArrayList<Ground> groundTiles = new ArrayList<Ground>();

//Iterator<Monster> monsterItr = monsters.iterator();

// Platforms
//Platform[] platforms = {new Platform(360, 550, 200, 25, "safe", student), new Platform(940, 550, 200, 25, "safe", student), new Platform(650, 450, 200, 25, "safe", student), new Platform(360, 350, 200, 25, "safe", student),
//new Platform(940, 350, 200, 25, "safe", student), new Platform(1230, 550, 200, 25, "safe", student), new Platform(1810, 550, 200, 25, "safe", student), new Platform(1520, 450, 200, 25, "safe", student)};

ArrayList<Platform> platforms = new ArrayList<Platform>();

void setup(){
  //frameRate(90);
  flashlightMask = loadImage("FlashlightMask.png");
  groundTile = loadImage("ground.png");
  sceneryTile = loadImage("scenery.png");
  //groundTiles.add(new Ground(750, student));
  //groundTiles.add(new Ground(2250, student));
 
  imageMode(CENTER);
  size(1500,800);
  textSize(24);
  
  weather = new Weather("https://weerlive.nl/api/weerlive_api_v2.php?key=c10ebe3ca6&locatie=Enschede");
    
  //platforms.add(new Platform(360, 550, 200, 25, "safe", student));
  spawnPlatforms();
  
  student.setGender(weather.weatherState);
  
  //spriteImages = new PImage[frames];
  //for(int i = 0; i < frames; ++i){
  //spriteImages[i] = loadImage("student"+nf(i+1,4)+".png");
  //}
}

void draw(){
  if(gameOver){
    background(0);
    fill(WHITE);
    text("You lost you silly billy! Press R to restart or escape to quit!", 400, height/2);
  }
  if(firstGame){
    background(0);
    fill(WHITE);
    text("Welcome to A Student Life! Press P to start!", 500, height/2);
    Button startButton = new Button(500,500,200,50, "Start");
    Button instructionButton = new Button(800, 500, 200, 50, "Instructions");
    startButton.display();
    instructionButton.display();
  }
  else if(!gameOver){
    if(student.directionLeft == true) GLOBAL_WORLD_COORDINATE -= student.vx;
    if(student.directionRight == true) GLOBAL_WORLD_COORDINATE -= student.vx;
      
    if(spawnTime % monsterSpawnRate == 0 && !timeLock && spawnTime != 0){
      timeLock = true;
      timeWhenLocked = spawnTime;
      monsters.add(new Monster(student, flashlight));
      ++monstersAmount;
    }
    
    if(spawnTime == timeWhenLocked + 1 || (timeWhenLocked == 59 && spawnTime == 0)) timeLock = false;
  
    student.debugging = true;
    for(Monster monster : monsters){
      monster.debugging = true;
    }
      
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
    if(student.isHealthEmpty()){ //&& playerScore > 400){
      gameOver();
    }
  
    // GAME WON
    if(student.isHealthEmpty() && playerScore <= 400){
    
    }
  
    if(MONSTER_IS_ATTACKING) attackingOverlay();
  
    flashlight.display();
  
    displayPositionData();
    
    displayPlayerHealth();
  
    displayScore();
  
    // Remove Dead Monsters
    for (Iterator<Monster> monsterItr = monsters.iterator(); monsterItr.hasNext();) {
      Monster monsterDeadCheck = monsterItr.next();
      if(monsterDeadCheck.isDead) {
          monsterItr.remove();
          --monstersAmount;
          playerScore += 100 + (playerScore * 0.1);
          MONSTER_IS_ATTACKING = false;
      }
    }
  
    ++spawnTime;
    if(spawnTime % 1002 == 0 && monsterSpawnRate >= 50) monsterSpawnRate -= 50;
  }
} //<>//

void resetGame(){
 playerScore = 0;
 monstersAmount = 0;
 timeLock = false;
 timeWhenLocked = 0;
 spawnTime = 0;
 monsterSpawnRate = 501;
 student.x = 50;
 student.y = GROUND_LEVEL;
 student.health = 100.00;
 platforms.clear();
 monsters.clear();
 spawnPlatforms();
 MONSTER_IS_ATTACKING = false;
 gameOver = false;
}

void gameOver(){
  gameOver = true;
}

void attackingOverlay(){
  noStroke();
  fill(RED, 100);
  rect(0,0,width, height);
}

void spawnPlatforms(){
  for(float yLevel = 0; yLevel < 3; ++yLevel){
    for(float xLevel = -100000; xLevel < 100000; xLevel += 290 + (int)(random(0, 2) * 290)){
      platforms.add(new Platform(xLevel, 550 - 150 * yLevel, 200, 25, "safe", student));
    }
  }
}

void displayScore(){
  fill(WHITE);
  String playerScoreStr = "\nScore: " + playerScore;
  text(playerScoreStr,50,100);
}

void displayPlayerHealth(){
  noStroke();
  fill(255, 0, 0);
  rect(50,50,student.getHealth()*2,25);
}

void displayPositionData(){
  fill(WHITE);
  String s = "\nvx: "+student.vx+" vy: "+student.vy + "\ncollisionSide: "+student.collisionSide;
  String s2 = "\nHealth: " + student.getHealth() + "\nMonsters: " + monstersAmount + "  Seconds: " + second();
  String direction = "\nLeft: " + student.directionLeft + "\nRight: " + student.directionRight;
  String global_coord = "\nGlobal world coordinate: " + GLOBAL_WORLD_COORDINATE;
  String spawnTimeStr = "\nSpawn time: " + spawnTime;
  String spawnRateStr = "\nSpawn rate: " + monsterSpawnRate;
  String closestPlatformToStudent = "\nClosest platform to student distance: " + student.closestPlatformDistance;
  String playerGender = "\nGender = " + student.gender;
  text(s, 50, 120);
  text(s2, 50, 200);
  text(direction, 50, 250);
  text(global_coord, 50, 300);
  text(spawnTimeStr, 50, 350);
  text(spawnRateStr, 50, 400);
  text(closestPlatformToStudent, 50, 450);
  text(playerGender, 50, 500);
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
    case 82: // R
      if(gameOver) resetGame();
      break;
    case 80: // P
      if(firstGame) firstGame = false;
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
