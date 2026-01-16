enum TypeCells {
    Player, Enemy, Wall, Objects, Empty
}

class Board {

    TypeCells[][] _cells;
    String [] _lvlContenu;

    int _nbCellsY;
    int _nbCellsX;

    Board(int n_lvl){
        _lvlContenu = loadStrings("data/lvl/"+n_lvl+".txt");
        _nbCellsY =_lvlContenu.length;
        _nbCellsX = _lvlContenu[0].length();
        _cells = new TypeCells[_nbCellsY][_nbCellsX];
        create_board();

    }
    void setup(){
        return
    }

    void create_board(){
        for (int i = 0; i < _nbCellsY; i++){
            for (int j = 0; j< _nbCellsX; j++){
                char c = _lvlContenu[i].charAt(j);
                switch(c){
                case 'P' : _cells[i][j] = TypeCells.Player; break;
                case 'X' : _cells[i][j] = TypeCells.Empty; break;
                case 'W' : _cells[i][j] = TypeCells.Wall; break;
                case 'O' : _cells[i][j] = TypeCells.Objects; break;
                case 'E' : _cells[i][j] = TypeCells.Enemy; break;

                }
                
            }
        }
    }
}