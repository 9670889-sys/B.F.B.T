// Xavier Probasco
class Obstacle {
  //Member Variables
  float x, y, w, h;
  boolean top;
  PImage im;
  int rotation;

  //constructor
  Obstacle(int x, int y, boolean top) {
    this.x=x;
    this.y=y;
    rotation = 1;
    w = 200;
    h = 300;
    this.top=top;
    im=loadImage("Pillar.png");
  }
  //Member Methods
  void display() {
    fill (200, 30, 170);
    image(im, x, y);
    rect(x, y, 60, 490);
  }
  void move() {
    x=x-3-(level*.5);
    if (x<=-130 && top==true) {
      x=900;
        y=int(random(-140, -20));//. MINIMUM 580 distance // 40 // 54
    } else if (x<=-130 && top==false) {
      x=900;
      y=int(random(520, 610));
    }
  }
}
