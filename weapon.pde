class Weapon {
  float x;
  float y;

  float angle;
  float muzzleDist = 28;

  Weapon(float x, float y) {
    this.x = x;
    this.y = y;
  }

  void setPosition(float nx, float ny) {
    x = nx;
    y = ny;
  }

  void update() {
    angle = atan2(mouseY - y, mouseX - x);
    drawIt();
  }

  void drawIt() {
    pushMatrix();

    translate(x, y);
    rotate(angle);

    noStroke();
    fill(0);
    quad(8, 12, 17, 12, 21, 2, 12, 2);

    popMatrix();
  }

  float getMuzzleX() {
    return x + cos(angle) * muzzleDist;
  }

  float getMuzzleY() {
    return y + sin(angle) * muzzleDist;
  }

  float getAngle() {
    return angle;
  }
}
