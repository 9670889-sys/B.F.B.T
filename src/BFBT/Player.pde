
// Max Oyewole

class Player {
  // Member Variables
  float x, y, w, h;
  float yvel, grav;
  int pnum, health, score, flapTime;
  PImage b1, b1f, b2, b2f, b3, b3f, b4f;

  // Constructor
  Player(float x, float y, float w, float h, int pnum) { //pnum is player number
    this.w = w;
    this.h = h;
    this.pnum = pnum;
    this.x = x;
    this.y = y;
    yvel = .5;
    grav = 5;
    health = 3;
    score = 0;
    flapTime = 0;
    b1 = loadImage("BrawlerBird1.gif");
    b1f = loadImage("BrawlerBird1Flap.gif");
    b2 = loadImage("BrawlerBird2.gif");
    b2f = loadImage("BrawlerBird2Flap.png");
    b3 = loadImage("BrawlerBird3.png");
    b3f = loadImage("BrawlerBird3Flap.png");
    b4f = loadImage("BrawlerBird4Flap.png");
  }

  // Member Method
  void display(char skin) {
    strokeWeight(0);
    if (pnum == 1) {
      if (flapTime >0) {
        if (skin == 'g') {
          image(b1f, x, y, w, h);
        } else if (skin =='r') {
          image(b2f, x, y, w, h);
        } else if (skin == 'p') {
          image(b3f, x, y, w, h);
        } else if (skin =='b') {
          image(b4f, x, y, w, h);
        }
      } else {
        if (skin == 'g') {
          image(b1, x, y, w, h);
        } else if (skin =='r') {
          image(b2, x, y, w, h);
        } else if (skin == 'p') {
          image(b3, x, y, w, h);
        } else if (skin =='b') {
          image(b4f, x, y, w, h);
        }
      }
    } else if (pnum == 2) {
      if (flapTime > 0) {
        image(b2f, x, y, w, h);
      } else {
        image(b2, x, y, w, h);
      }
    } else if (pnum == 3) {
      if (flapTime > 0) {
        image(b3f, x, y, w, h);
      } else {
        image(b3, x, y, w, h);
      }
    } else if (pnum == 4) {
      if (flapTime > 0) {
        image(b4f, x, y, w, h);
      } else {
        image(b4f, x, y, w, h);
      }
    }
    if (flapTime > 0) {
      flapTime -=1;
    }
  }

  void move() {

    grav=5+(level*.5);
    float deltaTime = ((float)deltaTime())/1000.0;

    //change velocity and position and cap speed
    if (yvel > 10) {
      yvel = 10;
    }
    if (y > 470.0) {
      y = 470.0;
    } else if (y < 15) {
      y = 15.0;
    }
    if (!pause && screen == 'p') {
      yvel += deltaTime*grav;
    }
    y += yvel;
  }

  void up() {
    if (screen=='p' && health > 0) {
      yvel = -3-(level*.4);
      flapTime = 10;
    }
  }

  void down() {
    if (screen=='p' && health > 0) {
      if (yvel < 3+(level*.4)) {
        yvel = 3+(level*.4);
        flapTime = 10;
      } else {
        yvel += .3;
      }
    }
  }

  boolean isHit(Obstacle o) {
    if (boing) {
      return false;
    }
    if ((abs(x - o.x) <= 37 && abs(y - o.y) <= 245) || y >= 475) {
      health = health -1;
      lostH = lostH +1;
      yvel = 0;
      boing = true;
      return true;
    } else {
      return false;
    }
  }
}
