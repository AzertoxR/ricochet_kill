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
final PVector BACK_BUT_POS = new PVector(40, 40);

final color MAIN_C = color(253,169,135);
final color SECONDARY_C = color (216,70,37);

PImage BG_MENU;
PFont FONT;

final int ROWS = 12;
final int COLS = 18;
final int GRID_X = 0;
final int GRID_Y = 0;
final int HUD_HEIGHT = 0;
