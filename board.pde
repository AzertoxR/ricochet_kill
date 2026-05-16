// Convention .txt :
//   W  Wall staticlayer
//   X  Empty
//   P  Player                 
//   E  Enemy              
//   C  Crate         
//   D  Door          
//   B  Explosive             
//   R  Rolling              
//   H  HiddenWall
//   V  VerticalWall
//   O  HorizontalWall
//
//   - P1 appelle rollingObj.applyImpulse(vx, vy) au contact balle
//   - P1 parcourt board.getExplosives(), appelle barrel.explode()
//   - P1 lit barrel.getExplosionRadius() / isExploding() pour zone
//   - P2 lit board.getRollers() / board.getExplosives() pour dégâts

enum TypeCells {
    Empty,
    Wall,
    Player,
    Enemy,
    Crate,
    Door,
    Explosive,
    Rolling,
    HiddenWall,
    VerticalWall,
    HorizontalWall
}

class Board {

    // Assets
    PImage    _bg;
    PImage    _blockSprite;

    // Buffer statique (fond + blocs Wall)
    PGraphics _staticLayer;

    TypeCells[][] _cells;
    int _nbRows;
    int _nbCols;
    int _levelIndex;
    String _levelFile;

    // R B C converties en X dès le parsing ;
    ArrayList<RollingObject>   _rollers;
    ArrayList<ExplosiveObject> _explosives;
    ArrayList<Crate>           _crates;

    Board(int lvlIndex) {
        this(str(lvlIndex) + ".txt", lvlIndex);
    }

    Board(String levelFile) {
        _bg          = loadImage("img/background.png");
        _blockSprite = loadImage("img/right_wall.png");
        _rollers     = new ArrayList<RollingObject>();
        _explosives  = new ArrayList<ExplosiveObject>();
        _crates      = new ArrayList<Crate>();
        loadLevel(levelFile, levelIndexFromFile(levelFile));
    }

    Board(String levelFile, int lvlIndex) {
        _bg          = loadImage("img/background.png");
        _blockSprite = loadImage("img/right_wall.png");
        _rollers     = new ArrayList<RollingObject>();
        _explosives  = new ArrayList<ExplosiveObject>();
        _crates      = new ArrayList<Crate>();
        loadLevel(levelFile, lvlIndex);
    }

    void loadLevel(int n) {
        loadLevel(str(n) + ".txt", n);
    }

    void loadLevel(String levelFile, int n) {
        _levelIndex = n;
        _levelFile = levelFile;
        _rollers.clear();
        _explosives.clear();
        _crates.clear();

        String[] lines = loadStrings("data/lvl/" + levelFile);

        if (lines == null || lines.length == 0) {
            println("[Board] ERREUR : data/lvl/" + levelFile + " introuvable.");
            _nbRows = ROWS;
            _nbCols = COLS;
            _cells  = new TypeCells[_nbRows][_nbCols];
            fillEmpty();
            bakeStaticLayer();
            return;
        }

        _nbRows = lines.length;
        _nbCols = lines[0].length();
        _cells  = new TypeCells[_nbRows][_nbCols];
        parseCells(lines);

        println("[Board] Niveau " + n + " : " + _nbCols + "×" + _nbRows
            + " | rollers=" + _rollers.size()
            + " | explosives=" + _explosives.size()
            + " | crates=" + _crates.size());

        bakeStaticLayer();
    }

    int levelIndexFromFile(String levelFile) {
        String name = levelFile;
        int dot = name.lastIndexOf('.');
        if (dot > 0) {
            name = name.substring(0, dot);
        }

        try {
            return Integer.parseInt(name);
        } catch (Exception e) {
            return 1;
        }
    }

    void fillEmpty() {
        for (int r = 0; r < _nbRows; r++)
            for (int c = 0; c < _nbCols; c++)
                _cells[r][c] = TypeCells.Empty;
    }

