//parent class is Character
//REDUCES PLAYER'S HEALTH IF COLLIDED

class nosyNeighbor extends Character {
  nosyNeighbor (PImage img, PVector pos, PVector vel){
    super(img, pos);
    this.vel = vel;
    dim = new PVector(64, 64);
  }
  
  void update(){
    //super.update();
  }
  
  void move(){
    pos.add(vel);
    if (pos.x < 0 || pos.x > width) {
      vel.mult(-1);
    }
  }
  
  void collide(Player player){
    player.decreaseHealth(1);
    if (player.health <= 0) {
      state = LOSE1;
    }
  }
  
  void drawMe(Character player){
    pushMatrix();
    translate( -player.pos.x + dim.x + player.dim.x/2 + pos.x, 
     -player.pos.y + dim.y + player.dim.y/2 + pos.y);
     
    image(img, -dim.x/2, -dim.y/2, dim.x, dim.y);
    popMatrix();
  }
  
  boolean inWindow(Character player) {
    if (player.pos.x - pos.x < width && player.pos.x + pos.x > 0 && player.pos.y - pos.y < height && player.pos.y + pos.y > 0) {
      return true;
    }
    return false;
  }
}
  
  
    
