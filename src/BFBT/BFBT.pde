//Logan Funai| Birds of a Feather, Brawl Together | 10/27/2026 | Computer Programing 1
Button[] buttons = new Button[6];
Player[] birds = new Player[4];
Scroller[] backdrop = new Scroller[3];
Item[] coin = new Item[3];
Obstacle[] top = new Obstacle[3];
Obstacle[] bottom = new Obstacle[3];
Flag[] finish = new Flag[1];

Boolean strt, selection, player1up, player2up, player3up, player4up, boing, levelEnd;
int players, lastFrame, level, ob1, ob2, ob3, coinsC, lostH;
float ObsDist1, ObsDist2, ObsDist3, opacity, boing2;
char screen = 's', skin;
PImage imd, img, ims, ima;

void setup() {
  noSmooth();
  coinsC = 0;
  levelEnd = false;
  lostH = 0;
  boing = false;
  players = 1;
  ob1 = 1;
  ob2 = 1;
  ob3 = 1;
  imageMode(CENTER);
  imd=loadImage("YAY.gif");
  img=loadImage("Heart.png");
  ims=loadImage("EmptyHeart.png");
  ima=loadImage("ExtraHeart.png");
  level = 0;
  player1up = false;
  boing2=0;
  player2up = false;
  player3up = false;
  player4up = false;
  lastFrame = 0;
  opacity = 0;
  size(900, 500);
  finish[0] = new Flag();
  birds[0] = new Player(400, 100, 50, 50, 1);
  birds[1] = new Player(400, 100, 50, 50, 2);
  birds[2] = new Player(400, 100, 50, 50, 3);
  birds[3] = new Player(400, 100, 50, 50, 4);
  backdrop[0] = new Scroller(0);
  backdrop[1] = new Scroller(900);
  backdrop[2] = new Scroller(450);
  top[0] = new Obstacle(1250, int(-200), true);
  top[1] = new Obstacle(1575, int(-100), true);
  top[2] = new Obstacle(1900, int(-175), true);
  bottom[0] = new Obstacle(1250, int(400), false);
  bottom[1] = new Obstacle(1575, int(530), false);
  bottom[2] = new Obstacle(1900, int(465), false);
  coin[0] = new Item(412);
  coin[1] = new Item(737);
  coin[2] = new Item(1062);
  buttons[0] = new Button(450, 350, 300);
  buttons[5] = new Button(450, 350, 0);
  buttons[1] = new Button(600, 400, 0);
  buttons[2] = new Button(300, 240, 0);
  buttons[3] = new Button(600, 240, 0);
  buttons[4] = new Button(300, 400, 0);
  ObsDist1=dist(top[0].x, top[0].y+300, bottom[0].x, bottom[0].y);
  ObsDist2=dist(top[1].x, top[1].y+300, bottom[1].x, bottom[1].y);
  ObsDist3=dist(top[2].x, top[2].y+300, bottom[2].x, bottom[2].y);
}

void mousePressed() {
  if (player1up==true && screen=='p') {
    birds[0].up();
  }
  if (player2up==true && screen=='p') {
    birds[1].up();
  }
  if (player3up==true && screen=='p') {
    birds[2].up();
  }
  if (player4up==true && screen=='p') {
    birds[3].up();
  }
}

void keyPressed() {
  if (keyCode == 32 && screen=='p' && player1up==true) {
    birds[0].up();
  }
  if (keyCode == 32 && screen=='p' && player2up==true) {
    birds[1].up();
  }
  if (keyCode == 32 && screen=='p' && player3up==true) {
    birds[2].up();
  }
  if (keyCode == 32 && screen=='p' && player4up==true) {
    birds[3].up();
  }
}

void mouseReleased() {
  if (buttons[0].overit && screen=='s') {
    screen = 'b';
    player1up = true;
  }
  if (buttons[1].overit && screen=='b') { //green
    screen = 'p';
    skin = 'g';
    player1up=true;
  } else if (buttons[3].overit && screen=='b') { // purp
    screen = 'p';
    skin = 'p';
    player1up=true;
  } else if (buttons[4].overit && screen=='b') { // bart
    screen = 'p';
    skin = 'b';
    player1up= true;
  } else if (buttons[2].overit && screen=='b') { // red
    screen = 'p';
    skin = 'r';
    player1up=true;
  }
  else if (buttons[5].overit) {
    restart();
  }
}

