// Xavier Probasco
class Obstacle {
  //Member Variables
  float x,y,w,h;
  boolean top;
  PImage im;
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
  image(im, x ,y);
  rect(x,y,60,490);
  }
  void move() {
    x=x-3-(level*.5);
    if(x<=-130 && top==true){
      x=900;
      y=int(random(-250,-100));
    } else if(x<=-130 && top==false) {
      x=900;
      y=int(random(400, 530));
    }
  }
}
