class Game {
    Board _board;
    int _n_lvl = 1;

    Game(){
        _board = new Board(_n_lvl);
    }
    
    void setup(){
        _board.setup();
    }
    void update(){
        _board.update();

    }

    void mousePressed(){

    }
}