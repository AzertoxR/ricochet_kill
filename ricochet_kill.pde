Game _game;
Menu _menu;


void setup(){
    fullScreen();
    size(1536,1024);
    stroke(255);
    background(0);

    for (int i =0; i <= 7 ; i++){
        POS_BUTTON_MAIN.add(new PVector(width/2 -DIM_BUT.x/2, height/8*4+i*DIM_BUT.y+i*10));
    }
    BG_MENU = loadImage("data/img/background_menu.png");
    FONT = createFont("/data/font/Retro_Gaming.ttf",128);
    textFont(FONT);
    _menu = new Menu();
    _game = new Game();
    //_game.setup();
}

void draw(){
    _menu.draw();
    //_game.update();
}

void mousePressed(){
    if(_menu._state == GAME) _game.mousePressed();
    else _menu.mousePressed();
}