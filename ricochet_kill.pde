import processing.sound.*;

Game _game;
Menu _menu;
SaveManager _save;
SoundManager _sound;

void setup(){
    stroke(255);
    background(0);
    BG_MENU = loadImage("data/img/background_menu.png");
    FONT = createFont("data/font/Retro_Gaming.ttf", 128);
    ICON = loadImage("data/img/icon.jpg");
    surface.setIcon(ICON);
    setup_pos();
    textFont(FONT);
    _save = new SaveManager();
    _sound = new SoundManager(this);
    _sound.playBackgroundMusic();
    _menu = new Menu();
    _game = new Game();
}

void draw(){
  _menu.draw();
}

void mousePressed(){
  _menu.mousePressed();
}

void keyPressed(){
  _menu.keyPressed();
}

void settings(){
    fullScreen();
    
}

void setup_pos(){
    POS_BUTTON_MAIN.clear();
    GRID_X = (width - WINDOW_W) / 2;
    GRID_Y = (height - WINDOW_H) / 2;

    for (int i = 0; i < 8; i++){
        POS_BUTTON_MAIN.add(new PVector(width/2 - DIM_BUT.x/2, height/8*4 + i*DIM_BUT.y + i*10));
    }

    float bgWidth = BG_MENU != null ? BG_MENU.width : WINDOW_W;
    BACK_BUT_POS = new PVector((width - bgWidth)/2 + 60, height - 50);
}
