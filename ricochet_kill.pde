Game _game;

void setup(){
    size(1024,1024);
    stroke(255);
    _game = new Game();
    _game.setup();
}

void draw(){
    _game.update();
}
void mousePressed(){
  _game.shoot(mouseX, mouseY);
}
