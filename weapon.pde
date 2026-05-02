class Weapon{
    float x;
    float y;
    float armLength = 80;
    //Bullet _bullet;

    Weapon(float x, float y) {
        this.x = x;
        this.y = y;
    }
    void shoot(int x,int y){
       // _bullet=new(Bullet(x,y));
    }
    void drawIt(){
        pushMatrix();

        translate(x, y);

        float angle = atan2(mouseY-height/2,mouseX-width/2);

        rotate(angle);

        stroke(0);
        strokeWeight(12);
        quad(8,12,17,12,21,2,12,2);

        popMatrix();
    }
    void update(){
        drawIt();
        
        
    }
    
}
