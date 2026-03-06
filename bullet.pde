class Bullet {

  float x, y;
  float vx, vy;
  int bounceCount = 0;
  int maxBounce = 5;
  float speed = 8;
  float radius = 5;

  boolean alive = true;

  Bullet(float startX, float startY, float angle) {
    x = startX;
    y = startY;

    vx = cos(angle) * speed;
    vy = sin(angle) * speed;
  }

  void update() {
    if (!alive) return;

    x += vx;
    y += vy;

    checkWallCollision();
  }

  void display() {
    if (!alive) return;

    fill(0);
    circle(x, y, radius * 2);
  }

  void checkWallCollision() {

    boolean bounced = false;

    if (x < radius || x > width - radius) {
      vx *= -1;
      bounced = true;
    }

    if (y < radius || y > height - radius) {
      vy *= -1;
      bounced = true;
    }

    if (bounced) {
      bounceCount++;
    }

    if (bounceCount >= maxBounce) {
      alive = false;
    }
  }
}
