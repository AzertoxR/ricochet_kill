enum GameState {
    PLAYING, WIN, LOSE
}
class Game {
    Board _board;
    Weapon _weapon;
    Player _player;
    ArrayList<Enemy> _enemies;
    int _n_lvl = 1;
    GameState _state = GameState.PLAYING;

    Game(){
        _board = new Board(_n_lvl);
        _weapon = new Weapon((width/2),(height/2),10);
        _player = new Player((width/2),(height/2));
        _enemies = new ArrayList<Enemy>();
        _enemies.add(new Enemy((width/3),   (height/3)));
        _enemies.add(new Enemy((width*2/3), (height/3)));
        _enemies.add(new Enemy((width/2),   (height*2/3)));
    }
    
    void setup(){
        _board.setup();
    }
    void update(){
        if (_state == GameState.PLAYING) {
            checkWinLose();
        }
        _board.update();
        _weapon.update();
        _player.drawIt();
        for (Enemy e : _enemies) {
            e.drawIt();
        }

        drawHUD();

        if (_state == GameState.WIN) {
            drawWinScreen();
        } else if (_state == GameState.LOSE) {
            drawLoseScreen();
        }
    }
    void checkWinLose() {
        boolean allDead = true;
        for (Enemy e : _enemies) {
            if (e.isAlive()) {
                allDead = false;
                break;
            }
        }
        if (allDead) {
            _state = GameState.WIN;
            return;
        }

        boolean hasLivingEnemy = !allDead;
        if (!_weapon.hasAmmo() && hasLivingEnemy) {
            _state = GameState.LOSE;
        }
    }
    void handleShoot() {
        if (_state != GameState.PLAYING) return;
        _weapon.shoot();
    }
    void drawHUD() {
        fill(255);
        noStroke();
        textSize(20);
        textAlign(LEFT, TOP);
        text("Munitions : " + _weapon.getAmmo(), 20, 20);
    }
    void drawWinScreen() {
        fill(0, 180, 0, 200);
        rect(0, 0, width, height);
        fill(255);
        textSize(72);
        textAlign(CENTER, CENTER);
        text("Ti un tigre le sang !", width/2, height/2 - 40);
        textSize(28);
        text("Tu les as tous marave bien chourave", width/2, height/2 + 40);
    }
    void drawLoseScreen() {
        fill(180, 0, 0, 200);
        rect(0, 0, width, height);
        fill(255);
        textSize(72);
        textAlign(CENTER, CENTER);
        text("Espece de hmar", width/2, height/2 - 40);
        textSize(28);
        text("Tu as fini toutes les munition comme un guiniole", width/2, height/2 + 40);
    }

    void mousePressed(){

    }
}
