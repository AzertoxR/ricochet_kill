class Bullet {

  // position actuelle de la balle
  float x, y;

  // vitesse sur les axes X et Y
  float vx, vy;

  // vitesse globale de déplacement
  float speed = 8;

  // rayon utilisé pour les collisions
  float radius = 5;

  // gestion des rebonds
  int bounceCount = 0;
  int maxBounce = 5;

  // permet de supprimer la balle
  boolean alive = true;

  PImage sprite;


  Bullet(float startX, float startY, float angle) {

    x = startX;
    y = startY;

    // calcul de la direction du tir à partir de l'angle
    vx = cos(angle) * speed;
    vy = sin(angle) * speed;

    sprite = loadImage("img/Sprite_bullet.png");
  }


  void update(Board board, ArrayList<Enemy> enemies) {

    // évite les calculs inutiles
    if (!alive) return;

    // collisions avec les ennemis
    checkEnemyCollision(enemies);

    if (!alive) return;

    // collisions avec les objets spéciaux du niveau
    checkObjectCollision(board);

    if (!alive) return;

    // prochaine position théorique
    // on ne déplace pas directement la balle
    float nextX = x + vx;
    float nextY = y + vy;

    // gestion des rebonds sur les murs
    checkBoardCollision(board, nextX, nextY);

    // sécurité si la balle sort de l'écran
    checkScreenCollision();
  }


  void display() {

    if (!alive) return;

    pushStyle();
    imageMode(CENTER);

    pushMatrix();

    // déplacement du sprite
    translate(x, y);

    // rotation selon la direction de déplacement
    rotate(atan2(vy, vx));

    if (sprite != null) {

      image(sprite, 0, 0, radius * 6, radius * 3);

    } else {

      // fallback si le sprite ne charge pas
      fill(0);
      noStroke();

      circle(0, 0, radius * 2);
    }

    popMatrix();
    popStyle();
  }


  void checkBoardCollision(Board board, float nextX, float nextY) {

    boolean bounced = false;

    // conversion des coordonnées pixel -> grille
    // le board travaille avec des lignes/colonnes
    int currentRow = board.pixelToRow(y);
    int currentCol = board.pixelToCol(x);

    int nextCol = board.pixelToCol(nextX);
    int nextRow = board.pixelToRow(nextY);

    // collision horizontale
    // si la prochaine colonne est solide on inverse vx
    if (board.isSolid(currentRow, nextCol)) {

      vx *= -1;
      bounced = true;

    } else {

      x = nextX;
    }

    // collision verticale
    // même principe pour vy
    if (board.isSolid(nextRow, currentCol)) {

      vy *= -1;
      bounced = true;

    } else {

      y = nextY;
    }

    if (bounced) {

      _sound.playRicochet();

      bounceCount++;

      // évite que la balle reste coincée dans le mur
      pushBulletOutsideWall(board);
    }

    // suppression après trop de rebonds
    if (bounceCount >= maxBounce) {

      alive = false;
    }
  }


  void checkScreenCollision() {

    boolean bounced = false;

    // gauche
    if (x < radius) {

      x = radius;

      vx *= -1;

      bounced = true;
    }

    // droite
    if (x > width - radius) {

      x = width - radius;

      vx *= -1;

      bounced = true;
    }

    // haut
    if (y < radius) {

      y = radius;

      vy *= -1;

      bounced = true;
    }

    // bas
    if (y > height - radius) {

      y = height - radius;

      vy *= -1;

      bounced = true;
    }

    if (bounced) {

      _sound.playRicochet();

      bounceCount++;
    }

    if (bounceCount >= maxBounce) {

      alive = false;
    }
  }


  void checkEnemyCollision(ArrayList<Enemy> enemies) {

    if (enemies == null) return;

    for (Enemy enemy : enemies) {

      // ignore ennemis morts
      if (enemy == null || !enemy.alive) continue;

      // hitbox approximative
      // plus simple que de récupérer exactement la taille du sprite
      float enemyW = 32;
      float enemyH = 56;

      float enemyLeft = enemy.x - enemyW / 2;
      float enemyTop  = enemy.y - enemyH / 2;

      // collision balle / ennemi
      if (circleRectCollision(
        x, y, radius,
        enemyLeft, enemyTop,
        enemyW, enemyH
        )) {

        enemy.die(vx, vy);

        // la balle disparaît après impact
        alive = false;

        return;
      }
    }
  }


  void checkObjectCollision(Board board) {

    if (board == null) return;

    // caisses destructibles
    checkCrateCollision(board);

    if (!alive) return;

    // objets explosifs
    checkExplosiveCollision(board);

    if (!alive) return;

    // objets roulants
    checkRollingCollision(board);
  }


  void checkCrateCollision(Board board) {

    ArrayList<Crate> crates = board.getCrates();

    for (Crate c : crates) {

      if (c == null) continue;

      float size = 30;

      float left = c._x - size / 2;
      float top  = c._y - size / 2;

      if (circleRectCollision(
        x, y, radius,
        left, top,
        size, size
        )) {

        // dégâts sur la caisse
        c.hit();

        alive = false;

        return;
      }
    }
  }


  void checkExplosiveCollision(Board board) {

    ArrayList<ExplosiveObject> explosives = board.getExplosives();

    for (ExplosiveObject e : explosives) {

      if (e == null) continue;

      float size = 20;

      float left = e._x - size / 2;
      float top  = e._y - size / 2;

      if (circleRectCollision(
        x, y, radius,
        left, top,
        size, size
        )) {

        // déclenche l'explosion
        e.explode();

        alive = false;

        return;
      }
    }
  }


  void checkRollingCollision(Board board) {

    ArrayList<RollingObject> rollers = board.getRollers();

    for (RollingObject r : rollers) {

      if (r == null || !r._active) continue;

      // collision cercle / cercle simplifiée
      float d = dist(x, y, r._x, r._y);

      if (d < radius + 10) {

        // pousse l'objet selon la direction du tir
        r.applyImpulse(vx, vy);

        alive = false;

        return;
      }
    }
  }


  // collision cercle rectangle
  // utilisée pour les ennemis et les objets
  boolean circleRectCollision(
    float cx, float cy, float cr,
    float rx, float ry, float rw, float rh
    ) {

    // on récupère le point du rectangle le plus proche du cercle
    float closestX = constrain(cx, rx, rx + rw);
    float closestY = constrain(cy, ry, ry + rh);

    float dx = cx - closestX;
    float dy = cy - closestY;

    // si la distance est plus petite que le rayon,
    // alors il y a collision
    return dx * dx + dy * dy <= cr * cr;
  }


  void pushBulletOutsideWall(Board board) {

    int row = board.pixelToRow(y);
    int col = board.pixelToCol(x);

    // déjà hors du mur
    if (!board.isSolid(row, col)) return;

    // petit recul pour éviter les doubles collisions
    x -= vx;
    y -= vy;
  }
}
