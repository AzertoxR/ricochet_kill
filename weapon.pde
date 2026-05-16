class Weapon{
    float x;
    float y;
    float armLength = 20;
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
        float angle = atan2(mouseY - y, mouseX - x);
        rotate(angle);

        // Bras
        stroke(0);
        strokeWeight(12);
        stroke(0);
        strokeWeight(14);
        line(0, 0, armLength, 2);

        // canon
        fill(0);
        noStroke();
        rect(armLength, -4, 16, 4);

        // partie arrière
        rect(armLength - 2.5, -3.5, 4, 7);

        // poignée
        pushMatrix();
        translate(armLength + 2, 3.5);
        rotate(radians(25));
        rect(-2, -2, 4, 8);
        popMatrix();
        fill(0);
        rect(armLength + 2.5, -3, 5, 1.5);
        
        popMatrix();
    }
    void update(){
        drawIt();
        
        
    }
    boolean is_arm(){
        return true;
    }
    
}
