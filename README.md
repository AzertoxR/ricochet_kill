# ricochet_kill
Création d'un ricochet kill pour le projet d'année de L2 informatique 

Projet mené par : 
    -Aymeric Secheret
    -Baptiste ANGOT
    -Maxence BLANCHOT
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

# Notes de gameplay / règles (proposition)

Idées / règles du jeu :

Le joueur vise avec la souris. Le bras et le pistolet suivent la direction de la souris et le tir se fait au clic ou avec la touche espace.

Les balles se déplacent et rebondissent sur certains murs et objets. Les collisions sont prises en compte avec les murs, les obstacles, les objets interactifs et les ennemis.

Il y a des sons pour le tir, pour les collisions et pour les explosions, avec une option pour couper la musique et/ou tous les sons.

On peut avoir différents types d’obstacles. Un générateur électrique permet d’ouvrir ou de fermer une porte électrique qui bloque le passage aux cibles ou les tirs. Il y a des caisses, certaines cassables et d’autres incassables. Il y a aussi des objets explosifs qui déclenchent une explosion avec un rayon d’effet (TNT) . Un objet roulant peut être poussé par des collisions ou des explosions et peut servir d’objectif de niveau. D'ailleurs tous les objets doivent réagir si il est touché par une balle (petit recul /impact/se casse)

Si une caisse, un explosif ou un autre objet projeté touche le joueur, le joueur meurt et le niveau est perdu.

Le jeu comporte un système de score, avec un score par niveau et un score total sur toute la "run". Le score dépend du nombre de balles restantes à la fin du niveau. On peut implémenter un système de vies qui prends en compte le nombre de loupé de niveau. 
Il y a un menu principal pour lancer le jeu (et choisir un niveau avec une selection), une interface en jeu qui affiche le nombre de balles restantes, avec des boutons pour reset le niveau, changer de niveau, couper le son/musique et revenir au menu principal, ainsi qu’un menu de pause simple.

À la fin de chaque niveau, si le niveau est réussi, un message s’affiche avec le score et la possibilité de recommencer ou de passer au niveau suivant. En cas d’échec, un message s’affiche avec la possibilité de recommencer ou de revenir au menu.

Les balles ont un comportement précis : elles peuvent rebondir au maximum cinq fois(sauf si elles touchent un objet spécial ou une cible), avec un rebond réaliste (angle entrant égal à angle sortant), puis elles disparaissent après le dernier rebond.

Pour les niveaux, l’idée est de commencer par un premier niveau très simple pour comprendre les règles du jeu, puis soit de faire un niveau par personne, soit une progression de difficulté (simple, intermédiaire, avancé), à voir selon l’avancement du projet. 
Toutes les entités ont différents status c'est à dire vivant, explosé, mort, etc.. Il va probablement falloir une sprite avec ces différentes images. 

Ref du jeu : [text](https://www.snokido.fr/jeu/ricochet-kills-3)

Liste des boutons du menu : 
    -Play
    -Son
    -Paramètre
    -High Score
    -Achievements (plus tard)
    -Credits
