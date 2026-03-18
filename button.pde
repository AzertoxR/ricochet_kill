class Button{
    PVector _pos,_size;
    boolean _pushed_state;

    String _label;
    String _path_sprite;
    color _main_c = color(253,169,135);
    color _secondary_c = color (216,70,37);
     
    Button(){
        _pos = new PVector(width/2, height/2);
        _size = new PVector(width/16,height/16);
        _label = "Not def";
    }

    Button(float x, float y, float w, float h,color main_c,color secondary_c, String label){
        _pos = new PVector(x,y);
        _size = new PVector(w,h);
        _main_c = main_c;
        _secondary_c = secondary_c;
        _label = label;
    }

    Button(float x, float y, float w, float h, String text, boolean is_sprite){
        _pos = new PVector(x,y);
        _size = new PVector(w,h);
        if (is_sprite) _path_sprite = text;
        else _label = text; 
        
    }


    void draw_button(){
        if (is_hovered()) fill(_main_c);
        else fill(_secondary_c);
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
        if (is_hovered()) fill(_main_c);
        else fill(_secondary_c);
        rect(_pos.x,_pos.y,_size.x,_size.y,10);
        PImage sprite_but = loadImage(_path_sprite);
        image(sprite_but,_pos.x,_pos.y);
    }

}