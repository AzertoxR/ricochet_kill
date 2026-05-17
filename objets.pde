 class RollingObject {

    float _x, _y;
    float _vx, _vy;
    float _radius;

    static final float GRAVITY     = 0.45;
    static final float FRICTION    = 0.985;  // air
    static final float GROUND_FRIC = 0.92;   // sol
    static final float BOUNCE_DAMP = 0.45;
    static final float SLEEP_THRESH = 0.15;

    boolean _onGround = false;
    boolean _active   = true;

    Board _board;

    RollingObject(float x, float y, Board board) {
        _x      = x;
        _y      = y;
        _vx     = 0;
        _vy     = 0;
        _radius = CELL_SIZE * 0.38;
        _board  = board;
    }

    // API P1 — balle qui percute l'objet
    void applyImpulse(float vx, float vy) {
        _vx += vx;
        _vy += vy;
    }

    void update() {
        if (!_active) return;

        _vy += GRAVITY;
        _vx *= _onGround ? GROUND_FRIC : FRICTION;

        _x += _vx;
        _y += _vy;

        resolveCollisions();

        // Hors-écran -> désac
        if (_y > ROWS * CELL_SIZE + CELL_SIZE * 2) _active = false;

        // Sleep
        if (_onGround && abs(_vx) < SLEEP_THRESH && abs(_vy) < SLEEP_THRESH) {
            _vx = 0;
            _vy = 0;
        }
    }

    void resolveCollisions() {
        _onGround = false;
        float r = _radius;

        float[][] probes = {
            { _x,     _y + r },
            { _x,     _y - r },
            { _x + r, _y     },
            { _x - r, _y     },
            { _x + r, _y + r },
            { _x - r, _y + r },
        };

        for (float[] p : probes) {
            int col = _board.pixelToCol(p[0]);
            int row = _board.pixelToRow(p[1]);

            if (_board.isSolid(row, col)) {
                float cellX = _board.colToX(col);
                float cellY = _board.rowToY(row);

                float overlapRight  = (_x + r) - cellX;
                float overlapLeft   = (cellX + CELL_SIZE) - (_x - r);
                float overlapBottom = (_y + r) - cellY;
                float overlapTop    = (cellY + CELL_SIZE) - (_y - r);

                float minH = min(overlapRight, overlapLeft);
                float minV = min(overlapBottom, overlapTop);

                if (minV < minH) {
                    if (overlapBottom < overlapTop) {
                        _y -= overlapBottom;
                        if (_vy > 0) _vy = -_vy * BOUNCE_DAMP;
                        _onGround = true;
                    } else {
                        _y += overlapTop;
                        if (_vy < 0) _vy = -_vy * BOUNCE_DAMP;
                    }
                } else {
                    if (overlapRight < overlapLeft) {
                        _x -= overlapRight;
                        if (_vx > 0) _vx = -_vx * BOUNCE_DAMP;
                    } else {
                        _x += overlapLeft;
                        if (_vx < 0) _vx = -_vx * BOUNCE_DAMP;
                    }
                }
            }
        }
    }

    void draw() {
        if (!_active) return;

        float r     = _radius;
        float angle = (_x / r);

        pushMatrix();
        translate(_x, _y);
        rotate(angle);

        fill(60, 40, 20);
        stroke(100, 70, 30);
        strokeWeight(2);
        ellipse(0, 0, r * 2, r * 2);

        stroke(90, 60, 25);
        strokeWeight(1.5);
        line(-r * 0.6, 0, r * 0.6, 0);
        line(0, -r * 0.6, 0, r * 0.6);

        noStroke();
        fill(255, 255, 255, 40);
        ellipse(-r * 0.25, -r * 0.25, r * 0.5, r * 0.5);

        popMatrix();
        strokeWeight(1);
    }
}

//  Statique jusqu'à explode(). P1 déclenche, lit isExploding()
//  et getExplosionRadius() pour la zone de dégâts.
class ExplosiveObject {

    float _x, _y;

    static final int STATE_IDLE      = 0;
    static final int STATE_EXPLODING = 1;
    static final int STATE_DONE      = 2;

