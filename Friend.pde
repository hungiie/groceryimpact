//parent class is Token
//ACT AS A KEY TO ALLOW PLAYER TO MOVE THROUGH LOCKED BLOCKS PERNAMENTLY
//THERE IS ONLY 1 FRIEND IN THE WHOLE MAP (TOP RIGHT CORNER)
//REMOVED WHEN COLLECTED

class Friend extends Token {
  PImage[] friendanimation = new PImage [3];
  int buff_time = 0;
  
  Friend(String path, PVector pos) {
    super(path, pos);
    
    //load 3 images into the "friendanimation" array
    for (int i = 0; i < friendanimation.length; i++) {
      friendanimation[i] = loadImage(path + i + ".png");
    }
  }
  
  void pickedup(Player player) { 
    passable_status = 3;
  }

  void update() {
    if (frameCount % 10 == 0) {
      currentImgIndx ++;
    }
    if (currentImgIndx == friendanimation.length) {
      currentImgIndx = 0;
    } 
  }
  
  void drawMe(Character player) {
    pushMatrix();
    //moving along with player
    translate( -player.pos.x + tileSize+player.dim.x/2 + pos.x, 
     -player.pos.y + tileSize+player.dim.y/2 + pos.y);
    
    PImage img = friendanimation[currentImgIndx];
    image(img, -img.width/2, -img.height/2, dim.x, dim.y);
    popMatrix();
  }
  
}
