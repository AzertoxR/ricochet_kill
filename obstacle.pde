class RollingObject {

  float _x, _y;

  // vitesse actuelle
  float _vx = 0;
  float _vy = 0;

  // taille du baril
  float _radius = 18;

  boolean _active = true;

  Board _board;


  RollingObject(float x, float y, Board b) {

    _x = x;
    _y = y;

    _board = b;
  }


  void update() {

    if (!_active) return;

    // gravité
    _vy += 0.45;

    float nextX = _x + _vx;
    float nextY = _y + _vy;

    // collision horizontale
    if (isSolidAt(nextX, _y)) {

      // petit rebond
      _vx *= -0.4;

    } else {

      _x = nextX;
    }

    // collision avec le sol
    if (isSolidAt(_x, nextY + _radius)) {

      // amortissement vertical
      _vy *= -0.2;

      // évite les mini rebonds infinis
      if (abs(_vy) < 1) {
        _vy = 0;
      }

      // frottements
      _vx *= 0.96;

    } else {

      _y = nextY;
    }

    // stop le mouvement si trop lent
    if (abs(_vx) < 0.05) {
      _vx = 0;
    }
  }


  void draw() {

    pushStyle();

    fill(120, 80, 40);

    stroke(60);
    strokeWeight(2);

    ellipse(_x, _y, _radius * 2, _radius * 2);

    // détails visuels pour voir la rotation
    line(_x - _radius, _y, _x + _radius, _y);
    line(_x, _y - _radius, _x, _y + _radius);

    popStyle();
  }


  void applyImpulse(float vx, float vy) {

    // le baril prend une partie de la force de la balle
    _vx += vx * 0.55;
    _vy += vy * 0.25;
  }


  boolean isSolidAt(float px, float py) {

    int row = _board.pixelToRow(py);
    int col = _board.pixelToCol(px);

    return _board.isSolid(row, col);
  }
}



class ExplosiveObject {

  float _x, _y;

  boolean _exploding = false;
  boolean _done = false;

  int _timer = 0;

  // durée visuelle de l'explosion
  int _duration = 30;

  // rayon de dégâts
  float _radius = 130;


  ExplosiveObject(float x, float y) {

    _x = x;

    // descend un peu la TNT pour qu'elle soit "posée"
    _y = y + 10;
  }


  void update() {

    if (_exploding) {

      _timer++;

      if (_timer > _duration) {
        _done = true;
      }
    }
  }


  void draw() {

    if (_done) return;

    pushStyle();

    if (_exploding) {
      _sound.playExplosion();
      float progress = (float)_timer / _duration;

      float r = _radius * progress;

      noStroke();

      // cercle principal
      fill(255, 120, 0, 180 - progress * 150);
      ellipse(_x, _y, r * 2, r * 2);

      // centre plus lumineux
      fill(255, 230, 80, 220 - progress * 180);
      ellipse(_x, _y, r, r);

    } else {

      // TNT
      rectMode(CENTER);

      fill(180, 30, 30);

      stroke(80, 0, 0);
      strokeWeight(3);

      rect(_x, _y, 42, 34);

      // texte TNT
      fill(255);

      textAlign(CENTER, CENTER);
      textSize(14);

      text("TNT", _x, _y);
    }

    popStyle();
  }


  void explode() {

    if (_exploding) return;

    _exploding = true;

    _timer = 0;
  }


  boolean isDone() {
    return _done;
  }


  boolean isExploding() {
    return _exploding;
  }


  float getExplosionRadius() {
    return _radius;
  }
}



class Crate {

  float _x, _y;

  // nombre de coups avant destruction
  int _life = 2;

  boolean _broken = false;
  boolean _done = false;

  int _timer = 0;


  Crate(float x, float y) {

    _x = x;
    _y = y;
  }


  void update() {

    // animation de destruction
    if (_broken) {

      _timer++;

      if (_timer > 20) {
        _done = true;
      }
    }
  }


  void draw() {

    if (_done) return;

    if (_broken) {

      drawBreakEffect();
      return;
    }

    pushStyle();

    // caisse principale
    fill(150, 80, 40);

    stroke(90, 45, 20);
    strokeWeight(2);

    rect(_x - 15, _y - 15, 30, 30);

    // petites planches
    line(_x - 15, _y - 5, _x + 15, _y - 5);
    line(_x - 15, _y + 5, _x + 15, _y + 5);

    line(_x - 5, _y - 15, _x - 5, _y + 15);
    line(_x + 5, _y - 15, _x + 5, _y + 15);

    popStyle();
  }


  void drawBreakEffect() {

    float a = 255 - _timer * 10;

    pushStyle();

    noStroke();

    fill(150, 80, 40, a);

    // petits morceaux qui partent
    rect(_x - 20 - _timer * 0.5, _y - 10 - _timer * 0.3, 10, 10);
    rect(_x + 10 + _timer * 0.4, _y - 12 - _timer * 0.2, 10, 10);

    rect(_x - 8 - _timer * 0.2, _y + 10 + _timer * 0.4, 10, 10);
    rect(_x + 8 + _timer * 0.3, _y + 8 + _timer * 0.5, 10, 10);

    popStyle();
  }


  boolean isDone() {
    return _done;
  }


  void hit() {

    if (_broken) return;

    _life--;

    // casse après assez de dégâts
    if (_life <= 0) {

      _broken = true;

      _timer = 0;
    }
  }
}