    int _state = STATE_IDLE;

    static final int EXPLOSION_FRAMES = 35;
    final float EXPLOSION_MAX_RADIUS  = CELL_SIZE * 2.8;

    int   _expFrame  = 0;
    float _expRadius = 0;

    ExplosiveObject(float x, float y) {
        _x = x;
        _y = y;
    }

    // API P1 / P2

    // P1 appelle qd une balle touche le baril.
    void explode() {
        if (_state == STATE_IDLE) {
            _state    = STATE_EXPLODING;
            _expFrame = 0;
        }
    }

    // Vrai pendant toute la durée de l'animation.
    boolean isExploding() { return _state == STATE_EXPLODING; }

    // Vrai une fois terminé 
    boolean isDone()      { return _state == STATE_DONE; }

    // P1 test entité dans la zone
    float getExplosionRadius() { return _expRadius; }

    float getCenterX() { return _x; }
    float getCenterY() { return _y; }

    void update() {
        if (_state == STATE_EXPLODING) {
            _expFrame++;
            
            float t = (float) _expFrame / EXPLOSION_FRAMES;
            if (t < 0.5) {
                _expRadius = EXPLOSION_MAX_RADIUS * (t / 0.5);
            } else {
                _expRadius = EXPLOSION_MAX_RADIUS * (1.0 - (t - 0.5) / 0.5 * 0.4);
            }

            if (_expFrame >= EXPLOSION_FRAMES) {
                _state     = STATE_DONE;
                _expRadius = 0;
            }
        }
    }

    void draw() {
        if (_state == STATE_DONE) return;
        if (_state == STATE_IDLE) drawBarrel();
        else                      drawExplosion();
    }

    void drawBarrel() {
        float w = CELL_SIZE * 0.58;
        float h = CELL_SIZE * 0.72;

        fill(50, 35, 15);
        stroke(80, 55, 20);
        strokeWeight(2);
        rect(_x - w * 0.5, _y - h * 0.5, w, h, 5);

        stroke(110, 90, 50);
        strokeWeight(3);
        noFill();
        float bandH = h * 0.18;
        rect(_x - w * 0.5 + 1, _y - h * 0.25, w - 2, bandH, 3);
        rect(_x - w * 0.5 + 1, _y + h * 0.07,  w - 2, bandH, 3);

        // Symbole danger
        stroke(200, 40, 40);
        strokeWeight(2.5);
        line(_x - 6, _y - h * 0.38,     _x + 6, _y - h * 0.38);
        line(_x,     _y - h * 0.38 - 6, _x,     _y - h * 0.38 + 6);

        strokeWeight(1);
    }

    void drawExplosion() {
        float t     = (float) _expFrame / EXPLOSION_FRAMES;
        int   alpha = (int)(255 * (1.0 - t * 0.7));
        _sound.playExplosion();
        noStroke();

        // Onde de choc
        float shockR = _expRadius * 1.25;
        fill(255, 255, 255, (int)(alpha * 0.4));
        ellipse(_x, _y, shockR * 2, shockR * 2);

        // Boule de feu
        fill(255, (int)(140 * (1.0 - t)), 0, alpha);
        ellipse(_x, _y, _expRadius * 2, _expRadius * 2);

        // Cœur chaud
        float coreR = _expRadius * (0.55 - t * 0.3);
        if (coreR > 0) {
            fill(255, 240, 60, alpha);
            ellipse(_x, _y, coreR * 2, coreR * 2);
        }

        // Particules
        stroke(255, 180, 0, alpha);
        strokeWeight(3);
        for (int i = 0; i < 8; i++) {
            float a    = TWO_PI / 8 * i + t * PI;
            float dist = _expRadius * (0.6 + 0.4 * sin(t * PI + i));
            point(_x + cos(a) * dist, _y + sin(a) * dist);
        }

        strokeWeight(1);
    }
}

//   - getCrates() -> pour chaque caisse alive, tester la bbox
//   - crate.hit() si la balle touche
//   - rebond : vx *= -1 ou vy *= -1 selon le côté impacté
class Crate {

