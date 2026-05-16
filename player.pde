/*
sprites joueur, enemies

*/
class Player{
    int _cellX, _cellY;
    float _size;
    Player(int x, int y){
        _cellX=x;
        _cellY=y;
    }
    void drawIt(){
        fill(0, 0, 0);
        color(0,0,0);
        strokeWeight(0);
        stroke(0);
        quad(_cellX-3, _cellY-26, _cellX+3, _cellY-26, _cellX+5, _cellY-21, _cellX-5, _cellY-21);
        quad(_cellX-5, _cellY-21, _cellX+5, _cellY-21, _cellX+3, _cellY-16, _cellX-3, _cellY-16);
        quad(_cellX-7, _cellY-22, _cellX-3, _cellY-22, _cellX-3, _cellY-21, _cellX-7, _cellY-21);
        quad(_cellX+3, _cellY-22, _cellX+7, _cellY-22, _cellX+7, _cellY-21, _cellX+3, _cellY-21);
        quad(_cellX-1.5, _cellY-16, _cellX+1.5, _cellY-16, _cellX+1.5, _cellY-12, _cellX-1.5, _cellY-12);
        quad(_cellX-8, _cellY-12, _cellX+8, _cellY-12, _cellX+12, _cellY+4, _cellX-12, _cellY+4);
        quad(_cellX-12, _cellY-12, _cellX-8, _cellY-12, _cellX-9, _cellY+15, _cellX-16, _cellY-2);
        quad(_cellX-12, _cellY+4, _cellX+12, _cellY+4, _cellX+16, _cellY+22, _cellX-16, _cellY+22);
        quad(_cellX-3, _cellY+22, _cellX-0.5, _cellY+22, _cellX-0.5, _cellY+32, _cellX-3, _cellY+32);
        quad(_cellX+0.5, _cellY+22, _cellX+3, _cellY+22, _cellX+3, _cellY+32, _cellX+0.5, _cellY+32);
        quad(_cellX-5, _cellY+32, _cellX-0.5, _cellY+32, _cellX-0.5, _cellY+35, _cellX-7, _cellY+35);
        quad(_cellX+0.5, _cellY+32, _cellX+7, _cellY+32, _cellX+5, _cellY+35, _cellX+0.5, _cellY+35);
    }
}
