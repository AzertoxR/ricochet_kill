class SaveManager {
  final String _savePath = "data/save/savegame.json";

  void saveGame(Game game) {
    if (game == null) return;

    JSONObject save = new JSONObject();
    save.setInt("level", game._n_lvl);
    save.setString("levelFile", game._levelFile);
    save.setInt("score", game._score);
    save.setString("state", game._state.name());
    save.setBoolean("canShoot", game._canShoot);
    save.setJSONObject("player", savePlayer(game._player));
    save.setJSONObject("weapon", saveWeapon(game._weapon));
    save.setJSONArray("enemies", saveEnemies(game._enemies));
    save.setJSONArray("bullets", saveBullets(game._bullets));
    save.setJSONObject("board", saveBoard(game._board));

    ensureSaveFolder();
    saveJSONObject(save, _savePath);
    println("Partie sauvegardee dans " + _savePath);
  }

  boolean loadGame(Game game) {
    if (game == null) return false;

    JSONObject save = loadJSONObject(_savePath);
    if (save == null) {
      println("Aucune sauvegarde trouvee : " + _savePath);
      return false;
    }

    game._n_lvl = save.getInt("level");
    game._levelFile = save.hasKey("levelFile") ? save.getString("levelFile") : str(game._n_lvl) + ".txt";
    game._score = save.hasKey("score") ? save.getInt("score") : 0;
    game._state = loadGameState(save.getString("state"));
    game._canShoot = save.getBoolean("canShoot");
    game._board = loadBoard(save.getJSONObject("board"), game._n_lvl, game._levelFile);
    game._player = loadPlayer(save.getJSONObject("player"));
    game._weapon = loadWeapon(save.getJSONObject("weapon"));
    game._enemies = loadEnemies(save.getJSONArray("enemies"));
    game._bullets = loadBullets(save.getJSONArray("bullets"));

    println("Partie chargee depuis " + _savePath);
    return true;
  }

  void ensureSaveFolder() {
    java.io.File dir = new java.io.File(sketchPath("data/save"));
    if (!dir.exists()) {
      dir.mkdirs();
    }
  }

  JSONObject savePlayer(Player player) {
    JSONObject json = new JSONObject();
    json.setInt("x", player._cellX);
    json.setInt("y", player._cellY);
    return json;
  }

  Player loadPlayer(JSONObject json) {
    return new Player(json.getInt("x"), json.getInt("y"));
  }

  JSONObject saveWeapon(Weapon weapon) {
    JSONObject json = new JSONObject();
    json.setFloat("x", weapon.x);
    json.setFloat("y", weapon.y);
    json.setFloat("armLength", weapon.armLength);
    json.setInt("ammo", weapon._ammo);
    return json;
  }

  Weapon loadWeapon(JSONObject json) {
    Weapon weapon = new Weapon(json.getFloat("x"), json.getFloat("y"), json.getInt("ammo"));
    weapon.armLength = json.getFloat("armLength");
    return weapon;
  }

  JSONArray saveEnemies(ArrayList<Enemy> enemies) {
    JSONArray json = new JSONArray();

    for (Enemy enemy : enemies) {
      JSONObject item = new JSONObject();
      item.setFloat("x", enemy.x);
      item.setFloat("y", enemy.y);
      item.setBoolean("alive", enemy.alive);
      json.append(item);
    }

    return json;
  }

  ArrayList<Enemy> loadEnemies(JSONArray json) {
    ArrayList<Enemy> enemies = new ArrayList<Enemy>();

    for (int i = 0; i < json.size(); i++) {
      JSONObject item = json.getJSONObject(i);
      Enemy enemy = new Enemy(item.getFloat("x"), item.getFloat("y"));
      enemy.alive = item.getBoolean("alive");
      enemies.add(enemy);
    }

    return enemies;
  }

  JSONArray saveBullets(ArrayList<Bullet> bullets) {
    JSONArray json = new JSONArray();

    for (Bullet bullet : bullets) {
      JSONObject item = new JSONObject();
      item.setFloat("x", bullet.x);
      item.setFloat("y", bullet.y);
      item.setFloat("vx", bullet.vx);
      item.setFloat("vy", bullet.vy);
      item.setFloat("speed", bullet.speed);
      item.setFloat("radius", bullet.radius);
      item.setInt("bounceCount", bullet.bounceCount);
      item.setInt("maxBounce", bullet.maxBounce);
      item.setBoolean("alive", bullet.alive);
      json.append(item);
    }

    return json;
  }

  ArrayList<Bullet> loadBullets(JSONArray json) {
    ArrayList<Bullet> bullets = new ArrayList<Bullet>();

    for (int i = 0; i < json.size(); i++) {
      JSONObject item = json.getJSONObject(i);
      Bullet bullet = new Bullet(item.getFloat("x"), item.getFloat("y"), 0);
      bullet.vx = item.getFloat("vx");
      bullet.vy = item.getFloat("vy");
      bullet.speed = item.getFloat("speed");
      bullet.radius = item.getFloat("radius");
      bullet.bounceCount = item.getInt("bounceCount");
      bullet.maxBounce = item.getInt("maxBounce");
      bullet.alive = item.getBoolean("alive");
      bullets.add(bullet);
    }

    return bullets;
  }

  JSONObject saveBoard(Board board) {
    JSONObject json = new JSONObject();
    json.setInt("levelIndex", board._levelIndex);
    json.setString("levelFile", board._levelFile);
    json.setInt("rows", board._nbRows);
    json.setInt("cols", board._nbCols);
    json.setJSONArray("cells", saveCells(board));
    json.setJSONArray("rollers", saveRollers(board._rollers));
    json.setJSONArray("explosives", saveExplosives(board._explosives));
    json.setJSONArray("crates", saveCrates(board._crates));
    return json;
  }

  Board loadBoard(JSONObject json, int fallbackLevel, String fallbackLevelFile) {
    int level = json.getInt("levelIndex");
    if (level <= 0) level = fallbackLevel;
    String levelFile = json.hasKey("levelFile") ? json.getString("levelFile") : fallbackLevelFile;

    Board board = new Board(levelFile, level);
    board._nbRows = json.getInt("rows");
    board._nbCols = json.getInt("cols");
    board._cells = loadCells(json.getJSONArray("cells"), board._nbRows, board._nbCols);
    board._rollers = loadRollers(json.getJSONArray("rollers"), board);
    board._explosives = loadExplosives(json.getJSONArray("explosives"));
    board._crates = loadCrates(json.getJSONArray("crates"));
    board.bakeStaticLayer();
    return board;
  }

  JSONArray saveCells(Board board) {
    JSONArray rows = new JSONArray();

    for (int row = 0; row < board._nbRows; row++) {
      JSONArray cols = new JSONArray();
      for (int col = 0; col < board._nbCols; col++) {
        cols.append(board._cells[row][col].name());
      }
      rows.append(cols);
    }

    return rows;
  }

  TypeCells[][] loadCells(JSONArray rows, int nbRows, int nbCols) {
    TypeCells[][] cells = new TypeCells[nbRows][nbCols];

    for (int row = 0; row < nbRows; row++) {
      JSONArray cols = rows.getJSONArray(row);
      for (int col = 0; col < nbCols; col++) {
        cells[row][col] = loadCellType(cols.getString(col));
      }
    }

    return cells;
  }

  TypeCells loadCellType(String name) {
    try {
      return TypeCells.valueOf(name);
    } catch (Exception e) {
      return TypeCells.Empty;
    }
  }

  JSONArray saveRollers(ArrayList<RollingObject> rollers) {
    JSONArray json = new JSONArray();

    for (RollingObject roller : rollers) {
      JSONObject item = new JSONObject();
      item.setFloat("x", roller._x);
      item.setFloat("y", roller._y);
      item.setFloat("vx", roller._vx);
      item.setFloat("vy", roller._vy);
      item.setFloat("radius", roller._radius);
      item.setBoolean("active", roller._active);
      json.append(item);
    }

    return json;
  }

  ArrayList<RollingObject> loadRollers(JSONArray json, Board board) {
    ArrayList<RollingObject> rollers = new ArrayList<RollingObject>();

    for (int i = 0; i < json.size(); i++) {
      JSONObject item = json.getJSONObject(i);
      RollingObject roller = new RollingObject(item.getFloat("x"), item.getFloat("y"), board);
      roller._vx = item.getFloat("vx");
      roller._vy = item.getFloat("vy");
      roller._radius = item.getFloat("radius");
      roller._active = item.getBoolean("active");
      rollers.add(roller);
    }

    return rollers;
  }

  JSONArray saveExplosives(ArrayList<ExplosiveObject> explosives) {
    JSONArray json = new JSONArray();

    for (ExplosiveObject explosive : explosives) {
      JSONObject item = new JSONObject();
      item.setFloat("x", explosive._x);
      item.setFloat("y", explosive._y);
      item.setBoolean("exploding", explosive._exploding);
      item.setBoolean("done", explosive._done);
      item.setInt("timer", explosive._timer);
      item.setInt("duration", explosive._duration);
      item.setFloat("radius", explosive._radius);
      json.append(item);
    }

    return json;
  }

  ArrayList<ExplosiveObject> loadExplosives(JSONArray json) {
    ArrayList<ExplosiveObject> explosives = new ArrayList<ExplosiveObject>();

    for (int i = 0; i < json.size(); i++) {
      JSONObject item = json.getJSONObject(i);
      ExplosiveObject explosive = new ExplosiveObject(item.getFloat("x"), item.getFloat("y"));
      explosive._x = item.getFloat("x");
      explosive._y = item.getFloat("y");
      explosive._exploding = item.getBoolean("exploding");
      explosive._done = item.getBoolean("done");
      explosive._timer = item.getInt("timer");
      explosive._duration = item.getInt("duration");
      explosive._radius = item.getFloat("radius");
      explosives.add(explosive);
    }

    return explosives;
  }

  JSONArray saveCrates(ArrayList<Crate> crates) {
    JSONArray json = new JSONArray();

    for (Crate crate : crates) {
      JSONObject item = new JSONObject();
      item.setFloat("x", crate._x);
      item.setFloat("y", crate._y);
      item.setInt("life", crate._life);
      item.setBoolean("broken", crate._broken);
      item.setBoolean("done", crate._done);
      item.setInt("timer", crate._timer);
      json.append(item);
    }

    return json;
  }

  ArrayList<Crate> loadCrates(JSONArray json) {
    ArrayList<Crate> crates = new ArrayList<Crate>();

    for (int i = 0; i < json.size(); i++) {
      JSONObject item = json.getJSONObject(i);
      Crate crate = new Crate(item.getFloat("x"), item.getFloat("y"));
      crate._life = item.getInt("life");
      crate._broken = item.getBoolean("broken");
      crate._done = item.getBoolean("done");
      crate._timer = item.getInt("timer");
      crates.add(crate);
    }

    return crates;
  }

  GameState loadGameState(String name) {
    try {
      return GameState.valueOf(name);
    } catch (Exception e) {
      return GameState.PLAYING;
    }
  }
}
