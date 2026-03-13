class Button{
    PVector _pos,_size;
    boolean _pushed_state;

    String _label;

    color _main_c;
    color _secondary_c;
     
    Button(){
        _pos.x = width/2;
        _pos.y = height/2;
        _size.x = width/16;
        _size.y = height/16;
        _main_c = color(253,169,135);
        _secondary_c = color (216,70,37);
        _label = "Not def";
    }

    Button(float x, float y, float w, float h,color main_c,color secondary_c, String label){
        _pos.x = x;
        _pos.y = y;
        _size.x = w;
        _size.y = h;
        _main_c = main_c;
        _secondary_c = secondary_c;
        _label = label;
    }

    Button(float x, float y, float w, float h, String label){
        _pos.x = x;
        _pos.y = y;
        _size.x = w;
        _size.y = h;
        _label = label;
    }

    void draw_button(){
        if (isHovered()) fill(_main_c);
        else fill(_secondary_c);

        rect(_pos.x,_pos.y,_size.x,_size.y,10);
        textAlign(CENTER,CENTER);
        text(_label, _pos.x+_size.x/2, _pos.y + _size.y/2);
    }

    boolean isHovered() {
        return mouseX > _pos.x && mouseX < _pos.x + _size.x && mouseY > _pos.y && mouseY < _pos.y + _size.y;
    }

}