class GameLevel1 {
  //========== variables du snake==============
  float snakeX;
  float snakeY;
  float vitesseSnake;
  float vitesseX;
  float vitesseY;
  //direction
  int dirX = 0;
  int dirY = 0;
  //======variables du jeu===================
  int score;
  boolean finished;
  boolean gameOver;
  //======nourritue============
  float rectX;
  float rectY;
  color couleurRect;
  boolean rectMange;

  //constructeur
  GameLevel1() {
    //position initiale
    snakeX = 100;
    snakeY = 100;
    //vitesse initiale
    vitesseSnake = 2;
    vitesseX = 0;
    vitesseY = 0;
    //etat du jeu
    gameOver = false;
    finished = false;
    score = 0;
    //generation d carré
    rectX = random(40, width - 40);
    rectY = random(40, height - 200);
    couleurRect = color(random(256), random(256), random(256));
    rectMange = false;
  }

  void draw() {
    background(135, 206, 235);
    //nuages animés
    for (int i = 0; i < 6; i++) {
      float cx = (frameCount*0.3 + i*200) % width;
      float cy = 80 + (i % 2) * 60;

      fill(255);
      ellipse(cx, cy, 60, 40);
      ellipse(cx+20, cy, 60, 40);
      ellipse(cx+10, cy-10, 60, 40);
    }
    noStroke();
    //nourriture
    fill(couleurRect);
    rect(rectX, rectY, 30, 30);
    //SERPENT (TÊTE)
    fill(0, 200, 0);
    ellipse(snakeX, snakeY, 20, 20);

    // petit corps derrière
    ellipse(snakeX - vitesseX*5, snakeY - vitesseY*5, 18, 18);
    ellipse(snakeX - vitesseX*10, snakeY - vitesseY*10, 16, 16);
    //mouvement du serpent
    snakeX += vitesseX;
    snakeY += vitesseY;
    // GAME OVER AFFICHAGE
    if (gameOver) {
      fill(255, 0, 0);
      textSize(40);
      textAlign(CENTER);
      text("GAME OVER", width/2, height/2);
      return;
    }
    // COLLISION AVEC LA NOURRITURE
    rectMange = snakeX > rectX && snakeX < rectX + 30 &&
      snakeY > rectY && snakeY < rectY + 30;

    if (rectMange) {
      score++;
      vitesseSnake += 0.2;
      // mise à jour vitesse actuelle
      vitesseX = dirX * vitesseSnake;
      vitesseY = dirY * vitesseSnake;
      // limite de vitesse
      vitesseSnake = min(vitesseSnake, 5);
      // nouvelle nourriture
      rectX = random(15, width - 15);
      rectY = random(15, height - 150);
      couleurRect = color(random(256), random(256), random(256));
    }    // AFFICHAGE SCORE
    fill(0);
    textSize(24);
    text("Score: " + score, 50, 50);
    // COLLISION MURS
    if (snakeX < 10 || snakeX > width-10 || snakeY < 10 || snakeY > height-10) {
      gameOver = true;
    }  // CONDITION DE VICTOIRE
    if (score >= 5) {
      finished = true;
    }
  }
  // CHANGEMENT DE DIRECTION
  void changeDirection(int keyCode) {
    if (keyCode == UP) {
      dirX = 0;
      dirY = -1;
    } else if (keyCode == DOWN) {
      dirX = 0;
      dirY = 1;
    } else if (keyCode == LEFT) {
      dirX = -1;
      dirY = 0;
    } else if (keyCode == RIGHT) {
      dirX = 1;
      dirY = 0;
    }
    // applique la direction avec la vitesse
    vitesseX = dirX * vitesseSnake;
    vitesseY = dirY * vitesseSnake;
  }
  // VERIF VICTOIRE
  boolean isFinished() {
    return finished;
  } // RESET DU JEU
  void reset() {
    snakeX = 100;
    snakeY = 100;
    vitesseSnake = 2;
    vitesseX = 0;
    vitesseY = 0;
    dirX = 0;
    dirY = 0;

    score = 0;
    gameOver = false;
    finished = false;

    rectX = random(40, width - 40);
    rectY = random(40, height - 200);
  }  // ÉCRAN FIN (RESTART)
  void drawEndScreen(String message) {
    fill(0, 0, 0, 150);
    rect(0, 0, width, height);

    fill(255);
    textAlign(CENTER);
    textSize(50);
    text(message, width/2, height/2);

    // bouton restart
    fill(0, 150, 255);
    rect(width/2 - 100, height/2 + 50, 200, 60);

    fill(255);
    textSize(25);
    text("RESTART", width/2, height/2 + 90);
  }
}
