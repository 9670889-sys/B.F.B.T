//Logan Funai

class Flag {
  // Member Variables
  float x, y, w, h, heartLevel;
  PImage im;

  // Constructor
  Flag() {
    x = 7500;
    y = 350;
    w = 600;
    h = 600;
    im = loadImage("finishFlag.png");
  }

  // Member Methods
  void display() {
    image(im, x+250, y, w, h);
  }

  void move() {
    x = x - 3 - (level*.5);
    levelEnd = (x<1200);
    if (x<=-200) {
      level=level+1;
      heartLevel= heartLevel+1;
      if(heartLevel == 3){
      birds[0].health = birds[0].health+1;
      heartLevel = 0;
      }
      x=4500;
      birds[0].score = birds[0].score + (3*level); 
      levelEnd = false;
    }
  }
}
