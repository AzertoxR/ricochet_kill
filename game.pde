class Game {

  // Plateau / niveau
  Board _board;

  // Arme du joueur
  Weapon _weapon;

  // Joueur
  Player _player;

  // Ennemi principal
  Enemy _enemy;

  // Numéro du niveau actuel
  int _n_lvl = 1;

  // Nombre de munitions restantes
  int maxBullets = 3;

  // État victoire
  boolean _victory = false;

  // État défaite
  boolean _gameOver = false;

  // Liste des balles actives
  ArrayList<Bullet> _bullets = new ArrayList<Bullet>();


  // Constructeur
  Game() {

    // Création du plateau
    _board = new Board(_n_lvl);

    // Création du joueur
    _player = new Player(width / 2, height / 2);

    // Création de l’arme
    _weapon = new Weapon(width / 2, height / 2);

    // Création de l’ennemi
    _enemy = new Enemy(width / 3, height / 3);
  }


  // Setup du jeu
  void setup() {
    _board.setup();
  }


  // Boucle principale du jeu
  void update() {

    // Affichage du plateau
    _board.update();

    // Si victoire -> écran victoire
    if (_victory) {
      drawVictory();
      return;
    }

    // Si défaite -> écran game over
    if (_gameOver) {
      drawGameOver();
      return;
    }

    // Affichage joueur
    _player.drawIt();

    // Affichage ennemi si vivant
    if (_enemy != null && _enemy.alive) {
      _enemy.drawIt();
    }

    // Mise à jour de l’arme
    _weapon.update();


    // Boucle des balles
    for (int i = _bullets.size() - 1; i >= 0; i--) {

      // Récupération balle
      Bullet b = _bullets.get(i);

      // Update balle
      b.update(_board, _enemy);

      // Affichage balle
      b.display();

      // Si ennemi mort -> victoire
      if (_enemy != null && !_enemy.alive) {
        _victory = true;
      }

      // Suppression balle morte
      if (!b.alive) {
        _bullets.remove(i);
      }
    }

    // Affichage des munitions
    drawAmmo();


    // Condition de défaite :
    // plus de munitions ET plus de balles à l’écran
    if (maxBullets <= 0 &&
        _bullets.size() == 0 &&
        !_victory) {

      _gameOver = true;
    }
  }


  // Fonction de tir
  void shoot(float mx, float my) {

    // Empêche de tirer après victoire/défaite
    if (_victory || _gameOver) return;

    // Plus de munitions
    if (maxBullets <= 0) return;

    // Calcul angle souris -> joueur
    float angle = atan2(
      my - _player._cellY,
      mx - _player._cellX
    );

    // Création balle
    _bullets.add(
      new Bullet(
        _player._cellX,
        _player._cellY,
        angle
      )
    );

    // Retire une munition
    maxBullets--;
  }


  // Détection clic souris
  void mousePressed() {
    shoot(mouseX, mouseY);
  }


  // Affichage du nombre de munitions
  void drawAmmo() {

    fill(255);

    textAlign(LEFT, TOP);
    textSize(24);

    text("Munitions : " + maxBullets, 20, 20);
  }


  // Écran victoire
  void drawVictory() {

    fill(255);

    textAlign(CENTER, CENTER);
    textSize(64);

    text("VICTOIRE", width / 2, height / 2);
  }


  // Écran défaite
  void drawGameOver() {

    fill(255, 0, 0);

    textAlign(CENTER, CENTER);
    textSize(64);

    text("GAME OVER", width / 2, height / 2);
  }
}
