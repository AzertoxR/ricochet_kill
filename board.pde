enum TypeCells {
    Player, Enemy, Empty, VerticalWall, HorizontalWall, HiddenWall,Wall
}

class Board {
    PImage _bg;
    PImage _rightWall = loadImage("/data/img/right_wall.png");
    TypeCells[][] _cells;
    String [] _lvlContenu;

    int _nbCellsY;
    int _nbCellsX;

    Board(int n_lvl){
        _lvlContenu = loadStrings("data/lvl/"+n_lvl+".txt");
        _nbCellsY =_lvlContenu.length;
        _nbCellsX = _lvlContenu[0].length();
        _cells = new TypeCells[_nbCellsY][_nbCellsX];
        _bg = loadImage("/data/img/background.png");
        create_board();

    }
    void setup(){
        background(0);
        image(_bg,(width-_bg.width)/2,(height-_bg.height)/2);
        return;
    }
    void update(){
        drawBoard();
    }

    void create_board(){
        for (int i = 0; i < _nbCellsY; i++){
            for (int j = 0; j< _nbCellsX; j++){
                char c = _lvlContenu[i].charAt(j);
                switch(c){
                case 'P' : _cells[i][j] = TypeCells.Player; break;
                case 'X' : _cells[i][j] = TypeCells.Empty; break;
                case 'E' : _cells[i][j] = TypeCells.Enemy; break;
                case 'W' : _cells[i][j] = TypeCells.Wall; break;
                case 'H' : _cells[i][j] = TypeCells.HiddenWall;break;
                case 'V' : _cells[i][j] = TypeCells.VerticalWall;break;
                case 'O' : _cells[i][j] = TypeCells.HorizontalWall; break;
                }
            }
        }
    }

    void drawBoard (){
        for (int i = 0; i < _nbCellsY; i++){
            for (int j = 0; j < _nbCellsX; j++){
                if (_cells[i][j] == TypeCells.HorizontalWall){
                    image(_rightWall, j*CELL_SIZE, i*CELL_SIZE);
                }
            }
        }
    }
}

