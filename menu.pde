class Menu {

    int _state;
    Button test = new Button();

    PImage _bg_menu = loadImage("data/img/background_menu.png");
    PImage _title = loadImage("data/img/title.png");

    Menu(){
        _state = MAIN_MENU;
    }
    
    void draw(){
        switch(_state){
            case GAME :
                _game.setup();
                draw_game();
                break;
            case MAIN_MENU :
                draw_main_menu();
                break;
            
            case SETTINGS :

                break;
            
            case PAUSE : 

                break;

        }
    }

    void draw_main_menu(){
        image(_bg_menu,(width-_bg_menu.width)/2, (height-_bg_menu.height)/2);
        image(_title,(width-_title.width)/2, (height-_title.height)/8);
        test.draw_button();
    }

    void draw_game(){
        _game.update();
    }
}