//parent class is Token
//ADD 5 SECONDS TO THE TIME LIMIT
//WILL BE REMOVED ONCE COLLECTED

class Clock extends Token {
  PImage[] clockanimation = new PImage[4];
  int cd = 0;
  
  Clock(String path, PVector pos) {
    super(path, pos);
    
    //load 4 images into the "clockanimation" array
    for (int i = 0; i < clockanimation.length; i++) {
      clockanimation[i] = loadImage(path + i + ".png");
    }
  }
  
  void update() {
    super.update();
    if (frameCount % 5 == 0) {
      currentImgIndx ++;
    }
    if (currentImgIndx == clockanimation.length) {
      currentImgIndx = 0;
    } 
  }
  
  void pickedup(Player player) {
    timeleft += 70;
  }
  
  void drawMe(Character player) {
    pushMatrix();
    //moving along with player
    translate( -player.pos.x + dim.x + player.dim.x/2 + pos.x, 
     -player.pos.y + dim.y +player.dim.y/2 + pos.y);
    
    PImage img = clockanimation[currentImgIndx];
    image(img, -img.width/2, -img.height/2, dim.x, dim.y);
    popMatrix();
  }
  
}
