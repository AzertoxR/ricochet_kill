class Weapon{
    float x;
    float y;
    float armLength = 80;
    int _ammo;
    //Bullet _bullet;

    Weapon(float x, float y,int _ammo) {
        this.x = x;
        this.y = y;
        this._ammo=_ammo;
    }
    boolean shoot() {
        if (_ammo > 0) {
            _ammo--;
            return true;
        }
        return false;
    }

    boolean hasAmmo() {
        return _ammo > 0;
    }
    int getAmmo() {
        return _ammo;
    }
    //void shoot(int x,int y){
       // _bullet=new(Bullet(x,y));
    //}
    void drawIt(){
        pushMatrix();
        translate(x, y);
        float angle = atan2(mouseY-height/2,mouseX-width/2);
        rotate(angle);
        stroke(0);
        strokeWeight(12);
        quad(8,6,17,6,19,2,6,2);

        popMatrix();
    }
    void update(){
        drawIt();
        
        
    }
    boolean is_arm(){
        return true;
    }
    
}
