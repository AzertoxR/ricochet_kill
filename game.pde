enum GameState {
  PLAYING, WIN, LOSE
}

class Game {

  // Elements principaux de la partie en cours
  Board _board;
  Weapon _weapon;
  Player _player;

  ArrayList<Enemy> _enemies = new ArrayList<Enemy>();
  ArrayList<Bullet> _bullets = new ArrayList<Bullet>();

  int _n_lvl = 1;
  String _levelFile = "1.txt";
  int _score = 0;
  GameState _state = GameState.PLAYING;

  boolean _canShoot = true;
  boolean _winHighscoreChecked = false;
  boolean _winHighscoreQualified = false;
  boolean _winHighscoreSaved = false;
  String _highscorePseudo = "";


  Game() {
    this(1);
  }


  Game(int levelIndex) {
    startLevel(levelIndex);
  }


  Game(String levelFile) {
    startLevel(levelFile);
  }


  void startLevel(int levelIndex) {
    // Demarre un niveau depuis son numero
    _n_lvl = levelIndex;
    _levelFile = str(levelIndex) + ".txt";
    initializeFromBoard(new Board(levelIndex));
  }


  void startLevel(String levelFile) {
    _levelFile = levelFile;
    _n_lvl = levelIndexFromFile(levelFile);
    initializeFromBoard(new Board(levelFile));
  }


