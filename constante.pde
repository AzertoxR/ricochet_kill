/** background.png = 1536 × 1024 px. (1024 - HUD_HEIGHT = 960 px) **/
//   1536 / 64 = 24 colonnes
//   960 / 64 = 15 lignes
final int CELL_SIZE   = 64;
final int COLS        = 24;
final int ROWS        = 15;
final int HUD_HEIGHT  = 64;

// Origine grille
final int GRID_X = 0;
final int GRID_Y = 0;

//Game state
final int MAIN_MENU = 0;
final int GAME      = 1;
final int SETTINGS  = 2;
final int PAUSE     = 3;
final int HIGHSCORE = 4;
final int VOLUME    = 5;

//Button pos
ArrayList<PVector> POS_BUTTON_MAIN = new ArrayList<PVector>();
final PVector DIM_BUT = new PVector(500, 100);
