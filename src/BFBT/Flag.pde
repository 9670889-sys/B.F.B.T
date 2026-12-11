//Logan Funai

class Flag {
  // Member Variables
  float x, y, w, h;
  PImage im;

  // Constructor
  Flag() {
    x = 4500;
    y = 350;
    w = 600;
    h = 600;
    im = loadImage("finishFlag.png");
  }

  // Member Methods
  void display() {
    image(im, x+120, y, w, h);
    rect(x,y,20,20);
  }

  void move() {
    x = x - 3 - (level*.5);
  }
}
