//parent class is nosyNeighbor
//GRADUALLY FOLLOWS THE PLAYER
//IF PLAYER TOUCHES, PLAYER LOSE

class Mom extends nosyNeighbor{
  float angle = 0;
  
  Mom (PImage img, PVector pos, PVector vel){
    super(img, pos, vel);
    dim = new PVector(100,100);
  }
  
  void update() {
    super.update();
    angle = atan2(player.pos.y - pos.y, player.pos.x -pos.x); 
    PVector vel = PVector.fromAngle(angle);
    vel.mult(0.8);
    pos.add(vel);
  }
  
  void collide(Player player){
    player.decreaseHealth(player.MAX_HEALTH);
    if (player.health <= 0) {
      state = LOSE3;
    }
  }
}
