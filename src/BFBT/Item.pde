// Xander Warner
class Item {
  // Member Variables
  float x, y, w, h;
  PImage im;
  boolean hit;

  // Constructor
  Item(int x) {
    hit = false;
    this.x = x;
    y = random(50, 250);
    w = 600;
    h = 600;
    im = loadImage("Coins.png");
  }


  // Member Methods
  void display() {
    if (!hit) {
      image(im, x-7, y+47, w, h);
    }
  }

  void move() {
    if (x > -130) {
      x = x - 3 - (level*.5);
    } else {
      x = 900;
      hit=false;
    }
  }

  boolean collected(Player p) {
    if (dist(x, y, p.x, p.y) < 50) {
      if (!hit) {
        println("YYYYYYYYYYYYYYYYYYYYYYYYYYYYYYY");
        p.score += 1;
        hit=true;
        y = random(50, 250);
        return true;
      } else {
        return false;
      }
    } else {
      return false;
    }
  }
}
