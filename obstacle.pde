class RollingObject {

  float _x;
  float _y;
  boolean _active = true;

  RollingObject(float x, float y, Board b) {
    _x = x;
    _y = y;
  }

  void update() {
  }

  void draw() {
    fill(255, 0, 0);
    ellipse(_x, _y, 20, 20);
  }

  void applyImpulse(float vx, float vy) {
  }
}

class ExplosiveObject {

  float _x;
  float _y;

  ExplosiveObject(float x, float y) {
    _x = x;
    _y = y;
  }

  void update() {
  }

  void draw() {
    fill(255, 150, 0);
    rect(_x - 10, _y - 10, 20, 20);
  }

  boolean isDone() {
    return false;
  }

  boolean isExploding() {
    return false;
  }

  float getExplosionRadius() {
    return 100;
  }

  void explode() {
  }
}

class Crate {

  float _x;
  float _y;

  Crate(float x, float y) {
    _x = x;
    _y = y;
  }

  void update() {
  }

  void draw() {
    fill(150, 80, 40);
    rect(_x - 15, _y - 15, 30, 30);
  }

  boolean isDone() {
    return false;
  }

  void hit() {
  }
}
