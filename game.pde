class Game {
  Board _board;
  int _n_lvl = 1;

  ArrayList<Bullet> _bullets = new ArrayList<Bullet>();

  // spawn provisoire (en attendant Player)
  float _playerX = 120;
  float _playerY = 900;

  Game(){
    _board = new Board(_n_lvl);
  }

  void setup(){
    _board.setup();
  }

  void update(){
    _board.update();

    // update + display des balles
    for (int i = _bullets.size()-1; i >= 0; i--) {
      Bullet b = _bullets.get(i);
      b.update();
      b.display();
      if (!b.alive) _bullets.remove(i);
    }

    // draw player placeholder
    fill(0);
    circle(_playerX, _playerY, 14);
  }

  void shoot(float mx, float my) {
    float angle = atan2(my - _playerY, mx - _playerX);
    _bullets.add(new Bullet(_playerX, _playerY, angle));
  }
}
