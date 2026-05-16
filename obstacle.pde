class RollingObject {

  float _x, _y;
  float _vx = 0;
  float _vy = 0;

  boolean _active = true;

  RollingObject(float x, float y, Board b) {
    _x = x;
    _y = y;
  }

  void update() {
    _x += _vx;
    _y += _vy;

    // frottement
    _vx *= 0.94;
    _vy *= 0.94;

    if (abs(_vx) < 0.05) _vx = 0;
    if (abs(_vy) < 0.05) _vy = 0;
  }

  void draw() {
    fill(200);
    stroke(80);
    strokeWeight(2);
    ellipse(_x, _y, 24, 24);

    noStroke();
    fill(120);
    ellipse(_x - 4, _y - 4, 6, 6);
  }

  void applyImpulse(float vx, float vy) {
    // on réduit la force sinon l'objet part trop vite
    _vx += vx * 0.45;
    _vy += vy * 0.45;
  }
}


class ExplosiveObject {

  float _x, _y;

  boolean _exploding = false;
  boolean _done = false;

  int _timer = 0;
  int _duration = 25;

  float _radius = 100;

  ExplosiveObject(float x, float y) {
    _x = x;
    _y = y;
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

    if (_exploding) {
      float progress = (float)_timer / _duration;
      float r = _radius * progress;

      noStroke();

      // cercle d'explosion
      fill(255, 120, 0, 170 - progress * 150);
      ellipse(_x, _y, r * 2, r * 2);

      // coeur de l'explosion
      fill(255, 230, 80, 220 - progress * 180);
      ellipse(_x, _y, r, r);

    } else {
      // baril pas encore explosé
      fill(255, 140, 0);
      stroke(120, 60, 0);
      strokeWeight(2);
      rect(_x - 12, _y - 12, 24, 24);

      fill(255, 220, 0);
      noStroke();
      ellipse(_x, _y, 8, 8);
    }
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

  void explode() {
    if (_exploding) return;

    _exploding = true;
    _timer = 0;
  }
}


class Crate {

  float _x, _y;

  int _life = 2;
  boolean _broken = false;
  boolean _done = false;

  int _timer = 0;

  Crate(float x, float y) {
    _x = x;
    _y = y;
  }

  void update() {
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

    // caisse normale
    fill(150, 80, 40);
    stroke(90, 45, 20);
    strokeWeight(2);
    rect(_x - 15, _y - 15, 30, 30);

    // petites planches
    line(_x - 15, _y - 5, _x + 15, _y - 5);
    line(_x - 15, _y + 5, _x + 15, _y + 5);
    line(_x - 5, _y - 15, _x - 5, _y + 15);
    line(_x + 5, _y - 15, _x + 5, _y + 15);
  }

  void drawBreakEffect() {
    float a = 255 - _timer * 10;

    noStroke();
    fill(150, 80, 40, a);

    // morceaux qui partent un peu dans tous les sens
    rect(_x - 20 - _timer * 0.5, _y - 10 - _timer * 0.3, 10, 10);
    rect(_x + 10 + _timer * 0.4, _y - 12 - _timer * 0.2, 10, 10);
    rect(_x - 8 - _timer * 0.2, _y + 10 + _timer * 0.4, 10, 10);
    rect(_x + 8 + _timer * 0.3, _y + 8 + _timer * 0.5, 10, 10);
  }

  boolean isDone() {
    return _done;
  }

  void hit() {
    if (_broken) return;

    _life--;

    if (_life <= 0) {
      _broken = true;
      _timer = 0;
    }
  }
}
