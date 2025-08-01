//parent class is Token
//RESTORES HEALTH FOR PLAYER (WITH SOUND EFFECT)
//IF PLAYER IS FULL HEALTH, THEY CAN STILL COLLECT THE TOKEN, BUT NOTHING WILL HAPPEN
//REMOVED WHEN COLLECTED

class friendlyNeighbor extends Token {
  PImage[] friendlyneighboranimation = new PImage[2];
  
  friendlyNeighbor(String path, PVector pos) {
    super(path, pos);
    
    //load 8 images into the "clockanimation" array
    for (int i = 0; i < friendlyneighboranimation.length; i++) {
      friendlyneighboranimation[i] = loadImage(path + i + ".png");
    }
  }
  
  void update() {
    super.update();
    if (frameCount % 20 == 0) {
      currentImgIndx ++;
    }
    if (currentImgIndx == friendlyneighboranimation.length) {
      currentImgIndx = 0;
    } 
  }
  
  //heal player only if they are not full health
  void pickedup(Player player) {
    healsoundeffect.play(0);
    if (player.health < player.MAX_HEALTH) {
      player.decreaseHealth(-1);
    }
    if (player.health >= player.MAX_HEALTH) {
      player.decreaseHealth(0);
    }
  }
  
  void drawMe(Character player) {
    pushMatrix();
    //moving along with player
    translate( -player.pos.x + dim.x + player.dim.x/2 + pos.x, 
     -player.pos.y + dim.y +player.dim.y/2 + pos.y);
    
    PImage img = friendlyneighboranimation[currentImgIndx];
    image(img, -img.width/2, -img.height/2, dim.x, dim.y);
    popMatrix();
  }
  
}
