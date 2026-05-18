class Button{
    // Position et taille du bouton dans la fenetre
    PVector _pos,_size;
    boolean _pushed_state;

    // Un bouton peut afficher soit un texte, soit une image
    String _label;
    String _path_sprite;
    PImage _sprite_but;
    PImage _sprite_but_1;
    PImage _sprite_but_2;
     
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

    Button(float x, float y, String path, String path2){
        _pos = new PVector(x,y);
        _sprite_but_1 = loadImage(path);
        _sprite_but_2 = loadImage(path2);
        _size = new PVector(_sprite_but_1.width,_sprite_but_1.height);
    }

    void draw_button(){
        // Changement de couleur quand la souris passe dessus
        if (is_hovered()) fill(MAIN_C);
        else fill(SECONDARY_C);
        rect(_pos.x,_pos.y,_size.x,_size.y,10);
        fill(255);
        textAlign(CENTER,CENTER);
        textSize(32);
        text(_label, _pos.x+_size.x/2, _pos.y + _size.y/2);
    }

    boolean is_hovered() {
        // Test simple de collision entre la souris et le rectangle du bouton
        return mouseX > _pos.x && mouseX < _pos.x + _size.x && mouseY > _pos.y && mouseY < _pos.y + _size.y;
    }

    void draw_button_wsprite(){
        // Meme principe que draw_button, mais avec un sprite au centre
        if (is_hovered()) fill(MAIN_C);
        else fill(SECONDARY_C);
        rect(_pos.x,_pos.y,_size.x,_size.y,10);
        image(_sprite_but,_pos.x,_pos.y);
    }

    void draw_button_wsprite(boolean state){
        // Meme principe que draw_button, mais avec un sprite au centre
        if (is_hovered()) fill(MAIN_C);
        else fill(SECONDARY_C);
        rect(_pos.x,_pos.y,_size.x,_size.y,10);
        if (state) image(_sprite_but_1,_pos.x,_pos.y);
        else image(_sprite_but_2,_pos.x,_pos.y);
    }

}
