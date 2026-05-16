class Game {
    Board _board;
    Weapon _weapon;
    Player _player;
    Enemy _enemy;
    int _n_lvl = 1;

    Game(){
        _board = new Board(_n_lvl);
        _weapon = new Weapon((width/2),(height/2));
        _player = new Player((width/2),(height/2));
        _enemy = new Enemy((width/3),(height/3));
    }
    
    void setup(){
        _board.setup();
    }
    void update(){
        _board.update();
        _weapon.update();
        _player.drawIt();
        _enemy.drawIt();
    }

    void mousePressed(){

    }
}
