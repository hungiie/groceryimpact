//Duy Hung Tran 
//301467097
//Game 2: GROCERY IMPACT


//this main sketch is for setup() and draw() and swtching between cases

import ddf.minim.*;
Minim minim;
AudioPlayer intromusic;
AudioPlayer music;
AudioPlayer healsoundeffect;

PImage playerImg;
PImage nosyneighborImg;
PImage momImg;

PImage introImg;
PImage winImg;
PImage lose1Img;
PImage lose2Img;
PImage lose3Img;
PImage[] tutorials = new PImage [11];
int tutorialIndx = 0;
boolean callNextSlide;

boolean blocked;
int passable_status = 2;  //Passiable tile is locked

int state;
final int INTRO = 0;      //home screen
final int TUTORIAL = 1;   //tutorials
final int GAMING = 2;     //gameplay
final int WIN = 3;        //winning screen
final int LOSE1 = 4;      //lose from running out of health
final int LOSE2 = 5;      //lose from running out of time
final int LOSE3 = 6;      //lose from colliding with mom

PImage HUDImg;            //HUD bar
int timeleft = 7200;      //2 minutes time limit     
int count = 120;
int grocery_frame_left = 300; //collect 10 grocery tokens to win
int grocery_left = 10; 

PFont font;

float speed = 8;
PVector upForce = new PVector(0, -speed);
PVector downForce = new PVector(0, speed);
PVector leftForce = new PVector(-speed, 0);
PVector rightForce = new PVector(speed, 0);
boolean up, down, left, right;

