// Xavier Probasco
class Obstacle {
  //Member Variables
  float x, y, w, h;
  boolean top;
  PImage im;
  int rand;

  //constructor
  Obstacle(int x, int y, boolean top) {
    this.x=x;
    this.y=y;
    w = 200;
    h = 300;
    this.top=top;
    im=loadImage("Pillar.png");
  }
  //Member Methods
  void display() {
    fill (200, 30, 170);
    image(im, x, y);
  }
  void move(int rand) {
    x=x-3-(level*.5);
    if (((x<=-130 && x>=-140) || x<=-1800) && top==true) {
      if (!levelEnd) {
        x=950;
        println(rand);
        if (rand == 1) {
          y=int(random(0, 40));//. MINIMUM 580 distance // 40 // 54
        }
        if (rand == 2) {
          y=int(random(-120, -80));//. MINIMUM 580 distance // 40 // 54
        }
        if (rand == 3) {
          y=int(random(-280, -240));//. MINIMUM 580 distance // 40 // 54
        }
      }
    } else if (((x<=-130 && x>=-140) || x<=-1800) && top==false) {
      if (!levelEnd) { //325
        x=950;
        if (rand == 1) {
          y=int(random(630, 670));
        }
        if (rand == 2) {
          y=int(random(510, 550));
        }
        if (rand == 3) {
          y=int(random(350, 390));
        }
      }
    }
  }
}
