class Enemy {
    float x, y;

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

    // Vélocités de chaque joint
    PVector velHead;
    PVector velNeck;

    PVector velShoulderL;
    PVector velShoulderR;

    PVector velHipL;
    PVector velHipR;

    PVector velKneeL;
    PVector velKneeR;

    PVector velFootL;
    PVector velFootR;

    final float GRAVITY = 0.4;
    final float FRICTION = 0.85; 
    final float FLOOR_Y = ROWS * CELL_SIZE;

    boolean alive = true;
    boolean ragdoll = false;
    Enemy(float x, float y) {
        this.x = x;
        this.y = y;

        initJoints();
        initVelocities();
    }
    void initVelocities() {
        velHead= new PVector(0, 0);
        velNeck = new PVector(0, 0);
        velShoulderL= new PVector(0, 0);
        velShoulderR= new PVector(0, 0);
        velHipL= new PVector(0, 0);
        velHipR= new PVector(0, 0);
        velKneeL= new PVector(0, 0);
        velKneeR= new PVector(0, 0);
        velFootL= new PVector(0, 0);
        velFootR= new PVector(0, 0);
    }
    void die(float impactVx, float impactVy) {
        if (!alive) return;

        _sound.playEnemyDeath();
        alive = false;
        ragdoll = true;

        // chaque joint reçoit une vélocité différente
        // la tête part plus fort (elle est en haut)
        float spread = 0.4;
        velHead.set(impactVx * 1.5 + random(-spread, spread),impactVy * 1.5 - 3);
        velNeck.set(impactVx * 1.2 + random(-spread, spread),impactVy * 1.2 - 2);
        velShoulderL.set(impactVx + random(-spread, spread),impactVy - 1);
        velShoulderR.set(impactVx + random(-spread, spread),impactVy - 1);
        velHipL.set(impactVx * 0.7 + random(-spread, spread),impactVy * 0.7);
        velHipR.set(impactVx * 0.7 + random(-spread, spread),impactVy * 0.7);
        velKneeL.set(impactVx * 0.5 + random(-spread, spread),impactVy * 0.5);
        velKneeR.set(impactVx * 0.5 + random(-spread, spread),impactVy * 0.5);
        velFootL.set(impactVx * 0.3 + random(-spread, spread),impactVy * 0.3);
        velFootR.set(impactVx * 0.3 + random(-spread, spread),impactVy * 0.3);
    }
    void updateJoint(PVector joint, PVector vel) {
        // gravité
        vel.y += GRAVITY;

        // déplacement
        joint.x += vel.x;
        joint.y += vel.y;

        // collision sol
        if (joint.y >= FLOOR_Y) {
            joint.y = FLOOR_Y;
            vel.y *= -0.2;   // petit rebond amorti
            vel.x *= FRICTION; // frottement au sol
        }

        // collision bords gauche/droite
        if (joint.x < 0){ joint.x = 0;vel.x *= -0.3; }
        if (joint.x > COLS * CELL_SIZE) { joint.x = COLS * CELL_SIZE; vel.x *= -0.3; }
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
    void drawIt() {
        if (ragdoll) {
            drawRagdoll();
        } else if (alive) {
            drawNormal(); // ton code de dessin actuel
        }
    }

    void drawRagdoll() {
        // même dessin que drawNormal() mais les joints bougent librement
        fill(80, 0, 0); // couleur "mort"
        noStroke();

        // tête
        quad(head.x-4, head.y-4, head.x+4, head.y-4,
             head.x+6, head.y+2, head.x-6, head.y+2);
        quad(head.x-6, head.y+2, head.x+6, head.y+2,
             head.x+4, head.y+8, head.x-4, head.y+8);

        // torse
        quad(shoulderL.x, shoulderL.y, shoulderR.x, shoulderR.y,
             hipR.x, hipR.y, hipL.x, hipL.y);

        // jambe gauche
        quad(hipL.x-2, hipL.y, hipL.x+2, hipL.y,
             kneeL.x+2, kneeL.y, kneeL.x-2, kneeL.y);
        quad(kneeL.x-2, kneeL.y, kneeL.x+2, kneeL.y,
             footL.x+2, footL.y, footL.x-2, footL.y);

        // jambe droite
        quad(hipR.x-2, hipR.y, hipR.x+2, hipR.y,
             kneeR.x+2, kneeR.y, kneeR.x-2, kneeR.y);
        quad(kneeR.x-2, kneeR.y, kneeR.x+2, kneeR.y,
             footR.x+2, footR.y, footR.x-2, footR.y);
    }
    void updateRagdoll() {
        if (!ragdoll) return;

        updateJoint(head,velHead);
        updateJoint(neck,velNeck);
        updateJoint(shoulderL,velShoulderL);
        updateJoint(shoulderR,velShoulderR);
        updateJoint(hipL,velHipL);
        updateJoint(hipR,velHipR);
        updateJoint(kneeL,velKneeL);
        updateJoint(kneeR,velKneeR);
        updateJoint(footL,velFootL);
        updateJoint(footR,velFootR);
        if (velHead.mag() < 0.1 && velFootL.mag() < 0.1 && velFootR.mag() < 0.1) {
            ragdoll = false; 
    }
    }

    void drawNormal() {
        if (!alive) return;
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
