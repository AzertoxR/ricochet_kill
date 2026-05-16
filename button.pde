class Button{
    PVector _pos,_size;
    boolean _pushed_state;

    String _label;
    String _path_sprite;
    PImage _sprite_but;
     
    Button(){
        _pos = new PVector(width/2, height/2);
        _size = new PVector(width/16,height/16);
        _label = "Not def";
    }

    Button(float x, float y, float w, float h, String label){
        _pos = new PVector(x,y);
        _size = new PVector(w,h);

        _label = label;
    }

    Button(float x, float y, String path){
        _pos = new PVector(x,y);
        _sprite_but = loadImage(path);
        _size = new PVector(_sprite_but.width,_sprite_but.height);
    }


    void draw_button(){
        if (is_hovered()) fill(MAIN_C);
        else fill(SECONDARY_C);
        rect(_pos.x,_pos.y,_size.x,_size.y,10);
        fill(255);
        textAlign(CENTER,CENTER);
        textSize(32);
        text(_label, _pos.x+_size.x/2, _pos.y + _size.y/2);
    }

    boolean is_hovered() {
        return mouseX > _pos.x && mouseX < _pos.x + _size.x && mouseY > _pos.y && mouseY < _pos.y + _size.y;
    }

    void draw_button_wsprite(){
        if (is_hovered()) fill(MAIN_C);
        else fill(SECONDARY_C);
        rect(_pos.x,_pos.y,_size.x,_size.y,10);
        image(_sprite_but,_pos.x,_pos.y);
    }

}
