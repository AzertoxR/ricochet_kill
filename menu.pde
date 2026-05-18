class Menu {
    //Indique quel menu doit être affiché
    int _state;
    int _old_state;
    // Background
    PImage _title_sprite = loadImage("data/img/title.png");

    ArrayList<Button> _list_button;
    String[] _button_text = {"Jouer","Highscore","Paramètres","Quitter"};
    String[] _pause_button_text = {"Reprendre","Sauvegarder","Charger","Menu principal"};
    String[] _level_files = new String[0];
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
        // Choisit l'ecran a afficher selon l'etat courant du menu
        switch(_state){
            case GAME :
                clear_board();
                draw_game();
                if (_game._state == GameState.WIN) {
                    win_menu_setup();
                    win_menu_draw();
                }
                else if(_game._state == GameState.LOSE){
                    loose_menu_setup();
                    loose_menu_draw();
                }
                break;

            case MAIN_MENU :
                clear_board();                
                main_menu_setup();
                main_menu_draw();
                break;

            case LEVEL_SELECT :
                clear_board();
                level_select_setup();
                level_select_draw();
                _back_button.draw_button_wsprite();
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
        // Les clics sont traites ici pour eviter que les menus declenchent le jeu
        int stateBeforeClick = _state;
        boolean clickedButton = false;

        for (Button b : _list_button){
            if(b.is_hovered()){
                clickedButton = true;

                switch(b._label){
                    case "Jouer" :
                        _old_state = _state;
                        _state = LEVEL_SELECT;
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

                    case "Accueil" :
                        _state = MAIN_MENU;
                        _old_state = -1;
                        break;

                    case "Recommencer" :
                        _game = new Game(_game._levelFile);
                        _state = GAME;
                        _old_state = -1;
                        break;

                    case "Niveau suivant" :
                        launch_next_level_or_select();
                        break;

                }            
            }
        }
        if (stateBeforeClick == LEVEL_SELECT && clickedButton) {
            launch_level_from_click();
        }
        if (_state == GAME && _game._state == GameState.PLAYING && !clickedButton) _game.mousePressed();
        if (_state != MAIN_MENU && _state != PAUSE && _state != GAME){
            if(_back_button.is_hovered()){
                _state = _old_state;
                _old_state = -1;
            }
        }
        if (_state == SETTINGS){
            if(_settings_menu._volume_but.is_hovered()){
                if (_settings_menu._vol_state) _settings_menu.changeVolState(false);
                else _settings_menu.changeVolState(true);
            }
        }
    }

    void keyPressed(){
        // Echap alterne entre jeu et pause, sinon on transmet au jeu
        if (key == ESC && ((_state == GAME && _game._state == GameState.PLAYING) || _state == PAUSE)) {
            key = 0;

            if (_state == GAME) {
                _old_state = GAME;
                _state = PAUSE;
            } else if (_state == PAUSE) {
                _state = GAME;
                _old_state = -1;
            }
        } else if (_state == GAME) {
            _game.keyPressed();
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

    void level_select_setup(){
        // Cree une grille de boutons adaptee au nombre de niveaux trouves
        _level_files = get_level_files();
        clear_button();

        int count = _level_files.length;
        if (count == 0) return;

        int columns = ceil(sqrt(count));
        columns = constrain(columns, 1, min(6, count));
        int rows = ceil(count / (float)columns);
        float gap = 20;
        float maxGridW = width * 0.75;
        float maxGridH = height * 0.45;
        float buttonW = min(220, (maxGridW - (columns - 1) * gap) / columns);
        float buttonH = min(90, (maxGridH - (rows - 1) * gap) / rows);
        float gridW = columns * buttonW + (columns - 1) * gap;
        float gridH = rows * buttonH + (rows - 1) * gap;
        float startX = width/2 - gridW/2;
        float startY = height/2 - gridH/2 + 80;

        for (int i = 0; i < count; i++) {
            int col = i % columns;
            int row = i / columns;
            float x = startX + col * (buttonW + gap);
            float y = startY + row * (buttonH + gap);
            _list_button.add(new Button(x, y, buttonW, buttonH, level_label(_level_files[i])));
        }
    }

    void level_select_draw(){
        image(BG_MENU,(width-BG_MENU.width)/2, (height-BG_MENU.height)/2);

        fill(255);
        textAlign(CENTER, CENTER);
        textSize(FONT_TITLE_SIZE);
        text("Choix du niveau", width/2, height/4);

        if (_level_files.length == 0) {
            textSize(32);
            text("Aucun niveau dans data/lvl", width/2, height/2);
            return;
        }

        for (Button but : _list_button){
            but.draw_button();
        }
    }

    void launch_level_from_click(){
        for (int i = 0; i < _list_button.size(); i++) {
            Button button = _list_button.get(i);
            if (button.is_hovered()) {
                _game = new Game(_level_files[i]);
                _state = GAME;
                _old_state = -1;
                return;
            }
        }
    }

    String[] get_level_files(){
        // Lecture dynamique du dossier data/lvl pour ne pas figer la liste
        java.io.File folder = new java.io.File(sketchPath("data/lvl"));
        if (!folder.exists() || !folder.isDirectory()) {
            return new String[0];
        }

        java.io.File[] files = folder.listFiles();
        if (files == null) return new String[0];

        ArrayList<String> levels = new ArrayList<String>();
        for (int i = 0; i < files.length; i++) {
            String name = files[i].getName();
            if (files[i].isFile() && name.toLowerCase().endsWith(".txt")) {
                levels.add(name);
            }
        }

        sort_level_files(levels);

        String[] result = new String[levels.size()];
        for (int i = 0; i < levels.size(); i++) {
            result[i] = levels.get(i);
        }
        return result;
    }

    void sort_level_files(ArrayList<String> levels){
        // Tri numerique simple pour afficher 1.txt, 2.txt, 3.txt...
        for (int i = 1; i < levels.size(); i++) {
            String current = levels.get(i);
            int j = i - 1;
            while (j >= 0 && compare_level_files(levels.get(j), current) > 0) {
                levels.set(j + 1, levels.get(j));
                j--;
            }
            levels.set(j + 1, current);
        }
    }

    int compare_level_files(String a, String b){
        int levelA = level_number(a);
        int levelB = level_number(b);
        if (levelA != levelB) return levelA - levelB;
        return a.compareTo(b);
    }

    int level_number(String fileName){
        String name = fileName;
        int dot = name.lastIndexOf('.');
        if (dot > 0) {
            name = name.substring(0, dot);
        }

        try {
            return Integer.parseInt(name);
        } catch (Exception e) {
            return 999999;
        }
    }

    String level_label(String fileName){
        int level = level_number(fileName);
        if (level != 999999) {
            return "Niveau " + level;
        }
        return fileName;
    }

    void win_menu_setup(){
        clear_button();

        String[] labels = {"Accueil", "Recommencer", "Niveau suivant"};
        float buttonW = 280;
        float buttonH = 70;
        float gap = 22;
        float totalW = labels.length * buttonW + (labels.length - 1) * gap;
        float startX = width/2 - totalW/2;
        float y = height - 135;

        for (int i = 0; i < labels.length; i++) {
            float x = startX + i * (buttonW + gap);
            _list_button.add(new Button(x, y, buttonW, buttonH, labels[i]));
        }
    }

    void loose_menu_setup(){
        clear_button();

        String[] labels = {"Accueil", "Recommencer"};
        float buttonW = 280;
        float buttonH = 70;
        float gap = 22;
        float totalW = labels.length * buttonW + (labels.length - 1) * gap;
        float startX = width/2 - totalW/2;
        float y = height - 135;

        for (int i = 0; i < labels.length; i++) {
            float x = startX + i * (buttonW + gap);
            _list_button.add(new Button(x, y, buttonW, buttonH, labels[i]));
        }

    }

    void loose_menu_draw(){
        for (Button but : _list_button){
            but.draw_button();
        }
    }
    void win_menu_draw(){
        for (Button but : _list_button){
            but.draw_button();
        }
    }

    void launch_next_level_or_select(){
        // Passe au niveau suivant, ou revient au choix des niveaux si c'est fini
        String nextLevel = next_level_file(_game._levelFile);

        if (nextLevel != null) {
            _game = new Game(nextLevel);
            _state = GAME;
            _old_state = -1;
        } else {
            _state = LEVEL_SELECT;
            _old_state = MAIN_MENU;
        }
    }

    String next_level_file(String currentLevelFile){
        String[] levels = get_level_files();

        for (int i = 0; i < levels.length; i++) {
            if (levels[i].equals(currentLevelFile)) {
                if (i + 1 < levels.length) {
                    return levels[i + 1];
                }
                return null;
            }
        }

        return levels.length > 0 ? levels[0] : null;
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
