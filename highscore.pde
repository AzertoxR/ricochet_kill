class Highscore{

    color _color;

    Highscore(){
        _color = color(253,169,135);
    }

    void draw_highscore(){
        background(0);
        image(BG_MENU,(width-BG_MENU.width)/2, (height-BG_MENU.height)/2);
        fill(_color);
        rectMode(CORNER);
        rect(width/10,height/10,width/10*8, height/10*8,15);
    }
}