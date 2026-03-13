class Menu {

    int _state;
    Button test = new Button();

    PImage _bg_menu = loadImage("data/img/background_menu.png");
    PImage _title = loadImage("data/img/title.png");
    ArrayList<Button> _list_button;

    Menu(){
        _state = MAIN_MENU;
        _list_button = new ArrayList<Button>();
    }
    
    void draw(){
        switch(_state){
            case GAME :
                _game.setup();
                draw_game();
                break;
            case MAIN_MENU :
                main_menu_setup();
                main_menu_draw();
                break;
            
            case SETTINGS :

                break;
            
            case PAUSE : 

                break;

        }
    }

    void main_menu_setup(){
        for(int i = 0; i <4; i++){
            _list_button.add(new Button(POS_BUTTON_MAIN[i].x,POS_BUTTON_MAIN[i].y, DIM_BUT.x,DIM_BUT.y,"test"));
        }
    }

    void main_menu_draw(){
        image(_bg_menu,(width-_bg_menu.width)/2, (height-_bg_menu.height)/2);
        image(_title,(width-_title.width)/2, (height-_title.height)/8);
        for (int i = 0; i < 4; i++ ){ 
            _list_button[i].draw_button();
        }
    }

    void draw_game(){
        _game.update();
    }
}