    // Parse + spawn des objets dynamiques 
    void parseCells(String[] lines) {
        for (int row = 0; row < _nbRows; row++) {
            String line = (row < lines.length) ? lines[row] : "";
            for (int col = 0; col < _nbCols; col++) {
                char ch = (col < line.length()) ? line.charAt(col) : 'X';
                TypeCells t = charToType(ch);

                if (t == TypeCells.Rolling) {
                    // Spawn centré sur la cellule, cellule → Empty
                    float cx = colToX(col) + CELL_SIZE * 0.5;
                    float cy = rowToY(row) + CELL_SIZE * 0.5;
                    _rollers.add(new RollingObject(cx, cy, this));
                    _cells[row][col] = TypeCells.Empty;

                } else if (t == TypeCells.Explosive) {
                    float cx = colToX(col) + CELL_SIZE * 0.5;
                    float cy = rowToY(row) + CELL_SIZE * 0.5;
                    _explosives.add(new ExplosiveObject(cx, cy));
                    _cells[row][col] = TypeCells.Empty;

                } else if (t == TypeCells.Crate) {
                    float cx = colToX(col) + CELL_SIZE * 0.5;
                    float cy = rowToY(row) + CELL_SIZE * 0.5;
                    _crates.add(new Crate(cx, cy));
                    _cells[row][col] = TypeCells.Empty;

                } else {
                    _cells[row][col] = t;
                }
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

    // API

    // Renvoie le type d'une cellule. Hors-grille -> Wall (bords solides).
    TypeCells getCell(int row, int col) {
        if (row < 0 || row >= _nbRows || col < 0 || col >= _nbCols)
            return TypeCells.Wall;
        return _cells[row][col];
    }

    // Vrai si la cellule bloque balles et entités.
    boolean isSolid(int row, int col) {
        TypeCells t = getCell(row, col);
        return t == TypeCells.Wall
            || t == TypeCells.HiddenWall
            || t == TypeCells.VerticalWall
            || t == TypeCells.HorizontalWall;
    }

    boolean isPlayerSpawn(int row, int col) {
        return getCell(row, col) == TypeCells.Player;
    }

    boolean isEnemySpawn(int row, int col) {
        return getCell(row, col) == TypeCells.Enemy;
    }

    // P1 appelle applyImpulse()
    ArrayList<RollingObject> getRollers() { return _rollers; }

    // P1 appelle explode() sur les éléments de cette liste.
    ArrayList<ExplosiveObject> getExplosives() { return _explosives; }

    // P1 appelle hit() sur les caisses touchées ; lit la bbox via get*() pour rebond.
    ArrayList<Crate> getCrates() { return _crates; }

    int   pixelToCol(float px) { return floor((px - GRID_X) / CELL_SIZE); }
    int   pixelToRow(float py) { return floor((py - GRID_Y) / CELL_SIZE); }
    float colToX(int col)      { return GRID_X + col * CELL_SIZE; }
    float rowToY(int row)      { return GRID_Y + row * CELL_SIZE; }
    float cellCenterX(int col) { return colToX(col) + CELL_SIZE * 0.5; }
    float cellCenterY(int row) { return rowToY(row) + CELL_SIZE * 0.5; }

    // staticLayer
    // Pré-rend fond + blocs Wall dans _staticLayer.
    // Appelé par loadLevel(). Rappeler si cellule détruite.
    void bakeStaticLayer() {
      int canvasW = WINDOW_W;
      int canvasH = WINDOW_H;
    
      _staticLayer = createGraphics(canvasW, canvasH);
      _staticLayer.beginDraw();
    
      _staticLayer.background(0);
    
      if (_bg != null) {
        _staticLayer.image(_bg, 0, 0, canvasW, canvasH);
      }
    
      for (int row = 0; row < _nbRows; row++) {
        for (int col = 0; col < _nbCols; col++) {
          if (_cells[row][col] == TypeCells.Wall) {
            bakeScaffold(_staticLayer, col, row);
          }
        }
      }
    
      _staticLayer.endDraw();
    }

    void setup() { }
  
    void update() {
        if (_staticLayer != null){
            image(_staticLayer, GRID_X, GRID_Y);
        }
        // Objets roulants
        for (int i = _rollers.size() - 1; i >= 0; i--) {
            RollingObject r = _rollers.get(i);
            r.update();
            r.draw();
            if (!r._active) _rollers.remove(i);
        }

        // Barils explosifs
        for (int i = _explosives.size() - 1; i >= 0; i--) {
            ExplosiveObject e = _explosives.get(i);
            e.update();
            e.draw();
            if (e.isDone()) _explosives.remove(i);
        }

        // Caisses destructibles
        for (int i = _crates.size() - 1; i >= 0; i--) {
            Crate c = _crates.get(i);
            c.update();
            c.draw();
            if (c.isDone()) _crates.remove(i);
        }
    }

    void drawSnapshot() {
        if (_staticLayer != null){
            image(_staticLayer, GRID_X, GRID_Y);
        }

        for (RollingObject r : _rollers) {
            r.draw();
        }

        for (ExplosiveObject e : _explosives) {
            e.draw();
        }

        for (Crate c : _crates) {
            c.draw();
        }
    }

    void bakeScaffold(PGraphics pg, int col, int row) {
      float x = col * CELL_SIZE;
      float y = row * CELL_SIZE;
    
      if (_blockSprite != null) {
        pg.image(_blockSprite, x, y, CELL_SIZE, CELL_SIZE);
      } else {
        bakeScaffoldProcedural(pg, x, y);
      }
    }

    void bakeScaffoldProcedural(PGraphics pg, float x, float y) {
        float s = CELL_SIZE;

        pg.fill(15); pg.noStroke();
        pg.rect(x, y, s, s);

        pg.stroke(50); pg.strokeWeight(2.5);
        pg.line(x + 3,     y + 3,     x + s - 3, y + s - 3);
        pg.line(x + s - 3, y + 3,     x + 3,     y + s - 3);

        pg.noFill(); pg.stroke(65); pg.strokeWeight(2);
        pg.rect(x + 1, y + 1, s - 2, s - 2);

        pg.fill(75); pg.noStroke();
        float rv = 3;
        pg.ellipse(x + 5,     y + 5,     rv, rv);
        pg.ellipse(x + s - 5, y + 5,     rv, rv);
        pg.ellipse(x + 5,     y + s - 5, rv, rv);
        pg.ellipse(x + s - 5, y + s - 5, rv, rv);

        pg.strokeWeight(1);
    }
    PVector getPlayerSpawn() {
      for (int row = 0; row < _nbRows; row++) {
        for (int col = 0; col < _nbCols; col++) {
          if (isPlayerSpawn(row, col)) {
            return new PVector(cellCenterX(col), cellCenterY(row));
          }
        }
      }
      return new PVector(width / 2, height / 2);
    }
    
   ArrayList<PVector> getEnemySpawns() {ArrayList<PVector> spawns = new ArrayList<PVector>();
  
    for (int row = 0; row < _nbRows; row++) {
      for (int col = 0; col < _nbCols; col++) {
        if (isEnemySpawn(row, col)) {
          spawns.add(new PVector(cellCenterX(col), cellCenterY(row)));
        }
      }
    }
  
    return spawns;
  }
}
