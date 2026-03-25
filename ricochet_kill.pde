Game _game;
Menu _menu;

void setup(){
    fullScreen();
    stroke(255);
    background(0);
    BG_MENU = loadImage("data/img/background_menu.png");
    FONT = createFont("/data/font/Retro_Gaming.ttf",128);
    setup_pos();
    textFont(FONT);
    _menu = new Menu();
    _game = new Game();
}

void draw(){
    _menu.draw();
}

void mousePressed(){
    _menu.mousePressed();
}

void setup_pos(){
    for (int i =0; i <= 7 ; i++){
        POS_BUTTON_MAIN.add(new PVector(width/2 -DIM_BUT.x/2, height/8*4+i*DIM_BUT.y+i*10));
    }

    BACK_BUT_POS = new PVector((1920-BG_MENU.width)/2-60,height-50 );

}