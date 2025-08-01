//parent class for Player and enemies (nosyNeighbor and Mom)

class Character {
  PImage img;
  PVector pos, vel, dim;
  boolean hitCharacter;
  
  //a constructor to initialize the fields above with initial values
  Character(PImage img, PVector pos) {
    this.img = img;
    this.pos = pos;
  }
  
  void move(PVector acc) {
    vel.add(acc);
  }

  void update() {
    pos.add(vel); //add velocity to position (moves character)
  }
  
  boolean hitCharacter(Character other){
    hitCharacter = false;
    if (dist(pos.x + dim.x/2, pos.y + dim.y/2, other.pos.x + other.dim.x/2, other.pos.y + other.dim.y/2) < dim.x/2 + other.dim.x/2){
      hitCharacter = true;
    }
    return hitCharacter;
  }

  void drawMe() {
  }
  
}
