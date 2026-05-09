class Game {
    Board _board;
    Weapon _weapon;
    Player _player;
    Enemy _enemy;
    int _n_lvl = 1;
    
    ArrayList<Bullet> _bullets = new ArrayList<Bullet>();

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
         for (int i = _bullets.size()-1; i >= 0; i--) {
          Bullet b = _bullets.get(i);
          b.update();
          b.display();
         if (!b.alive) _bullets.remove(i);
       }
        _weapon.update();
        _player.drawIt();
        _enemy.drawIt();
    }

    void shoot(float mx, float my) {
      float angle = atan2(my - _player._cellY, mx - _player._cellX);
      _bullets.add(new Bullet(_player._cellX, _player._cellY, angle));
   }
    
    void mousePressed(){

    }
}