    float _x, _y;   // centre pixel
    float _w, _h;   // dimensions

    static final int STATE_ALIVE    = 0;
    static final int STATE_BREAKING = 1;
    static final int STATE_DONE     = 2;

    int _state    = STATE_ALIVE;

    static final int BREAK_FRAMES = 22;
    int _breakFrame = 0;

    float[] _fragX  = new float[8];
    float[] _fragY  = new float[8];
    float[] _fragVX = new float[8];
    float[] _fragVY = new float[8];
    float[] _fragR  = new float[8];  // rotation

    Crate(float x, float y) {
        _x = x;
        _y = y;
        _w = CELL_SIZE * 0.82;
        _h = CELL_SIZE * 0.82;
    }


    // P1 appelle quand balle touche la caisse
    void hit() {
        if (_state == STATE_ALIVE) {
            _state = STATE_BREAKING;
            initFragments();
        }
    }

    boolean isAlive() { return _state == STATE_ALIVE; }
    boolean isDone()  { return _state == STATE_DONE;  }

    float getLeft()   { return _x - _w * 0.5; }
    float getRight()  { return _x + _w * 0.5; }
    float getTop()    { return _y - _h * 0.5; }
    float getBottom() { return _y + _h * 0.5; }


    void initFragments() {
        for (int i = 0; i < 8; i++) {
            // Position de départ
            _fragX[i] = random(-_w * 0.3, _w * 0.3);
            _fragY[i] = random(-_h * 0.3, _h * 0.3);
            // Vitesse
            float angle = random(TWO_PI);
            float speed = random(1.5, 4.5);
            _fragVX[i] = cos(angle) * speed;
            _fragVY[i] = sin(angle) * speed - 2;
            _fragR[i]  = random(TWO_PI);
        }
    }

    void update() {
        if (_state == STATE_BREAKING) {
            _breakFrame++;

            // Déplacement des fragments
            for (int i = 0; i < 8; i++) {
                _fragX[i]  += _fragVX[i];
                _fragY[i]  += _fragVY[i];
                _fragVY[i] += 0.3;
                _fragR[i]  += 0.15;
            }

            if (_breakFrame >= BREAK_FRAMES) _state = STATE_DONE;
        }
    }

    void draw() {
        if (_state == STATE_DONE) return;

        if (_state == STATE_ALIVE) {
            drawBox();
        } else {
            drawBreaking();
        }
    }

    void drawBox() {
        float x = _x - _w * 0.5;
        float y = _y - _h * 0.5;
        float w = _w;
        float h = _h;

        fill(160, 110, 50);
        stroke(100, 65, 20);
        strokeWeight(2);
        rect(x, y, w, h, 3);

        stroke(120, 80, 30);
        strokeWeight(1.5);
        line(x + 3, y + h * 0.33, x + w - 3, y + h * 0.33);
        line(x + 3, y + h * 0.66, x + w - 3, y + h * 0.66);

        stroke(100, 65, 20);
        strokeWeight(1);
        line(x + 3,     y + 3,     x + w - 3, y + h - 3);
        line(x + w - 3, y + 3,     x + 3,     y + h - 3);

        fill(80, 80, 80);
        noStroke();
        float cs = 6;
        rect(x,         y,         cs, cs);
        rect(x + w - cs, y,        cs, cs);
        rect(x,         y + h - cs, cs, cs);
        rect(x + w - cs, y + h - cs, cs, cs);

        strokeWeight(1);
    }

    void drawBreaking() {
        float t     = (float) _breakFrame / BREAK_FRAMES;
        int   alpha = (int)(255 * (1.0 - t));
        float fSize = _w * 0.28 * (1.0 - t * 0.4);

        for (int i = 0; i < 8; i++) {
            pushMatrix();
            translate(_x + _fragX[i], _y + _fragY[i]);
            rotate(_fragR[i]);

            fill(150, 100, 45, alpha);
            stroke(90, 55, 15, alpha);
            strokeWeight(1.5);
            rect(-fSize * 0.5, -fSize * 0.5, fSize, fSize, 2);

            popMatrix();
        }

        strokeWeight(1);
    }
}