void draw() {
  fill(0);
  rectMode(CENTER);
  textAlign(CENTER);

  switch (screen) {
  case 's':
    drawStart();
    break;
  case 'b' :
    drawSelect();
    break;
  case 'p':
    drawPlay();
    break;
  case 'g':
    drawGameOver();
    break;
  case 'w':
    drawWin();
    break;
  case 'd':
    drawFade();
    break;
  }
}

void drawStart() { //Logan Funai
  level = 0;
  player1up = false;
  player2up = false;
  player3up = false;
  player4up = false;
  lastFrame = 0;
  size(900, 500);
  background(50, 170, 50);
  textSize(80);
  strokeWeight(8);
  text("Birds of a Feather", 450, 70);
  fill(buttons[0].clr+45, buttons[0].clr, 210-buttons[0].clr);
  textSize(110);
  text("BRAWL TOGETHER", 450, 200);
  strokeWeight(1);
  buttons[0].display(true, "Start", false);
  buttons[0].pressCheck(false);
}

void drawSelect() { //Logan Funai
  background(225, 120, 30);
  textSize(70);
  text("CHOOSE YOUR PLAYER", 450, 100);
  //if (players<1) {
  //  players = players+1;
  //} else if (players>4) {
  //  players = players-1;
  //}
  buttons[1].display(true, "G", true);
  buttons[2].display(true, "B", true);
  buttons[3].display(true, "P", true);
  buttons[4].display(true, "?", true);
  for (int i = 1; i<buttons.length; i++) {
    buttons[i].pressCheck(true);
  }
}

