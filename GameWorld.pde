//this GameWorld tab is to write methods corresponding for each case (GAMING or TUTORIAL)
//also HUD is drawn in this tab
//created only for organizational purposes

Player player;

ArrayList<Tile> tiles = new ArrayList<Tile>();
ArrayList<nosyNeighbor> enemies = new ArrayList<nosyNeighbor>();
ArrayList <Token> tokens = new ArrayList<Token> ();

int tileSize = 64;
int[][] map = new int[64][128];
int tileStatus = 1;

int collision_cooldown = 0;
int pickup_cooldown = 0;


//for tutorial case
void tutorial(){
  PImage img = tutorials[tutorialIndx];
  image(img, 0, 0, width,height);
  
  if (tutorialIndx == 10) {
    state = GAMING;
  }
}  
  
//for gaming case
void gameplay() {
  if (left) player.move(leftForce);
  if (right) player.move(rightForce);
  if (up) player.move(upForce);
  if (down) player.move(downForce);

  for (int i = 0; i < tiles.size(); i++) {
    Tile t = tiles.get(i);
    t.collision(player);
    if (t.inWindow()) {
      t.update_status();
      t.drawMe(player);
   }
  }
  
  for (int i = 0; i < tokens.size(); i++) {
    Token t = tokens.get(i);
    if (t.inWindow(player)) {
      
      if (t.hitPlayer(player)){
        tokens.remove(t);
        t.pickedup(player);
      }
      
      t.update();
      t.drawMe(player);
    }
  }
  
  for (int i = 0; i < enemies.size(); i ++) {
    nosyNeighbor nn = enemies.get(i);
    if (nn.inWindow(player)) {
      
      //player loses health when collide enemies (with cooldown)
      if (nn.hitCharacter(player)) {
        if (collision_cooldown == 0) {
          nn.collide(player);
          collision_cooldown = 20;
        }
        else {
          collision_cooldown --;
        }
      }
      nn.update();
      nn.drawMe(player);
    }
  }
  
  image(HUDImg, 0, 0);
  drawHUD();
  drawTimeLeft();
  drawGroceriesLeft();
  
  player.update();
  player.drawMe();
  player.drawHealthbar();
}


//HUD

void drawHUD() {
  pushMatrix();
  textFont(font, 25);
  translate(550, height - 50);
  pushStyle();
  fill(0);
  text("Groceries left:", 0, -20);
  text("Time left:", 0, 20);
  popStyle();
  popMatrix();
}

void drawTimeLeft() {
  pushMatrix();
  pushStyle();
  translate(750, height -30);
  fill(0);
  timeleft--;
  count = timeleft/60;
  text(count + "s", 0, 0);
  popStyle();
  popMatrix();
  if (count == 0) {
      state = LOSE2;
  }
}

void drawGroceriesLeft(){
  pushMatrix();
  pushStyle();
  translate(750, height -70);
  fill(0);
  text(grocery_left, 0, 0);
  popStyle();
  popMatrix();
}

boolean chooseGaming(float mX, float mY) {
  boolean clicked = false;
  if (mX > 271 && mX < 271 + 135 && mY > 415 && mY < 415 + 40) {
     clicked = true;
  }
  return clicked;
}

boolean chooseTuto(float mX, float mY) {
  boolean clicked = false;
  if (mX > width - 408 && mX < width - 408 + 135 && mY > 415 && mY < 415 + 40) {
     clicked = true;
  }
  return clicked;
}

void stop(){
  intromusic.close();
  minim.stop();
  super.stop();
}

void keyPressed() {
  if (key == CODED) {
    if (keyCode == LEFT) left = true;
    else if (keyCode == RIGHT) right = true;
    else if (keyCode == UP) up = true;
    else if (keyCode == DOWN) down = true;
  }
}

void keyReleased() {
  if (key == CODED) {
    if (keyCode == LEFT) left = false;
    else if (keyCode == RIGHT) right = false;
    else if (keyCode == UP) up = false;
    else if (keyCode == DOWN) down = false;
  }
}

void mousePressed(){
  tutorialIndx ++;
}
