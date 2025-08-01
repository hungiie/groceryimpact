//parent class is Tile
//LOCKED TILES, BECOME UNLOCKED TIL THE REST OF GAME IF PLAYER MEET "FRIEND"

class Passable extends Tile {
  PImage unlockedImg;
  
  Passable (String path, PVector pos, boolean block) {
    super(path, pos, block);
    block = false;
    unlockedImg = loadImage("data/tiles/tiles3.png");
  }
  
  void update_status(){
    if (passable_status == 2) {
      block = true;
    }
    if (passable_status == 3) {
      block = false;
    }
  }
  
  void drawMe(Character player) {
    if (passable_status == 2) {
      pushMatrix();
      //moving along with player
      translate( -player.pos.x + tileSize + player.dim.x/2 + pos.x, 
       -player.pos.y + tileSize+player.dim.y/2 + pos.y);
  
      image(img, -img.width/2, -img.height/2);
      popMatrix();
    }
    
    if (passable_status == 3) {
      pushMatrix();
      //moving along with player
      translate( -player.pos.x + tileSize + player.dim.x/2 + pos.x, 
       -player.pos.y + tileSize+player.dim.y/2 + pos.y);
  
      image(unlockedImg, -unlockedImg.width/2, -unlockedImg.height/2);
      popMatrix();
    }
  }
}
