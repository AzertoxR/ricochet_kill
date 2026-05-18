class Settings{

    // Deux sprites pour representer l'etat actuel du son
    //Button _volume_off_but;
    Button _volume_but;
    boolean _vol_state = true;

    Settings(){
        PVector pos = POS_BUTTON_MAIN.get(0);
        //_volume_off_but = new Button(pos.x,pos.y,"data/img/volume_off.png");
        _volume_but = new Button(pos.x,pos.y,"data/img/volume_on.png", "data/img/volume_off.png");
    }

    void draw_settings(){
        //Setup du fond + couleur
        background(0);
        image(BG_MENU,(width-BG_MENU.width)/2, (height-BG_MENU.height)/2);
        fill(MAIN_C);

        //Rectangle pour donner impression de menu
        rectMode(CORNER);
        rect(width/10,height/10,width/10*8, height/10*8,15);

        //Affichage texte
        fill(255);
        textAlign(CENTER,CENTER);
        textSize(FONT_TITLE_SIZE);
        text("Paramètres", width/2, height/4);

        textSize(FONT_SIZE);
        draw_volume();
    }

    void draw_volume(){
        // Affiche l'icone correspondant a l'etat du volume
        if(_vol_state) {
            _volume_but.draw_button_wsprite(true);
            
        }
        else{
            _volume_but.draw_button_wsprite(false);
            
        } 
    }

    void changeVolState(boolean state){
        _vol_state = state;
        _sound.changeMutedState(state);
       
    }

}
