// Xander Warner
class Item {
  // Member Variables
  float x, y, w, h;
  PImage im;

  // Constructor
  Item(int x) {
    this.x = x;
    y = random(50, 250);
    w = 600;
    h = 600;
    im = loadImage("Coins.png");
  }
  
  boolean isHit(Obstacle o) {
    if ((abs(x - o.x) <= 50 && abs(y - o.y) <= 150) || y >= 475) {
      health = 0;
      return true;
    } else {
      return false;

  // Member Methods
  void display() {
    println(x);
    image(im, x, y, w, h);
  }

  void move() {
    if (x > -130) {
      x = x - 3 - (level*.5);
    } else {
      x = 900;
    }
  }
}
