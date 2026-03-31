/** Convention : Nom de variables et classes en anglais, si vous souhaitez (ou si on peut passer en français dites le, moi ça m'est égal, j'ai fait comme j'avais l'habitude de faire l'année dernière pour mon projet de fin de BTS **/ 

enum TypeCells {
    Empty,           // X
    Wall,            // W
    Player,          // P
    Enemy,           // E
    Crate,           // C
    Door,            // D
    Explosive,       // B
    Rolling,         // R
    HiddenWall,      // H
    VerticalWall,    // V
    HorizontalWall   // O
}

class Board {

    PImage _bg;
    PImage _blockSprite;

    TypeCells[][] _cells;
    int _nbRows;
    int _nbCols;
    int _levelIndex;

    Board(int lvlIndex) {
        _bg          = loadImage("data/img/background.png");
        _blockSprite = loadImage("data/img/right_wall.png");
        loadLevel(lvlIndex);
    }

    // CHARGEMENT DU NIVEAU                                        
    void loadLevel(int n) {
        _levelIndex = n;
        String[] lines = loadStrings("data/lvl/" + n + ".txt");

        if (lines == null || lines.length == 0) {
            println("[Board] ERREUR : data/lvl/" + n + ".txt introuvable ou vide.");
            _nbRows = ROWS;
            _nbCols = COLS;
            _cells  = new TypeCells[_nbRows][_nbCols];
            fillEmpty();
            return;
        }

        _nbRows = lines.length;
        _nbCols = lines[0].length();
        _cells  = new TypeCells[_nbRows][_nbCols];
        parseCells(lines);

        println("[Board] Niveau " + n + " chargé : " + _nbCols + " cols × " + _nbRows + " rows");
    }

    void fillEmpty() {
        for (int r = 0; r < _nbRows; r++)
            for (int c = 0; c < _nbCols; c++)
                _cells[r][c] = TypeCells.Empty;
    }

    void parseCells(String[] lines) {
        for (int row = 0; row < _nbRows; row++) {
            String line = (row < lines.length) ? lines[row] : "";
            for (int col = 0; col < _nbCols; col++) {
                char ch = (col < line.length()) ? line.charAt(col) : 'X';
                _cells[row][col] = charToType(ch);
            }
        }
    }

    TypeCells charToType(char c) {
        switch (c) {
            case 'W': return TypeCells.Wall;
            case 'P': return TypeCells.Player;
            case 'E': return TypeCells.Enemy;
            case 'C': return TypeCells.Crate;
            case 'D': return TypeCells.Door;
            case 'B': return TypeCells.Explosive;
            case 'R': return TypeCells.Rolling;
            case 'H': return TypeCells.HiddenWall;
            case 'V': return TypeCells.VerticalWall;
            case 'O': return TypeCells.HorizontalWall;
            default : return TypeCells.Empty;
        }
    }

    // API PUBLIQUE (P1 collisions, P2 entités)

    TypeCells getCell(int row, int col) {
        if (row < 0 || row >= _nbRows || col < 0 || col >= _nbCols)
            return TypeCells.Wall;
        return _cells[row][col];
    }

    /** Vrai si la cellule bloque les balles et les entités. **/
    boolean isSolid(int row, int col) {
        TypeCells t = getCell(row, col);
        return t == TypeCells.Wall
            || t == TypeCells.HiddenWall
            || t == TypeCells.VerticalWall
            || t == TypeCells.HorizontalWall;
    }

    /** Vrai si la cellule est un spawn joueur. */
    boolean isPlayerSpawn(int row, int col) {
        return getCell(row, col) == TypeCells.Player;
    }

    /** Vrai si la cellule est un spawn ennemi. */
    boolean isEnemySpawn(int row, int col) {
        return getCell(row, col) == TypeCells.Enemy;
    }

    // CONVERSIONS

    /** Coordonnée X pixel -> colonne de grille (arrondi vers le bas). */
    int pixelToCol(float px) {
        return (int)((px - GRID_X) / CELL_SIZE);
    }

    /** Coordonnée Y pixel -> ligne de grille (arrondi vers le bas). */
    int pixelToRow(float py) {
        return (int)((py - GRID_Y) / CELL_SIZE);
    }

    /** Colonne -> coordonnée X du bord gauche de la cellule (pixel). */
    float colToX(int col) { return GRID_X + col * CELL_SIZE; }

    /** Ligne -> coordonnée Y du bord haut de la cellule (pixel). */
    float rowToY(int row) { return GRID_Y + row * CELL_SIZE; }

    /** Centre X d'une cellule en pixels. */
    float cellCenterX(int col) { return colToX(col) + CELL_SIZE * 0.5; }

    /** Centre Y d'une cellule en pixels. */
    float cellCenterY(int row) { return rowToY(row) + CELL_SIZE * 0.5; }


    void setup() {
        background(0);
        drawBackground();
    }

    void update() {
        drawBackground();
        drawCells();
    }

    void drawBackground() {
        if (_bg != null) {
            image(_bg, GRID_X, GRID_Y,
                  COLS * CELL_SIZE,
                  ROWS * CELL_SIZE + HUD_HEIGHT);
        }
    }

    void drawCells() {
        for (int row = 0; row < _nbRows; row++) {
            for (int col = 0; col < _nbCols; col++) {
                TypeCells t = _cells[row][col];

                if (t == TypeCells.Wall) {
                    drawScaffold(col, row);
                }
                /** Autre types qui arriveront dans le futur */
            }
        }
    }

    void drawScaffold(int col, int row) {
        float x = colToX(col);
        float y = rowToY(row);

        if (_blockSprite != null) {
            image(_blockSprite, x, y, CELL_SIZE, CELL_SIZE);
        } else {
            drawScaffoldProcedural(x, y);
        }
    }

    // Fallback
    void drawScaffoldProcedural(float x, float y) {
        float s = CELL_SIZE;
        fill(15);
        noStroke();
        rect(x, y, s, s);
        stroke(50);
        strokeWeight(2.5);
        line(x + 3,     y + 3,     x + s - 3, y + s - 3);
        line(x + s - 3, y + 3,     x + 3,     y + s - 3);
        noFill();
        stroke(65);
        strokeWeight(2);
        rect(x + 1, y + 1, s - 2, s - 2);
        fill(75);
        noStroke();
        float rv = 4;
        ellipse(x + 6,     y + 6,     rv, rv);
        ellipse(x + s - 6, y + 6,     rv, rv);
        ellipse(x + 6,     y + s - 6, rv, rv);
        ellipse(x + s - 6, y + s - 6, rv, rv);

        strokeWeight(1);
    }
}
