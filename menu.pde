class Menu {
    //Indique quel menu doit être affiché
    int _state;

    // Background
    PImage _title_sprite = loadImage("data/img/title.png");

    ArrayList<Button> _list_button;
    String[] _button_text = {"Jouer","Highscore","Paramètres","Quitter"};

    //Alt menu
    Highscore _hs_menu;

    Menu(){
        _state = MAIN_MENU;
        _list_button = new ArrayList<Button>();
        _hs_menu = new Highscore();
    }
    
    void draw(){
        switch(_state){
            case GAME :
                clear_button();
                _game.setup();
                draw_game();
                break;

            case MAIN_MENU :
                clear_button();
                main_menu_setup();
                main_menu_draw();
                break;
            
            case SETTINGS :
                clear_button();

                break;
            
            case PAUSE : 
                clear_button();

                break;

            case HIGHSCORE :
                clear_button();
                _hs_menu.draw_highscore();
                break;

        }
    }

    void mousePressed(){
        println("Execution d'une pression bouton");
        for (Button b : _list_button){
            if(b.is_hovered()){

                switch(b._label){
                    case "Jouer" :
                        _state = GAME;
                        break;

                    case "Highscore" :
                        _state = HIGHSCORE;
                        break;
                    
                    case "Paramètres" :
                        _state = SETTINGS;
                        break;
                    
                    case "Quitter" : 
                        quit_button();
                        break;

                }            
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

    void draw_game(){
        _game.update();
    }

    void clear_button (){
        _list_button.clear();
    }

    void quit_button (){
        exit();
    }
}