void setup() {
  size(1000, 600);
  frameRate(60);
  
  state = INTRO;
  
  font = loadFont("data/Arial-BoldMT-48.vlw");
  
  minim = new Minim (this); 
  intromusic = minim.loadFile("data/intromusic.mp3");
  music = minim.loadFile("data/music.mp3");
  healsoundeffect = minim.loadFile("data/heal.wav");
  
  //intromusic.loop();
  
  //SET UP SCREENS
  HUDImg = loadImage("data/HUD.png");
  introImg = loadImage("data/screen/intro.png");
  winImg = loadImage("data/screen/win.png");
  lose1Img = loadImage("data/screen/lose1.png");
  lose2Img = loadImage("data/screen/lose2.png");
  lose3Img = loadImage("data/screen/lose3.png");
  for (int i = 0; i < tutorials.length; i++) {
    tutorials[i] = loadImage("data/screen/tutorials" + i + ".png");
  }
  
  //SET UP TILES
  
  //set up impassible and grass tile
  for (int i = 0; i < map.length; i++) { 
   for (int j = 0; j < map[i].length; j++) {

    //if we are not on the edge of the map
    if (i != 0 && j !=0 && i != map.length - 1 && j != map[i].length - 1) {
        
     //randomly decide to place block or grass, 1/7 chance of a block
     //the position [1][1] cannot be a block since that is where player starts
     //the top left [63][127] cannot be a block since that is where the "friend" token is
     
      if (random(0, 7) < 1 && i != 1 && j !=1 && i != 126 && j != 1) {
        map[i][j] = 1;
        blocked = true;
      }
      else {
        map[i][j] = 0;
        blocked = false;
      }
    }
    
    //on edge of map are the block tiles
    else {
      map[i][j] = 1;
      blocked = true;
    }
    String tilespath = "data/tiles/tiles" + map[i][j] + ".png";
    tiles.add(new Tile(tilespath, new PVector(j * tileSize, i * tileSize), blocked));
   }
  }
  
  //set up passable tiles
  String passablepath = "data/tiles/tiles2.png";
  for (int i = 0; i < map.length; i++) { 
    for (int j = 0; j < map[i].length; j++) {
      if (i != 0 && j !=0 && i != map.length - 1 && j != map[i].length - 1 && i != 1 && j !=1) {
        if(map[i][j] == 0 && random(0, 10) < 1) {
          blocked = true;
          tiles.add(new Passable(passablepath, new PVector(j * tileSize, i * tileSize), true));
        }
      }
    }
  } 
  
  //SET UP PLAYER
  playerImg = loadImage("player.png");
  for (int i = 0; i< tiles.size(); i++) { 
    Tile startTile = tiles.get(i);
    if (startTile.block==false) {
      player = new Player(playerImg, new PVector(startTile.pos.x, startTile.pos.y));
      break;
    }
  }
  
  
  //SET UP TOKENS
  //set up 1 friends at the top right corner
  String friendpath = ("data/tokens/friends/friends");
  tokens.add(new Friend(friendpath, new PVector(126*tileSize, 1*tileSize)));
      
      
  for (int i = 0; i < tiles.size(); i++) {
    Tile emptyTile = tiles.get(i);
    if (emptyTile.block == false && random(0,10) < 1) {
      
      //set up 20 groceries
      if (random(0,6) < 1) {
        for (int k = 0; k < 20; k++) {
          String grocerypath = ("data/tokens/groceries/grocery");
          tokens.add(new Grocery(grocerypath, new PVector(emptyTile.pos.x, emptyTile.pos.y)));
        }
      }
      
      ////set up 10 big groceries
      //if (random(0,10) < 1) {
      //  for (int k = 0; k < 10; k++) {
      //    String biggrocerypath = ("data/tokens/groceries/biggrocery");
      //    tokens.add(new BigGrocery(biggrocerypath, new PVector(emptyTile.pos.x, emptyTile.pos.y)));
      //  }
      //}
      
      //set up 5 time buff
      if (random(0,6) < 1) {
        for (int k = 0; k < 5; k++) {
          String clockpath = ("data/tokens/clock/clock");
          tokens.add(new Clock(clockpath, new PVector(emptyTile.pos.x, emptyTile.pos.y)));
        }
      }
      
      //set up 10 friendly neighbors
      if (random(0,6) < 1) {
        for (int k = 0; k < 10; k++) {
          String friendlyneighborpath = ("data/tokens/friendlyneighbor/friendlyneighbor");
          tokens.add(new friendlyNeighbor(friendlyneighborpath, new PVector(emptyTile.pos.x, emptyTile.pos.y)));
        }
      }
    }
  }
  
  //SET UP ENEMIES
  //set up 1 mom 
  momImg = loadImage("data/enemies/mom.png");
  enemies.add(new Mom(momImg, new PVector(width, height), new PVector(3,3)));
  
  //set up 20 nosy neighbors
  nosyneighborImg = loadImage("data/enemies/nosyNeighbor.png");
  for (int i = 0; i < tiles.size(); i++) {
    Tile emptyTile = tiles.get(i);
    if (emptyTile.block == false && random(0,10) < 1) {
      if (random(0,3) < 1) {
        for (int k = 0; k < 20; k++) {
          enemies.add(new nosyNeighbor(nosyneighborImg, new PVector(emptyTile.pos.x, emptyTile.pos.y), new PVector(random(-5,5), 0)));
        }
      }
    }
  }
}

void draw() {
  background(143,160,137);
  
  switch (state) {
    case INTRO:
    intromusic.play();
    image(introImg,0,0,width,height);
    if (mousePressed && chooseGaming(mouseX, mouseY)) state = GAMING;
    if (mousePressed && chooseTuto(mouseX, mouseY)) state = TUTORIAL;
    break;
    
    case TUTORIAL:
    music.loop();
    tutorial();
    break;
    
    case GAMING:
    intromusic.pause();
    music.loop();
    gameplay();
    break;
    
    case WIN:
    music.loop();
    image(winImg,0,0,width,height);
    break;
    
    case LOSE1:
    image(lose1Img, 0,0,width,height);
    break;
    
    case LOSE2:
    image(lose2Img, 0,0,width,height);
    break;
    
    case LOSE3:
    image(lose3Img, 0,0,width,height);
    break;
  }
}
