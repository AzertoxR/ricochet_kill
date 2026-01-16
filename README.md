# ricochet_kill
Création d'un ricochet kill pour le projet d'année de L2 informatique 

Projet mené par : 
    -Aymeric Secheret
    -
    -
    -

Le projet est écrit en processing, from scratch (?).
Il consiste en la création d'un "ricochet kill" qui est un jeu 2D ou notre personnage doit éliminer les ennemis à l'aide d'un pistolet.
Ce pistolet possède des balles rebondissantes et le joueur doit essayer de prédire ses rebonds pour atteindre les ennemis. Le joueur possède un nombre de balle limités et perd si il reste des ennemis vivant quand le barillet est vide.
Il peut y avoir des mécaniques de jeu implémenté à l'aide d'objet pour complexifier l'atteinte des ennemis.

Liste des classes
  •  Classe
      •  main
          •  Menu 
              •  Main menu
              •  Pause
              •  Scoreboard
              •  Game + HUD ?
          •  Game => Déplacement + Collision 
              •  Player
              •  Enemy
              •  board => Lecture de niveaux + cell qui correspond au niveau + Enum des types + Position de départ + Gestion des sprites 
              •  Bullet 
              •  Weapon
              •  Objets
              •  Particle 
              •  Button
              •  Lvl Loader
              •  Const
              •  Sound Manager

Qui s'occupe de quoi ? Entity Board Dessin 

Background en 1024*1024 et nombre de case 50*50 donc forcément 20/20 cases pour créer un niveau


Ref du jeu : [text](https://www.snokido.fr/jeu/ricochet-kills-3)