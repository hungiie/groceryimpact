//parent class is Token
//NEED TO BE COLLECTED IN ORDER TO WIN
//WILL BE REMOVED ONCE COLLECTED

class Grocery extends Token {
  PImage[] groceryanimation = new PImage[3];
  
  Grocery(String path, PVector pos) {
    super(path, pos);
    
    //load 3 images into the "groceryanimation" array
    for (int i = 0; i < groceryanimation.length; i++) {
      groceryanimation[i] = loadImage(path + i + ".png");
    }
  }
  
  void update() {
    if (frameCount % 6 == 0) {
      currentImgIndx ++;
    }
    if (currentImgIndx == groceryanimation.length) {
      currentImgIndx = 0;
    } 
  }
  
  void drawMe(Character player) {
    pushMatrix();
    //moving along with player
    translate( -player.pos.x + dim.x + player.dim.x/2 + pos.x, 
     -player.pos.y + dim.y +player.dim.y/2 + pos.y);
    
    PImage img = groceryanimation[currentImgIndx];
    image(img, -img.width/2, -img.height/2, dim.x, dim.y);
    popMatrix();
  }
  
  void pickedup(Player player) {
    tokens.remove(this);
    grocery_frame_left -=1;
    if (grocery_frame_left % 30 == 0) {
      grocery_left -=1;
    }

    if (grocery_left <= 0) {
      state = WIN;
    }
  }
  
}
  
  
