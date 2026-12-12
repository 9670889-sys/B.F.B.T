// Xander Warner
class Item {
  // Member Variables
  float x, y, w, h;
  PImage im, heart;
  boolean hit;
  int ifHeart;

  // Constructor
  Item(int x) {
    hit = false;
    this.x = x;
    y = random(50, 250);
    w = 600;
    h = 600;
    im = loadImage("Coins.png");
    heart = loadImage("Heart.png");
  }


  // Member Methods
  void display() {
    if (!hit) {
      if (ifHeart ==10) {
        image(heart, x-10, y+5, w, h);
      } else {
        image(im, x-7, y+47, w, h);
      }
    }
  }

  void move() {
    x = x - 3 - (level*.5);
    if (((x<=-130 && x>=-140) || x<=-1800)) {
      if (!levelEnd) {
        x = 950;
        hit=false;
        ifHeart = int(random(0, 11));
      }
    }
  }

  boolean collected(Player p) {
    if (dist(x, y, p.x, p.y) < 23 && !hit) {
      if (!(ifHeart == 10)) {
        println("YYYYYYYYYYYYYYYYYYYYYYYYYYYYYYY");
        p.score = p.score + 1;
        coinsC = coinsC + 1;
      } else {
        println("Heart");
        p.health = p.health + 1;
        coinsC = coinsC + 1;
      }
      hit=true;
      y = random(50, 400);
      return true;
    } else {
      return false;
    }
  }
}
