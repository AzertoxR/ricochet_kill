class Bullet {

  // Position actuelle de la balle
  float x, y;

  // Vitesse horizontale et verticale
  float vx, vy;

  // Vitesse globale de la balle
  float speed = 8;

  // Rayon de la balle
  float radius = 5;

  // Nombre de rebonds effectués
  int bounceCount = 0;

  // Nombre maximum de rebonds autorisés
  int maxBounce = 5;

  // Permet de savoir si la balle existe encore
  boolean alive = true;

  // Constructeur
  // startX / startY = position de départ
  // angle = direction du tir
  Bullet(float startX, float startY, float angle) {

    // Position initiale
    x = startX;
    y = startY;

    // Calcul du vecteur vitesse avec trigonométrie
    vx = cos(angle) * speed;
    vy = sin(angle) * speed;
  }

  // Mise à jour principale de la balle
  void update(Board board, Enemy enemy) {

    // Si la balle est détruite on arrête
    if (!alive) return;

    // Vérifie collision avec ennemi
    checkEnemyCollision(enemy);

    // Si la balle a touché l’ennemi elle disparaît
    if (!alive) return;

    // Calcul prochaine position
    float nextX = x + vx;
    float nextY = y + vy;

    // Gestion collisions avec le décor
    checkBoardCollision(board, nextX, nextY);

    // Gestion collisions avec les bords écran
    checkScreenCollision();
  }

  // Affichage de la balle
  void display() {

    if (!alive) return;

    fill(0);
    noStroke();

    circle(x, y, radius * 2);
  }

  // Collision avec les murs / plateformes
  void checkBoardCollision(Board board, float nextX, float nextY) {

    boolean bounced = false;

    // Cellule actuelle
    int currentRow = board.pixelToRow(y);
    int currentCol = board.pixelToCol(x);

    // Cellule future
    int nextCol = board.pixelToCol(nextX);
    int nextRow = board.pixelToRow(nextY);

    // Collision horizontale
    if (board.isSolid(currentRow, nextCol)) {

      // Inversion direction X
      vx *= -1;

      bounced = true;

    } else {

      // Déplacement horizontal
      x = nextX;
    }

    // Collision verticale
    if (board.isSolid(nextRow, currentCol)) {

      // Inversion direction Y
      vy *= -1;

      bounced = true;

    } else {

      // Déplacement vertical
      y = nextY;
    }

    // Si rebond
    if (bounced) {

      // Ajout compteur rebonds
      bounceCount++;

      // Sort légèrement la balle du mur
      pushBulletOutsideWall(board);
    }

    // Trop de rebonds -> destruction balle
    if (bounceCount >= maxBounce) {
      alive = false;
    }
  }

  // Collision avec les limites de l’écran
  void checkScreenCollision() {

    boolean bounced = false;

    // Bord gauche
    if (x < radius) {
      x = radius;
      vx *= -1;
      bounced = true;
    }

    // Bord droit
    if (x > width - radius) {
      x = width - radius;
      vx *= -1;
      bounced = true;
    }

    // Bord haut
    if (y < radius) {
      y = radius;
      vy *= -1;
      bounced = true;
    }

    // Bord bas
    if (y > height - radius) {
      y = height - radius;
      vy *= -1;
      bounced = true;
    }

    // Si rebond écran
    if (bounced) {
      bounceCount++;
    }

    // Suppression balle si trop de rebonds
    if (bounceCount >= maxBounce) {
      alive = false;
    }
  }

  // Collision avec ennemi
  void checkEnemyCollision(Enemy enemy) {

    // Aucun ennemi
    if (enemy == null) return;

    // Taille hitbox ennemi
    float enemyW = 32;
    float enemyH = 56;

    // Limites rectangle ennemi
    float enemyLeft = enemy.x - enemyW / 2;
    float enemyRight = enemy.x + enemyW / 2;
    float enemyTop = enemy.y - enemyH / 2;
    float enemyBottom = enemy.y + enemyH / 2;

    // Collision AABB
    if (x + radius > enemyLeft &&
        x - radius < enemyRight &&
        y + radius > enemyTop &&
        y - radius < enemyBottom) {

      // Ennemi mort
      enemy.alive = false;

      // Balle détruite
      alive = false;
    }
  }

  // Permet d’éviter que la balle reste coincée dans un mur
  void pushBulletOutsideWall(Board board) {

    int row = board.pixelToRow(y);
    int col = board.pixelToCol(x);

    // Si pas dans un mur on quitte
    if (!board.isSolid(row, col)) return;

    // Limites de la cellule
    float cellLeft = board.colToX(col);
    float cellRight = cellLeft + CELL_SIZE;
    float cellTop = board.rowToY(row);
    float cellBottom = cellTop + CELL_SIZE;

    // Distances aux côtés du bloc
    float distLeft = abs(x - cellLeft);
    float distRight = abs(cellRight - x);
    float distTop = abs(y - cellTop);
    float distBottom = abs(cellBottom - y);

    // Distance minimale
    float minDist = min(min(distLeft, distRight),
                        min(distTop, distBottom));

    // Replace la balle hors du mur
    if (minDist == distLeft) {

      x = cellLeft - radius;

    } else if (minDist == distRight) {

      x = cellRight + radius;

    } else if (minDist == distTop) {

      y = cellTop - radius;

    } else {

      y = cellBottom + radius;
    }
  }
}
