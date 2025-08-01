//PARENT CLASS FOR 4 TYPES OF TOKENS

class Token {
  PVector pos, dim;
  int currentImgIndx = 0;
  boolean check;
  String path;
  boolean hitPlayer;

  Token(String path, PVector pos) {
    this.path = path;
    this.pos = pos;
    dim = new PVector(64, 64);
  }
  
  //to be overridden
  void update(){
  }
  
  //to be overridden
  void pickedup(Player player){
  }
  
  //to be overridden
  void drawMe(Character player) {
  }
  
  boolean hitPlayer(Player player){
    hitPlayer = false;
    if (dist(pos.x + dim.x/2, pos.y + dim.y/2, player.pos.x + player.dim.x/2, player.pos.y + player.dim.y/2) < dim.x/2 + player.dim.x/2){
      hitPlayer = true;
    }
    return hitPlayer;
  }
  
  boolean inWindow(Character player) {
    if (player.pos.x - pos.x < width && player.pos.x + pos.x > 0 && player.pos.y - pos.y < height && player.pos.y + pos.y > 0) {
      return true;
    }
    return false;
  }
}
