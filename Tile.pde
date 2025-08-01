class Tile {
  PVector pos, diff, absDiff;
  PImage img;
  boolean block;

  Tile(String path, PVector pos, boolean block) {
    img = loadImage(path);
    this.pos = pos;
    this.block = block;
  }

  void collision(Character c) {
    //calculate the difference vector between character position and tile position
    diff = PVector.sub(c.pos, pos);
    absDiff = new PVector(abs(diff.x), abs(diff.y));
    
    if (
     block && 
     absDiff.x < c.dim.x/2 + img.width/2 && 
     absDiff.y < c.dim.y/2 + img.height/2) {
      
     c.pos.x += diff.x*0.02;
     c.pos.y += diff.y*0.02;
     c.vel.mult(0.0);
    }
  }
  
  void update_status(){
  }

  void drawMe(Character player) {
    pushMatrix();
    
    //moving along with player
    translate( -player.pos.x + tileSize + player.dim.x/2 + pos.x, 
     -player.pos.y + tileSize+player.dim.y/2 + pos.y);

    image(img, -img.width/2, -img.height/2);
    popMatrix();
  }
  
  boolean inWindow() {
    if (absDiff.x < width && absDiff.y < height) {
      return true;
    }
    return false;
  }
}
