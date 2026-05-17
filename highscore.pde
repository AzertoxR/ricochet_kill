class Highscore{
    
    String[] _highest_score;
    final int _max_scores = 5;

    Highscore(){
        _highest_score = read_highscore_file();
    }

    void draw_highscore(){
        background(0);
        image(BG_MENU,(width-BG_MENU.width)/2, (height-BG_MENU.height)/2);
        fill(MAIN_C);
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
        ArrayList<ScoreEntry> entries = read_entries();
        String[] contenu = new String[entries.size()];

        for (int i = 0; i < entries.size(); i++) {
            ScoreEntry entry = entries.get(i);
            contenu[i] = entry._pseudo + "  " + entry._score;
        }

        return contenu;
    }

    boolean is_highscore(int score){
        ArrayList<ScoreEntry> entries = read_entries();

        if (entries.size() < _max_scores) {
            return true;
        }

        return score > entries.get(entries.size() - 1)._score;
    }

    void save_score(String pseudo, int score){
        ArrayList<ScoreEntry> entries = read_entries();
        String cleanPseudo = trim(pseudo);

        if (cleanPseudo.length() == 0) {
            cleanPseudo = "Joueur";
        }

        cleanPseudo = cleanPseudo.replace(';', '_');
        entries.add(new ScoreEntry(cleanPseudo, score));
        sort_entries(entries);

        while (entries.size() > _max_scores) {
            entries.remove(entries.size() - 1);
        }

        String[] lines = new String[entries.size()];
        for (int i = 0; i < entries.size(); i++) {
            ScoreEntry entry = entries.get(i);
            lines[i] = entry._pseudo + ";" + entry._score;
        }

        saveStrings("data/highscore.txt", lines);
        _highest_score = read_highscore_file();
    }

    ArrayList<ScoreEntry> read_entries(){
        ArrayList<ScoreEntry> entries = new ArrayList<ScoreEntry>();
        String[] lines = loadStrings("highscore.txt");

        if (lines == null) {
            return entries;
        }

        for (int i = 0; i < lines.length; i++) {
            ScoreEntry entry = parse_entry(lines[i]);
            if (entry != null) {
                entries.add(entry);
            }
        }

        sort_entries(entries);
        return entries;
    }

    ScoreEntry parse_entry(String line){
        String cleanLine = trim(line);

        if (cleanLine.length() == 0) {
            return null;
        }

        String pseudo = "Joueur";
        String scoreText = cleanLine;

        if (cleanLine.indexOf(';') >= 0) {
            String[] parts = split(cleanLine, ';');
            if (parts.length >= 2) {
                pseudo = trim(parts[0]);
                scoreText = trim(parts[1]);
            }
        }

        try {
            return new ScoreEntry(pseudo, Integer.parseInt(scoreText));
        } catch (Exception e) {
            return null;
        }
    }

    void sort_entries(ArrayList<ScoreEntry> entries){
        for (int i = 1; i < entries.size(); i++) {
            ScoreEntry current = entries.get(i);
            int j = i - 1;

            while (j >= 0 && entries.get(j)._score < current._score) {
                entries.set(j + 1, entries.get(j));
                j--;
            }

            entries.set(j + 1, current);
        }
    }
}

class ScoreEntry {
    String _pseudo;
    int _score;

    ScoreEntry(String pseudo, int score){
        _pseudo = pseudo;
        _score = score;
    }
}
