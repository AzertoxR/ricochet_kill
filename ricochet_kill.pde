Game _game;
Menu _menu;

void setup(){
  BG_MENU = loadImage("img/background.png");

  POS_BUTTON_MAIN.add(new PVector(width/2 - 250, 350));
  POS_BUTTON_MAIN.add(new PVector(width/2 - 250, 470));
  POS_BUTTON_MAIN.add(new PVector(width/2 - 250, 590));
  POS_BUTTON_MAIN.add(new PVector(width/2 - 250, 710));

  _game = new Game();
  _menu = new Menu();
}

void draw(){
  _menu.draw();
}

void mousePressed(){
  _menu.mousePressed();
}

void settings(){
  size(WINDOW_W,WINDOW_H);
}
