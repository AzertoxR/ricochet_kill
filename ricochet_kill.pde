Game _game;
Menu _menu;
void setup(){
    fullScreen();
    size(1536,1024);
    stroke(255);
    background(0);
    _menu = new Menu();
    _game = new Game();
    //_game.setup();
}

void draw(){
    _menu.draw();
    //_game.update();
}