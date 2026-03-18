final int CELL_SIZE = 50;


//Game state
final int MAIN_MENU = 0;
final int GAME = 1;
final int SETTINGS = 2;
final int PAUSE = 3;
final int HIGHSCORE = 4;
final int VOLUME = 5;

final int FONT_SIZE = 50;
final int FONT_TITLE_SIZE = 100;

//Button pos
ArrayList<PVector> POS_BUTTON_MAIN = new ArrayList<PVector>();
final PVector DIM_BUT = new PVector (500,100);
final PVector BACK_BUT_DIM = new PVector(50,50);
final PVector BACK_BUT_POS = new PVector(width/5,height/5 );

PImage BG_MENU;
PFont FONT;