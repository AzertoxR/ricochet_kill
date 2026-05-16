class Menu {
    //Indique quel menu doit être affiché
    int _state;
    int _old_state;
    // Background
    PImage _title_sprite = loadImage("data/img/title.png");

    ArrayList<Button> _list_button;
    String[] _button_text = {"Jouer","Highscore","Paramètres","Quitter"};
    String[] _pause_button_text = {"Reprendre","Sauvegarder","Charger","Menu principal"};
    String _pause_message = "";
    int _pause_message_timer = 0;

    Button _back_button = new Button(BACK_BUT_POS.x,BACK_BUT_POS.y,"data/img/Back_button.png");

    //Alt menu
    Highscore _hs_menu;
    Settings _settings_menu;

    Menu(){
        _state = MAIN_MENU;
        _list_button = new ArrayList<Button>();
        _hs_menu = new Highscore();
        _settings_menu = new Settings();
    }
    
    void draw(){
        switch(_state){
            case GAME :
                clear_board();
                draw_game();
                _back_button.draw_button_wsprite();
                break;

            case MAIN_MENU :
                clear_board();                
                main_menu_setup();
                main_menu_draw();
                break;
            
            case SETTINGS :
                clear_board();  
                _settings_menu.draw_settings();
                _back_button.draw_button_wsprite();

                break;
            
            case PAUSE : 
                background(0);
                _game.drawPaused();
                draw_pause_overlay();
                pause_menu_setup();
                pause_menu_draw();

                break;

            case HIGHSCORE :
                clear_board();  
                _hs_menu.draw_highscore();
                _back_button.draw_button_wsprite();
                break;

        }
    }

    void mousePressed(){
        boolean clickedButton = false;

        for (Button b : _list_button){
            if(b.is_hovered()){
                clickedButton = true;

                switch(b._label){
                    case "Jouer" :
                        _old_state = _state;
                        _state = GAME;
                        break;

                    case "Highscore" :
                        _old_state = _state;
                        _state = HIGHSCORE;
                        break;
                    
                    case "Paramètres" :
                        _old_state = _state;
                        _state = SETTINGS;
                        break;
                    
                    case "Quitter" : 
                        quit_button();
                        break;

                    case "Reprendre" :
                        _state = GAME;
                        _old_state = -1;
                        break;

                    case "Sauvegarder" :
                        _save.saveGame(_game);
                        set_pause_message("Partie sauvegardee");
                        break;

                    case "Charger" :
                        if (_save.loadGame(_game)) {
                            _state = GAME;
                            _old_state = -1;
                        } else {
                            set_pause_message("Aucune sauvegarde");
                        }
                        break;

                    case "Menu principal" :
                        _state = MAIN_MENU;
                        _old_state = -1;
                        break;

                }            
            }
        }
        if (_state == GAME && !clickedButton) _game.mousePressed();
        if (_state != MAIN_MENU && _state != PAUSE){
            if(_back_button.is_hovered()){
                _state = _old_state;
                _old_state = -1;
            }
        }
    }

    void keyPressed(){
        if (key == ESC && (_state == GAME || _state == PAUSE)) {
            key = 0;

            if (_state == GAME) {
                _old_state = GAME;
                _state = PAUSE;
            } else if (_state == PAUSE) {
                _state = GAME;
                _old_state = -1;
            }
        }
    }

    void main_menu_setup(){ // Setup de la liste des boutons
        for(int i = 0; i <4; i++){
            PVector pos = POS_BUTTON_MAIN.get(i);
            _list_button.add(new Button(pos.x,pos.y, DIM_BUT.x,DIM_BUT.y,_button_text[i]));
        }
    }

    void main_menu_draw(){ // Display du main menu
        Button but;

        image(BG_MENU,(width-BG_MENU.width)/2, (height-BG_MENU.height)/2);
        image(_title_sprite,(width-_title_sprite.width)/2, (height-_title_sprite.height)/8);

        for (int i = 0; i < _list_button.size(); i++ ){ 
            but = _list_button.get(i);
            but.draw_button();
        }
    }

    void pause_menu_setup(){
        clear_button();

        for(int i = 0; i < _pause_button_text.length; i++){
            PVector pos = POS_BUTTON_MAIN.get(i);
            _list_button.add(new Button(pos.x, pos.y, DIM_BUT.x, DIM_BUT.y, _pause_button_text[i]));
        }
    }

    void pause_menu_draw(){
        fill(255);
        textAlign(CENTER, CENTER);
        textSize(FONT_TITLE_SIZE);
        text("Pause", width/2, height/4);

        for (Button but : _list_button){
            but.draw_button();
        }

        if (_pause_message_timer > 0) {
            textSize(28);
            text(_pause_message, width/2, height - 120);
            _pause_message_timer--;
        }
    }

    void draw_pause_overlay(){
        fill(0, 180);
        noStroke();
        rect(0, 0, width, height);
    }

    void set_pause_message(String message){
        _pause_message = message;
        _pause_message_timer = 120;
    }

    void draw_game(){
        _game.update();
    }

    void clear_button (){
        _list_button.clear();
    }

    void quit_button (){
        exit();
    }
    void clear_board(){
        clear_button();
        background(0);
    }
}
