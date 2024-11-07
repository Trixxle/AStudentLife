import java.util.Iterator;
import java.util.ListIterator;
import processing.sound.*;

/*
PROGRAM REQUIREMENT EXPLANATION:

The used graphics are consistent in style. Own look and feel / design - The background, ground, buildings,
  platforms are all of my own design.
  
The virtual world contains automatic movement - The responsibilities (enemies) follow the player using my own algorithm.

The assignment contains own code (Student can explain all details) - 0 code was directly copy pasted from the internet,
  although some parts were done alongside a tutorial.
  
The “Creatures” and “player” (1st person is allowed) are objects of a class. - All the responsibilities (enemies) and
   the player are classes.

The virtual world is interactive. You can move around and at least one other kind of interaction is possible. - 
  You can move to the right to the left and up. You can also jump on top of platforms and jump from platform to platform.
  
At least two of the following inputs are used in the interaction: Mouse, Keyboard, Camera, Sound. - You move with
  keyboard input and you use your mouse to point the flashlight.
  
An Array(list) is used to store multiple (at least 10) creatures or other objects. - There is virtually an unlimited
  number of enemies possible that are all stored in an arraylist. The longer you survive you the more enemies
  there will be, and if you survive long enough thus number can be far above 100;
  
By the use of an API, internet data influences the virtual world in some way. - I used a weather API and depending
  on the current weather in Enschede the player will either be a female or a male.
  
Apart from the library for the API another library is used. - Apart from the API I used the sound library to play 
  a theme while you play and to play a sound effect whenever the player jumps.
*/

SoundFile mainSong;
SoundFile jumpSound;

PFont dayDream;

// Colors for quick color usage
color LIGHT_GREY = color(50,50,50);
color DARK_GREY = color(20,20,20);
color BRICK_BROWN = color(67,51,40);
color WHITE = color(255,255,255);
color DARK_BLUE = color(39,73,95);
color PURPLE_NIGHT = color(22,12,41);
color MOON_COLOR = color(255, 228, 173);
color RED = color(255,0,0);
color YOU_LOST_RED = color(190, 30, 45);

// Global world variables
PImage flashlightMask;
PImage groundTile;
PImage platformImage;
PImage mainMenu;
PImage instructionsImage;
PImage youLost;
PImage youWon;

PImage spriteImagesStudent[];

String instructionsText = "You are a student, which means, of course, that you hate responsibilities!\nYou must run away from them and survive! Use W A S D to move around the infinite world.\nHold your left mouse button " +
                          "to turn the flashlight on and to be able to see. Your flashlight is also a weapon!\nPoint it at responsibilities to kill them. The closer a responsibility is to the center of the\nflashlight the more damage" + 
                          " it will receive! But be careful! Your flashlight has a battery that drains\nwhile you use it, and it degrades over time, so be VERY resourceful with it. Killing responsibilities will\nadd more" + 
                          " battery life, but the more responsibilities there are, the less battery each one gives.";

float GRAVITY = 0.3;
float FRICTION = 0.96;
float BOUNCE = -0.7;
float GROUND_LEVEL = 700.00;
float JUMP_SPEED = -10;

int frames;
int monstersAmount = 0;
int playerScore = 0;
int previousScore = 0;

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
boolean pause = false;
boolean gameWon = false;

float timeWhenLocked = 0;
float spawnTime = 0;
float monsterSpawnRate = 501;

WorldSounds worldSounds = new WorldSounds();
Student student = new Student(worldSounds);
ArrayList<Monster> monsters = new ArrayList<Monster>();
ArrayList<Button> buttons = new ArrayList<Button>();
Flashlight flashlight = new Flashlight();
Ground groundTiles[] = {new Ground(-750, student), new Ground(750, student)};
Scenery sceneryTiles[] = {new Scenery(-750, student), new Scenery(750, student)};
Environment environment = new Environment(student);
Weather weather;

ArrayList<Platform> platforms = new ArrayList<Platform>();

void setup(){  
  mainSong = new SoundFile(this, "mainSong.wav");
  jumpSound = new SoundFile(this, "jump.wav");
  worldSounds.playMainSong();
  
  dayDream = createFont("Daydream.ttf", 24);
  
  youWon = loadImage("youWon.png");
  flashlightMask = loadImage("FlashlightMask.png");
  groundTile = loadImage("ground.png");
  instructionsImage = loadImage("instructions.png");
  youLost = loadImage("youLost.png");
 
  imageMode(CENTER);
  size(1500,800);
  textSize(24);
  
  weather = new Weather("https://weerlive.nl/api/weerlive_api_v2.php?key=c10ebe3ca6&locatie=Enschede");
    
  spawnPlatforms();
  
  student.setGender(weather.weatherState);
  
  platformImage = loadImage("platform.png");
  
  mainMenu = loadImage("mainMenu.png");
  
  frames = student.gender ? 34 : 33;
  
  spriteImagesStudent = new PImage[frames];
   
  if(!student.gender){ // male
    for(int i = 0; i < frames; ++i){
    spriteImagesStudent[i] = loadImage("Individual Sprites/student"+nf(i,2)+".png");
    spriteImagesStudent[i].resize(135,100);
    }
  }
  else{ // Female
    for(int i = 0; i < frames; ++i){
    spriteImagesStudent[i] = loadImage("Individual Sprites Female/student"+nf(i,2)+".png");
    spriteImagesStudent[i].resize(145,100);
    }
  }
}

