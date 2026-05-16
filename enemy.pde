class Enemy {
    float x, y;
    boolean alive= true;

    // Points d'articulation
    PVector head;
    PVector neck;

    PVector shoulderL;
    PVector shoulderR;

    PVector hipL;
    PVector hipR;

    PVector kneeL;
    PVector kneeR;

    PVector footL;
    PVector footR;

    Enemy(float x, float y) {
        this.x = x;
        this.y = y;

        initJoints();
    }
    
    void initJoints() {

        head = new PVector(x, y-24);
        neck = new PVector(x, y-18);

        shoulderL = new PVector(x-8, y-16);
        shoulderR = new PVector(x+8, y-16);

        hipL = new PVector(x-4, y+6);
        hipR = new PVector(x+4, y+6);

        kneeL = new PVector(x-4, y+12);
        kneeR = new PVector(x+4, y+12);

        footL = new PVector(x-4, y+24);
        footR = new PVector(x+4, y+24);
    }
    void kill() {
        alive = false;
    }
    boolean isAlive() {
        return alive;
    }
    void drawIt() {

        fill(0);
        noStroke();

        // tête 
        quad(head.x-4, head.y-4,
            head.x+4, head.y-4,
            head.x+6, head.y+2,
            head.x-6, head.y+2);

        quad(head.x-6, head.y+2,
            head.x+6, head.y+2,
            head.x+4, head.y+8,
            head.x-4, head.y+8);

        quad(head.x-7, head.y,
            head.x-5, head.y,
            head.x-5, head.y+1,
            head.x-7, head.y+1);

        quad(head.x+5, head.y,
            head.x+7, head.y,
            head.x+7, head.y+1,
            head.x+5, head.y+1);

        // torse
        quad(shoulderL.x, shoulderL.y,
            shoulderR.x, shoulderR.y,
            hipR.x, hipR.y,
            hipL.x, hipL.y);

        // manteau gauche
        quad(shoulderL.x, shoulderL.y,
            hipL.x, hipL.y+2,
            hipL.x-8, hipL.y+2,
            shoulderL.x-4, shoulderL.y+8);

        // manteau droit
        quad(shoulderR.x, shoulderR.y,
            hipR.x, hipR.y+2,
            hipR.x+8, hipR.y+2,
            shoulderR.x+4, shoulderR.y+8);

        // jambe gauche
        quad(hipL.x-2, hipL.y,
            hipL.x+2, hipL.y,
            kneeL.x+2, kneeL.y,
            kneeL.x-2, kneeL.y);

        quad(kneeL.x-2, kneeL.y,
            kneeL.x+2, kneeL.y,
            footL.x+2, footL.y,
            footL.x-2, footL.y);

        // jambe droite
        quad(hipR.x-2, hipR.y,
            hipR.x+2, hipR.y,
            kneeR.x+2, kneeR.y,
            kneeR.x-2, kneeR.y);

        quad(kneeR.x-2, kneeR.y,
            kneeR.x+2, kneeR.y,
            footR.x+2, footR.y,
            footR.x-2, footR.y);
        /*
        //voir les articulations 
        stroke(255,255,255);
        stroke(255,0,0);
        arc(head.x,head.y,5,5,PI,2*PI);
        arc(neck.x,neck.y,5,5,PI,2*PI);
        stroke(0,255,0);
        arc(shoulderL.x,shoulderL.y,5,5,PI,2*PI);
        arc(shoulderR.x,shoulderR.y,5,5,PI,2*PI);
        stroke(0,0,255);
        arc(hipL.x,hipL.y,5,5,PI,2*PI);
        arc(hipR.x,hipR.y,5,5,PI,2*PI);
        stroke(255,0,255);
        arc(kneeL.x,kneeL.y,5,5,PI,2*PI);
        arc(kneeR.x,kneeR.y,5,5,PI,2*PI);
        stroke(255,255,0);
        arc(footL.x,footL.y,5,5,PI,2*PI);
        arc(footR.x,footR.y,5,5,PI,2*PI);*/

    }
}