void drawPlay() { //Logan Funai
  if (level==0) {
    background(20, 195, 121);
  }
  if (level ==1) {
    background(255, 61, 6);
  }
  if (birds[0].health == 0) {
    if (players == 1) {
      screen = 'd';
    }
  }
  if (birds[0].health>5) {
    birds[0].health=5;
  }
  if (boing) {
    boing2 = boing2+.7;
    if (boing2>=100) {
      boing=false;
      boing2=0;
    }
  }
  birds[0].isHit(top[0]);
  birds[0].isHit(top[1]);
  birds[0].isHit(top[2]);
  birds[0].isHit(bottom[0]);
  birds[0].isHit(bottom[1]);
  birds[0].isHit(bottom[2]);
  background(128);
  backdrop[2].display();
  backdrop[0].display();
  backdrop[1].display();
  //distribute obstacles



  //restart timer
  ObsDist1=dist(top[0].x, top[0].y+300, bottom[0].x, bottom[0].y);
  ObsDist2=dist(top[1].x, top[1].y+300, bottom[1].x, bottom[1].y);
  ObsDist3=dist(top[2].x, top[2].y+300, bottom[2].x, bottom[2].y);
  if (ObsDist1<=60) {
    top[0].y-=5;
    bottom[0].y+=5;
  }
  if (ObsDist2<=60) {
    top[1].y-=5;
    bottom[1].y+=5;
  }
  if (ObsDist3<=60) {
    top[2].y-=5;
    bottom[2].y+=5;
  }
  //println(ObsDist1);
  //println(ObsDist2);
  //println(ObsDist3);
  top[0].display();
  top[1].display();
  top[2].display();
  bottom[0].display();
  bottom[1].display();
  bottom[2].display();
  ob1 = int(random(1, 4));
  ob3 = int(random(1, 4));
  ob2 = int(random(1, 4));
  top[0].move(ob1);
  top[1].move(ob2);
  top[2].move(ob3);
  bottom[0].move(ob1);
  bottom[1].move(ob2);
  bottom[2].move(ob3);
  for (int i = 0; i<coin.length; i++) {
    coin[i].display();
    coin[i].move();
    for (int j = 0; j<birds.length; j++) {
      if (coin[i].collected(birds[j])) {
      }
    }
  }
  backdrop[2].move();
  backdrop[0].move();
  backdrop[1].move();
  finish[0].move();
  finish[0].display();
  if (player1up) {
    birds[0].move();
    birds[0].display(skin);
    //birds[0].scoreUp(coin[0], birds[0].score);
    if (birds[0].isHit(bottom[0])==true || birds[0].isHit(bottom[1])==true || birds[0].isHit(bottom[2])==true || birds[0].isHit(top[0])==true || birds[0].isHit(top[1])==true || birds[0].isHit(top[2])==true) {
      //if (players>=2) {
      //player2up=true;
    }
  }
  //}
  // if (player2up) {
  //   birds[1].move();
  //   birds[1].display();
  //   //birds[1].scoreUp(coin[0], birds[1].score);
  //   if (birds[1].isHit(bottom[0])==true || birds[1].isHit(bottom[1])==true || birds[1].isHit(bottom[2])==true || birds[1].isHit(top[0])==true || birds[1].isHit(top[1])==true || birds[1].isHit(top[2])==true) {
  //     player1up=false;
  //     player2up=false;
  //     if (players>=3) {
  //       player3up=true;
  //     }
  //   }
  // }
  //if (player3up) {
  //   birds[2].move();
  //   birds[2].display();
  //   //birds[2].scoreUp(coin[0], birds[2].score);
  //   if (birds[2].isHit(bottom[0])==true || birds[2].isHit(bottom[1])==true || birds[2].isHit(bottom[2])==true || birds[2].isHit(top[0])==true || birds[2].isHit(top[1])==true || birds[2].isHit(top[2])==true) {
  //     player1up=false;
  //     player2up=false;
  //     player3up=false;
  //     if (players==4) {
  //       player4up=true;
  //     }
  //   }
  // }
  // if (player4up) {
  //   birds[3].move();
  //   birds[3].display();
  //   //birds[3].scoreUp(coin[0], birds[3].score);
  //   if (birds[3].isHit(bottom[0])==true || birds[3].isHit(bottom[1])==true || birds[3].isHit(bottom[2])==true || birds[3].isHit(top[0])==true || birds[3].isHit(top[1])==true || birds[3].isHit(top[2])==true) {
  //     player1up=false;
  //     player2up=false;
  //     player3up=false;
  //     player4up=false;
  //   }
  // }
  fill(40, 200, 0);
  strokeWeight(0);
  if (level == 0 || level == 1) {
    fill(124, 221, 8);
  }
  if (level==2) {
    fill(6, 103, 17);
  }
  if (level == 3) {
    fill(214, 66, 0);
  }
  if (level == 4) {
    fill(238, 238, 238);
  }
  rect(0, 490, 5000, 20);
  strokeWeight(1);
  drawScorePanel();
  if (boing) {
    if (!(birds[0].health==0)) {
      fill(90, 90, 250);
      rect(500, 40, 400, 70);
      fill(0);
      text("Invincibility left: " + (int(100-boing2))/10, 500, 40);
    }
  }
}

void drawScorePanel() { //Logan Funai
  fill(30, 30, 220);
  strokeWeight(0);
  rect(75, 45, 250, 120);
  strokeWeight(2);
  fill(40);
  text("Score: " + birds[0].score, 95, 45);
  if (birds[0].health>=1) {
    image(img, 10, 80, 700, 700);
  }
  if (birds[0].health>=2) {
    image(img, 50, 80, 700, 700);
  }
  if (birds[0].health>=3) {
    image(img, 90, 80, 700, 700);
  }
  if (birds[0].health>=4) {
    image(ima, 130, 80, 700, 700);
  }
  if (birds[0].health>=5) {
    image(ima, 170, 80, 700, 700);
  }
  if (birds[0].health<=2) {
    image(ims, 90, 80, 700, 700);
  }
  if (birds[0].health<=1) {
    image(ims, 50, 80, 700, 700);
  }
  if (birds[0].health<=0) {
    image(ims, 10, 80, 700, 700);
  }
}

void drawGameOver() { //Logan Funai
  fill(136, 8, 8, opacity);
  rect(450, 250, 900, 900);
  fill(50);
  rect(450, 250, 600, 300, 35);
  fill(255);
  textSize(35);
  strokeWeight(4);
  if (players == 1) {
    text("Final score: " + birds[0].score, 270, 150);
    text("Levels Completed: " + level, 330, 220);
    text("Coins Collected: " + coinsC, 310, 290);
    text("Hearts Lost: " + lostH, 280, 360);
    strokeWeight(15);
    textSize(110);
    text("GAME OVER", 450, 80);
    textSize(170);
    text("F", 620, 300);
  }
  if (players == 2) {
    if (birds[0].score > birds[1].score) {
      text("Player 1 wins!!!", 250, 450);
    } else {
      text("Player 2 wins!!!", 250, 450);
    }
  }
}

