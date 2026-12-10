// Xander Warner + Logan Funai
class Scroller {
  // Member Variables
  float x, y, w, h;
  int Background;
  PImage Back1, Back2, Back3;
  // Constructor
  Scroller(int x, int Background) {
    this.x = x;
    y = 100;
    this.Background=Background;
    Back1=loadImage("BFBT-Background-Day.png");
    Back2=loadImage("BFBT-Background.png");
    Back3=loadImage("BFBT-Background-Night.png");
  }

  // Member Method
  void display() {
    if (Background==1) {
      image(Back1, x, 250);
    } else if (Background==2) {
      image(Back2, x, 250);
    } else if (Background ==3) {
      image(Back3, x, 250);
    }
  }
  void move() {
    if (x>-450) {
      x= x-3-(level*.5);
    } else {
      x=1340;
    }
  }
}
