//the player
//parent class is Character

class Player extends Character {
  float damp = 0.5; //constant damping factor
  int MAX_HEALTH = 100;
  int health = MAX_HEALTH;
  
  Player(PImage img, PVector pos) {
    super(img, pos);
    vel = new PVector ();
    dim = new PVector(50,50);
  }
  
  void update() {
    vel.mult(damp);
    pos.add(vel);
  }
  
  void decreaseHealth(int i) {
    health -= i;
  }
  
  void drawMe(){
    pushMatrix();
    image(img, tileSize, tileSize, dim.x, dim.y);
    popMatrix();
  }
  
  void drawHealthbar(){
    float healthPercentage = (float) health/MAX_HEALTH;
    
    int max2 = 200;
    pushMatrix();
    translate(300, height - 80);
    noStroke();
    fill(255);
    rect(0,0,max2,30);
    
    fill(100,255,100);
    rect(0,0,max2 * healthPercentage, 30);
    popMatrix();
  }
  
  
}
