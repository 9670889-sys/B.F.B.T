// Xander Warner + Logan Funai
class Scroller {
  // Member Variables
  float x, y, w, h;
  int Background;
  PImage Back1, Back2, Back3, Back4, Back5;
  // Constructor
  Scroller(int x) {
    this.x = x;
    y = 100;
    Back1=loadImage("BFBT-Background-Day.png");
    Back2=loadImage("BFBT-Background.png");
    Back3=loadImage("BFBT-Background-Night.png");
    Back4=loadImage("BFBT-Background-Desert.png");
    Back5=loadImage("BFBT-Background-Winter.png");
  }

  // Member Method
  void display() {
    if (level==0 || level==5 || level==10) {
      image(Back1, x, 250);
    } else if (level==1 || level==6||level==11) {
      image(Back2, x, 250);
    } else if (level==2||level==7||level==12) {
      image(Back3, x, 250);
    } else if (level==3||level==8||level==13) {
      image(Back4, x, 250);
    } else if (level==4||level==9||level==14) {
      image(Back5, x, 250);
    }
  }
  void move() {
    if (x>-450) {
      x= x-1-(level*.4);
    } else {
      x=1340;
    }
  }
}
