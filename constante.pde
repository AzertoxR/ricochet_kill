final int CELL_SIZE = 50;


//Game state
final int MAIN_MENU = 0;
final int GAME = 1;
final int SETTINGS = 2;
final int PAUSE = 3;


//Button pos
ArrayList<PVector> POS_BUTTON_MAIN = new ArrayList<PVector>();
final PVector PARAM_BUT = new PVector(width/4,height/8*4);
final PVector PLAY_BUT = new PVector(width/4, height/8*5);
final PVector SONG_BUT = new PVector(width/4,height/8*6);
final PVector HS_BUT = new PVector(width/4,height/8*7);
final PVector DIM_BUT = new PVector (500,200);
POS_BUTTON_MAIN.add(PARAM_BUT);
POS_BUTTON_MAIN.add(PLAY_BUT);
POS_BUTTON_MAIN.add(SONG_BUT);
POS_BUTTON_MAIN.add(HS_BUT);
