/*class save {

    save(){

    }

    void save_game() { // Sauvegarde état courant de la partie dans un fichier JSON enregistré dans data/save
        JSONObject save = new JSONObject();

        // Position + déplacement pacman 
        JSONObject hero = new JSONObject();
        hero.setFloat("x", _hero._position.x);
        hero.setFloat("y", _hero._position.y);
        hero.setFloat("dx", _hero._direction.x);
        hero.setFloat("dy", _hero._direction.y);
        save.setJSONObject("hero", hero);

        // Vie et score
        save.setInt("score", _hero._score);
        save.setInt("bullet", _hero._lives);

        // position et déplacement des fantômes
        JSONArray ennemy = new JSONArray();

        for (int i = 0; i < _ghosts.length; i++) {
            JSONObject g = new JSONObject();
            g.setFloat("x", _ghosts[i]._position.x);
            g.setFloat("y", _ghosts[i]._position.y);
            g.setFloat("dx", _ghosts[i]._direction.x);
            g.setFloat("dy", _ghosts[i]._direction.y);
            ghosts.append(g);
        }

        save.setJSONArray("ghosts", ghosts);

        // état du plateau de jeu => enregistré sous formes de tableau dans un tableau 
        JSONArray cells = new JSONArray();
        for (int i = 0; i < _board._nb_cells_y - 1; i++) {
            JSONArray row = new JSONArray();
            for (int j = 0; j < _board._nb_cells_x; j++) {
            row.append(_board._cells[i][j].ordinal());
            }
            cells.append(row);
        }
        save.setJSONArray("cells", cells);

        // Sauvegarde le fichier
        saveJSONObject(save, "/data/save/savegame.json");
        println("Partie sauvegardée !");
    }


}


*/