void drawWin() { //Logan Funai
  fill(136, 8, 8, opacity);
  rect(450, 250, 900, 900);
  fill(50);
  rect(450, 250, 600, 300, 35);
  fill(255);
  textSize(35);
  strokeWeight(4);
  if (players == 1) {
    text("Final score: " + birds[0].score, 270, 150);
    text("Levels Completed: " + level, 330, 220);
    text("Coins Collected: " + coinsC, 310, 290);
    text("Hearts Lost: " + lostH, 280, 360);
    strokeWeight(15);
    textSize(110);
    text("VICTORY", 450, 80);
    textSize(170);
    buttons[5].display(true, "endGame", true);
    buttons[5].pressCheck(true);
    if (birds[0].score>=125) {
      text("S", 620, 300);
    } else if (birds[0].score>=120) {
      text("A+", 620, 300);
    } else if (birds[0].score>=110) {
      text("A", 620, 300);
    } else if (birds[0].score>=100) {
      text("A-", 620, 300);
    } else if (birds[0].score>=90) {
      text("B+", 620, 300);
    } else if (birds[0].score>=80) {
      text("B", 620, 300);
    } else if (birds[0].score>=70) {
      text("B-", 620, 300);
    } else if (birds[0].score>=60) {
      text("C+", 620, 300);
    } else if (birds[0].score>=50) {
      text("C", 620, 300);
    } else if (birds[0].score>=40) {
      text("C-", 620, 300);
    } else if (birds[0].score>=35) {
      text("D+", 620, 300);
    } else if (birds[0].score>=30) {
      text("D", 620, 300);
    } else if (birds[0].score>=25) {
      text("D-", 620, 300);
    }
  }
}

void drawFade() {
  fill(136, 8, 8, opacity);
  rect(450, 250, 900, 900);
  if (!(opacity>=25)) {
    opacity = opacity +.1;
  } else {
    if (birds[0].score>=25) {
      screen = 'w';
    } else {
      screen = 'g';
    }
  }
}

void restart() {
  screen = 's';
  level = 0;
  player1up = false;
  player2up = false;
  player3up = false;
  player4up = false;
  lastFrame = 0;
  finish[0] = new Flag();
  birds[0] = new Player(400, 100, 50, 50, 1);
  birds[1] = new Player(400, 100, 50, 50, 2);
  birds[2] = new Player(400, 100, 50, 50, 3);
  birds[3] = new Player(400, 100, 50, 50, 4);
  backdrop[0] = new Scroller(0, 1);
  backdrop[1] = new Scroller(900, 1);
  top[0] = new Obstacle(1250, int(random(-250, -100)), true);
  top[1] = new Obstacle(1575, int(random(-250, -100)), true);
  top[2] = new Obstacle(1900, int(random(-250, -100)), true);
  bottom[0] = new Obstacle(1250, int(random(400, 530)), false);
  bottom[1] = new Obstacle(1575, int(random(400, 530)), false);
  bottom[2] = new Obstacle(1900, int(random(4000, 530)), false);
  coin[0] = new Item(412);
  coin[1] = new Item(737);
  coin[2] = new Item(1062);
  buttons[0] = new Button(450, 350, 300);
  buttons[1] = new Button(450, 240, 150);
  buttons[2] = new Button(250, 240, 0);
  buttons[3] = new Button(650, 240, 0);
  buttons[4] = new Button(450, 400, 300);
  ObsDist1=dist(top[0].x, top[0].y+300, bottom[0].x, bottom[0].y);
  ObsDist2=dist(top[1].x, top[1].y+300, bottom[1].x, bottom[1].y);
  ObsDist3=dist(top[2].x, top[2].y+300, bottom[2].x, bottom[2].y);
  birds[0].score = 0;
}

int deltaTime() {

  int delta = millis() - lastFrame;
  lastFrame = millis();
  return delta;
}
