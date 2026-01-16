Game _game;

void setup(){
    size(900,900);
    background(150,150,0);
    stroke(255);
    _game = new Game();
    _game.setup();
}

void draw(){
    point(50,50);
}