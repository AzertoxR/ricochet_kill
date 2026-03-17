class Highscore{

    color _color;
    String[] _highest_score;

    Highscore(){
        _color = color(253,169,135);
        _highest_score = read_highscore_file();
    }

    void draw_highscore(){
        background(0);
        image(BG_MENU,(width-BG_MENU.width)/2, (height-BG_MENU.height)/2);
        fill(_color);
        rectMode(CORNER);
        rect(width/10,height/10,width/10*8, height/10*8,15);
        fill(255);
        textAlign(CENTER,CENTER);
        textSize(FONT_TITLE_SIZE);
        text("Meilleurs scores", width/2, height/4);
        
        textSize(FONT_SIZE);

        for (int i = 0; i < _highest_score.length; i++){
            text((i+1)+".  "+_highest_score[i], width/2 -FONT_SIZE/2, height/8*4+i*FONT_SIZE+i*10);
        }
    }

    String[] read_highscore_file (){
        String[] contenu = loadStrings("/data/highscore.txt");
        printArray(contenu);
        return contenu;

    }
}