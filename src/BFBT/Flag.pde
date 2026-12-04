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
    println(x);
    image(im, x, y, w, h);
  }

  void move() {
    x = x - 3 - (level*.5);
  }
}