void draw(){
  
  // GAME OVER
  if(gameOver){
    if(buttons.size() < 2){
      buttons.add(new Button(390, 485, 277, 90, "Restart", YOU_LOST_RED));
      buttons.add(new Button(833, 485, 277, 90, "Quit", YOU_LOST_RED));
    }
    
    image(youLost, 750, 400);
    
    textFont(dayDream);
    fill(MOON_COLOR);
    text(previousScore, 880, height/2 + 8);
    for(Button button : buttons){
      if(button.name == "Restart" && button.pressed){
        resetGame();
        gameOver = false;
      }
      if(button.name == "Quit" && button.pressed) {
        exit();
      }
    }
    if(!gameOver) buttons.clear();
  }
  
  // GAME WON
  if(gameWon){
    if(buttons.size() < 1) buttons.add(new Button(298,485,904,90, "Accept and live a nice life", PURPLE_NIGHT));
    image(youWon, 750, 400);
    if(buttons.get(0).name == "Accept and live a nice life" && buttons.get(0).pressed) exit();
  }
  
  // FIRST TIME START MENU
  if(firstGame){
    if(buttons.size() < 2){
      buttons.add(new Button(390, 485, 277, 90, "Start", PURPLE_NIGHT));
      buttons.add(new Button(833, 485, 277, 90, "Instructions", PURPLE_NIGHT));
    }
    image(mainMenu, 750, 400);

    for(Button button : buttons){
      if(button.name == "Start" && button.pressed){
        firstGame = false;
      }
      if(button.name == "Instructions" && button.pressed) {
        instructions = true;
        firstGame = false;
      }
    }
    if(!firstGame) buttons.clear();
  }
  
  // INSTRUCTIONS
  if(instructions){
    if(buttons.size() < 1) buttons.add(new Button(612,646,277,90, "Start", PURPLE_NIGHT));
    image(instructionsImage, 750, 400);
    
    if(buttons.get(0).name == "Start" && buttons.get(0).pressed) instructions = false;
    if(!instructions) buttons.clear();
  }
  
  // MAIN GAME
  else if(!firstGame && !instructions && !gameOver && !gameWon){
    if(student.directionLeft == true) GLOBAL_WORLD_COORDINATE -= student.vx;
    if(student.directionRight == true) GLOBAL_WORLD_COORDINATE -= student.vx;
      
    if(spawnTime % monsterSpawnRate == 0 && !timeLock && spawnTime != 0){
      timeLock = true;
      timeWhenLocked = spawnTime;
      monsters.add(new Monster(student, flashlight));
      ++monstersAmount;
    }
    
    if(spawnTime == timeWhenLocked + 1 || (timeWhenLocked == 59 && spawnTime == 0)) timeLock = false;
  
    environment.display();
  
    for(Platform platform : platforms){
      platform.display();
    }
    
    for(Monster monster : monsters){
      monster.collisionSide = platformCollision(monster, closestPlatform(monster, platforms));
      monster.display();
    }
    
    student.display();
  
    student.collisionSide = platformCollision(student, closestPlatform(student, platforms));

    // GAME OVER
    if(student.isHealthEmpty() && playerScore >= 100){
      previousScore = playerScore;
      gameOver();
    }
  
    // GAME WON
    if(student.isHealthEmpty() && playerScore < 100){
      gameWon();
    }
  
    if(MONSTER_IS_ATTACKING) attackingOverlay();
  
    flashlight.display();
  
    //displayPositionData();
    
    displayPlayerHealth();
    displayFlashlightBattery();
  
    displayScore();
  
    // Remove Dead Monsters
    for (Iterator<Monster> monsterItr = monsters.iterator(); monsterItr.hasNext();) {
      Monster monsterDeadCheck = monsterItr.next();
      if(monsterDeadCheck.isDead) {
          monsterItr.remove();
          --monstersAmount;
          playerScore += 100 + (playerScore * 0.1);
          flashlight.addBattery(30 - spawnTime * 0.002);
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
 flashlight.battery = 100;
 GLOBAL_WORLD_COORDINATE = 0;
}

void gameWon(){
  gameWon = true;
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
  fill(MOON_COLOR);
  textFont(dayDream);
  String playerScoreStr = "\nScore: " + playerScore;
  text(playerScoreStr,50,150);
}

void displayPlayerHealth(){
  noStroke();
  fill(255, 0, 0);
  rect(50,50,student.getHealth()*2,25);
}

void displayFlashlightBattery(){
  noStroke();
  fill(0,255,0);
  rect(50,100,flashlight.battery*2,25);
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
  if(mouseButton == LEFT) {
    if(!flashlight.isBatteryEmpty()) flashlight.turnOn();
    if(!buttons.isEmpty()){
      for(Button button : buttons){
        button.buttonPressed(mouseX, mouseY);
      }
    }
  }
}

void mouseReleased() {
  if(mouseButton == LEFT && !flashlight.isBatteryEmpty()) flashlight.turnOff();
}