  void initializeFromBoard(Board board) {
    // Remet tous les objets dans leur etat de debut de niveau
    _board = board;
    _enemies.clear();
    _bullets.clear();
    _score = 0;
    _state = GameState.PLAYING;
    _canShoot = true;
    _winHighscoreChecked = false;
    _winHighscoreQualified = false;
    _winHighscoreSaved = false;
    _highscorePseudo = "";
    
    PVector pSpawn = _board.getPlayerSpawn();

    _player = new Player((int)pSpawn.x, (int)pSpawn.y);
    _weapon = new Weapon(pSpawn.x, pSpawn.y, 10);

    ArrayList<PVector> enemySpawns = _board.getEnemySpawns();

    for (PVector spawn : enemySpawns) {
      _enemies.add(new Enemy(spawn.x, spawn.y));
    }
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


  void setup() {
    _board.setup();
  }


  void update() {
    // Boucle principale : logique, affichage, puis ecrans de fin
    _board.update();
    
    checkExplosionDamage();
    checkRollingDamage();

    _player.drawIt();
    _weapon.update();

    for (Enemy e : _enemies) {
      e.updateRagdoll();
      e.drawIt();
    }

    // on part de la fin pour pouvoir supprimer les balles sans bug
    for (int i = _bullets.size() - 1; i >= 0; i--) {
      Bullet b = _bullets.get(i);

      b.update(_board, _enemies);
      b.display();

      if (!b.alive) {
        _bullets.remove(i);
      }
    }

    if (_state == GameState.PLAYING) {
      checkWinLose();
    }

    updateScore();
    drawHUD();

    if (_state == GameState.WIN) {
      drawWinScreen();
    } else if (_state == GameState.LOSE) {
      drawLoseScreen();
    }
  }


  void drawPaused() {
    _board.drawSnapshot();

    _player.drawIt();
    _weapon.drawIt();

    for (Enemy e : _enemies) {
      e.drawIt();
    }

    for (Bullet b : _bullets) {
      b.display();
    }

    drawHUD();
  }


  void checkWinLose() {
    boolean allDead = true;

    for (Enemy e : _enemies) {
      if (e.alive) {
        allDead = false;
        break;
      }
    }

    if (allDead) {
      updateScore();
      _state = GameState.WIN;
      prepareWinHighscore();
      return;
    }

    // on attend que les balles aient fini de bouger avant de perdre
    if (!_weapon.hasAmmo() && _bullets.size() == 0) {
      _state = GameState.LOSE;
    }
  }


  void updateScore() {
    int deadEnemies = 0;

    for (Enemy e : _enemies) {
      if (!e.alive) {
        deadEnemies++;
      }
    }

    _score = deadEnemies * 100;
  }


  void prepareWinHighscore() {
    // On ne verifie le highscore qu'une seule fois par victoire
    if (_winHighscoreChecked) return;

    _winHighscoreQualified = _menu._hs_menu.is_highscore(_score);
    _winHighscoreChecked = true;
  }


  void keyPressed() {
    if (_state != GameState.WIN || !_winHighscoreQualified || _winHighscoreSaved) return;

    if (key == ENTER || key == RETURN) {
      _menu._hs_menu.save_score(_highscorePseudo, _score);
      _winHighscoreSaved = true;
      return;
    }

    if (key == BACKSPACE) {
      if (_highscorePseudo.length() > 0) {
        _highscorePseudo = _highscorePseudo.substring(0, _highscorePseudo.length() - 1);
      }
      return;
    }

    if (key == DELETE || key == CODED) return;

    if (_highscorePseudo.length() < 12 && isPseudoChar(key)) {
      _highscorePseudo += key;
    }
  }


  boolean isPseudoChar(char c) {
    return (c >= 'a' && c <= 'z')
        || (c >= 'A' && c <= 'Z')
        || (c >= '0' && c <= '9')
        || c == ' '
        || c == '_'
        || c == '-';
  }


  void shoot(float mx, float my) {
    // Cree une balle orientee vers la position de la souris
    if (_state != GameState.PLAYING) return;

    if (!_weapon.shoot()) return;

    _sound.playShoot();

    float angle = atan2(
      my - _player._cellY,
      mx - _player._cellX
    );

    _bullets.add(new Bullet(_player._cellX, _player._cellY, angle));
  }


  void handleShoot() {
    shoot(mouseX, mouseY);
  }


  void mousePressed() {
    // sinon le clic sur "jouer" peut aussi tirer
    if (_canShoot) {
      _canShoot = false;
      return;
    }

    handleShoot();
  }


  void drawHUD() {
    fill(255);
    noStroke();
    textSize(20);
    textAlign(LEFT, TOP);

    text("Munitions : " + _weapon.getAmmo(), GRID_X + 20, GRID_Y + 20);

    textAlign(RIGHT, TOP);
    text("Score : " + _score, GRID_X + WINDOW_W - 20, GRID_Y + 20);
  }


  void drawWinScreen() {
    fill(0, 180, 0, 200);
    rect(0, 0, width, height);  
   
    fill(255);
    textSize(72);
    textAlign(CENTER, CENTER);
    text("Ti un tigre le sang !", width / 2, height / 2 - 40);

    textSize(28);
    text("Tu les as tous marave bien chourave", width / 2, height / 2 + 40);

    drawHighscorePrompt();
  }


  void drawHighscorePrompt() {
    if (!_winHighscoreChecked) return;

    fill(255);
    textAlign(CENTER, CENTER);

    if (_winHighscoreSaved) {
      textSize(30);
      text("Score sauvegarde !", width / 2, height / 2 + 105);
      return;
    }

    if (_winHighscoreQualified) {
      textSize(30);
      text("Nouveau meilleur score : " + _score, width / 2, height / 2 + 105);

      textSize(26);
      text("Pseudo : " + _highscorePseudo + "_", width / 2, height / 2 + 145);

      textSize(20);
      text("Appuie sur Entree pour sauvegarder", width / 2, height / 2 + 180);
    } else {
      textSize(26);
      text("Score : " + _score, width / 2, height / 2 + 105);
    }
  }


  void drawLoseScreen() {
    fill(180, 0, 0, 200);
    rect(0, 0, width, height);

    fill(255);
    textSize(72);
    textAlign(CENTER, CENTER);
    text("Espece de hmar", width / 2, height / 2 - 40);

    textSize(28);
    text("Tu as fini toutes les munitions comme un guignol", width / 2, height / 2 + 40);
  }
  
  void checkExplosionDamage() {
    // Les explosifs tuent les ennemis presents dans leur rayon
    ArrayList<ExplosiveObject> explosives = _board.getExplosives();
  
    for (ExplosiveObject ex : explosives) {
      if (!ex.isExploding()) continue;
  
      for (Enemy e : _enemies) {
        if (!e.alive) continue;
  
        float d = dist(ex._x, ex._y, e.x, e.y);
  
        if (d < ex.getExplosionRadius()) {
          PVector dir = new PVector(e.x - ex._x, e.y - ex._y);
          dir.normalize();
          e.die(dir.x * 3, dir.y * 3);
        }
      }
    }
  }
  
  
  void checkRollingDamage() {
    // Les objets roulants actifs peuvent aussi eliminer les ennemis
    ArrayList<RollingObject> rollers = _board.getRollers();
  
    for (RollingObject r : rollers) {
      if (!r._active) continue;
  
      for (Enemy e : _enemies) {
        if (!e.alive) continue;
  
        float d = dist(r._x, r._y, e.x, e.y);
  
        if (d < r._radius + 18) {
          PVector dir = new PVector(e.x - r._x, e.y - r._y);
          dir.normalize();
          e.die(dir.x * 2, dir.y * 2);
        }
      }
    }
  }
}
