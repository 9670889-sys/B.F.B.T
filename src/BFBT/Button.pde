//Logan Funai
class Button {
  // Member Variables
  int x, y, clr, w;
  boolean b, overit, pressable;
  String text;
  PImage im, b1f, b2f, b3f, b4f;

  // Constructor
  Button(int x, int y, int w) {
    this.x = x; //450
    this.y = y; //350
    this.w = w;
    overit= false;
    b = true;
    im = loadImage("Buttonoutline.png");
    b1f = loadImage("BrawlerBird1Flap.gif");
    b2f = loadImage("BrawlerBird2Flap.png");
    b3f = loadImage("BrawlerBird3Flap.png");
    b4f = loadImage("BrawlerBird4Flap.png");
  }

  //Member Method
  void display(boolean pressable, String text, boolean v) {
    if (overit && pressable) {
      fill(128);
    } else {
      fill(clr, 210-clr, clr+45);
    }
    if (v) {
      rect(x, y, 150+w, 150);
    } else {
      rect(x, y, 100+w, 100, 20);
    }
    if (text == "G") {
      image(b1f, x, y, 165, 165);
    } else if (text == "B") {
      image(b2f, x, y, 165, 165);
    } else if (text == "P") {
      image(b3f, x, y, 165, 165);
    } else if (text == "?") {
      image(b4f, x, y, 165, 165);
    }

    fill(0);
    textSize(40);
    textAlign(CENTER);
    strokeWeight(2);
    if (!v) {
      text(text, x, y+15);
    }
    strokeWeight(4);
  }

  void pressCheck(boolean v) {
    if (b) {
      clr = clr+1;
      if (clr>140) {
        b=false;
      }
    } else {
      clr= clr-1;
      if (clr<20) {
        b=true;
      }
    }
    if (!v)
      overit = (mouseX < (x+50+(w/2)) && mouseX > x-(50+(w/2)) && mouseY > y-50 && mouseY < y+50);
    else {
      overit = (mouseX < (x+75+(w/2)) && mouseX > x-(75+(w/2)) && mouseY > y-75 && mouseY < y+75);
    }
  }
}
