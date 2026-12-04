// Xander Warner + Logan Funai
class Scroller {
  // Member Variables
  float x, y, w, h;
  PImage im;
  // Constructor
  Scroller(int x) {
    this.x = x;
    y = 100;
    im = loadImage("BFBT-Background.png");
  }

  // Member Method
  void display() {
    // replace rect with img
    image(im, x, 250);
  }
  void move() {
    if (x>-450) {
      x= x-3-(level*.5);
    } else {
      x=1340;
    }
  }
}
