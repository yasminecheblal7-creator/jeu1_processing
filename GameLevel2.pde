class GameLevel2 {
  // Joueur
  float playerX;
  float playerY;
  // Lumières
  boolean[] buttons;
  float[] lightX;
  float[] lightY;
  float[] lightR;
  // Interrupteurs
  boolean[] interipteurMarche;
  float[] switchX;
  float[] switchY;
  // Jeu
  int nbEteintes;
  boolean gameOver;
  int tempsDepartNv2;
  int tempsActuelNv2;

  GameLevel2() {
    //creation des tableaux
    buttons = new boolean[13];
    lightX = new float[13];
    lightY = new float[13];
    lightR = new float[13];
    switchX = new float[13];
    switchY = new float[13];
    interipteurMarche = new boolean[13];
    //positions des lumiéres
    float[] tempLightX = {
      width/2.85, width/1.66, width/1.67, width/3.33, width/10,
      width/6.7, width/2.5, width/1.54, width/10, width/1.18,
      width/1.17, width/1.16, width/10
    };

    float[] tempLightY = {
      height/4.5, height/2.25, height/9, height/1.38, height/1.8,
      height/1.125, height/2.57, height/1.5, height/9, height/1.8,
      height/4.5, height/1.2, height/3.6
    };

    float[] tempLightR = {
      125, 125, 85, 105, 95, 85, 60, 65, 83, 105, 125, 100, 65
    };
    //positions des interrupteurs
    float[] tempSwitchX = {
      width/5, width/2.22, width/4, width/1.54, width/2.5,
      width/2.5, width/1.67, width/1.06, width/1.1, width/1.5,
      width/1.25, width/10, width/3.34
    };

    float[] tempSwitchY = {
      height/3, height/3.6, height/2, height/9, height/1.4,
      height/18, height/1.8, height/30, height/3, height/1.04,
      height/1.7, height/1.34, height/4.5
    };
    //initialisation
    for (int i = 0; i < 13; i++) {
      lightX[i] = tempLightX[i];
      lightY[i] = tempLightY[i];
      lightR[i] = tempLightR[i];

      switchX[i] = tempSwitchX[i];
      switchY[i] = tempSwitchY[i];

      buttons[i] = true;
      interipteurMarche[i] = false;
    }

    gameOver = false;
    nbEteintes = 0;
  }

  void draw() {

    background(255);

    // Temps
    tempsActuelNv2 = (millis() - tempsDepartNv2) / 1000;

    // Joueur
    playerX = mouseX;
    playerY = mouseY;
    // corps
    fill(255, 0, 0);
    rect(playerX, playerY, 10, 60);
    // tête
    fill(245, 245, 220);
    ellipse(playerX+5, playerY-8, 18, 18);

    stroke(0);
    strokeWeight(3);
    // bras
    line(playerX+5, playerY+15, playerX-12, playerY+20);
    line(playerX+5, playerY+15, playerX+22, playerY+20);

    // jambes
    line(playerX+5, playerY+60, playerX-8, playerY+75);
    line(playerX+5, playerY+60, playerX+18, playerY+75);
    noStroke();

    // Lumières
    fill(255, 255, 0, 150);
    noStroke();
    for (int i = 0; i < buttons.length; i++) {
      if (buttons[i]) {
        // halo externe
        fill(255, 255, 0, 60);
        circle(lightX[i], lightY[i], lightR[i]*2.5);

        // centre
        fill(255, 255, 0, 180);
        circle(lightX[i], lightY[i], lightR[i]*2);
      }
    }

    // Collision
    for (int i = 0; i < buttons.length; i++) {
      if (buttons[i]) {
        float d = dist(playerX, playerY, lightX[i], lightY[i]);
        if (d < lightR[i]) {
          gameOver = true;
          return;
        }
      }
    }

    // Interrupteurs
    for (int i = 0; i < buttons.length; i++) {

      if (playerX > switchX[i]-10 && playerX < switchX[i]+18 &&
        playerY > switchY[i]-10 && playerY < switchY[i]+20) {

        if (!interipteurMarche[i]) {
          buttons[i] = !buttons[i];
          interipteurMarche[i] = true;
        }
      } else {
        interipteurMarche[i] = false;
      }
    }

    // Interrupteurs (VISUEL)
    fill(0);
    for (int i = 0; i < switchX.length; i++) {
      fill(50);
      rect(switchX[i], switchY[i], 10, 14);

      fill(200);
      rect(switchX[i]+2, switchY[i]+2, 6, 6);
    }

    // Compteur
    nbEteintes = 0;
    for (int i = 0; i < buttons.length; i++) {
      if (!buttons[i]) nbEteintes++;
    }

    // UI
    fill(0);
    textAlign(LEFT);
    text("lights off: " + nbEteintes, 30, 30);

    textAlign(RIGHT);
    text("Time: " + tempsActuelNv2, width - 20, 30);

    // Game Over
    if (gameOver) {
      background(255, 0, 0);
      fill(255);
      textAlign(CENTER);
      textSize(40);
      text("GAME OVER", width/2, height/2);
      return;
    }

    // Temps limite
    if (tempsActuelNv2 >= 40) {
      gameOver = true;
    }
  }

  void start() {
    tempsDepartNv2 = millis();
    playerX = width/2;
    playerY = height/1.2;

    gameOver = false;
    nbEteintes = 0;

    for (int i = 0; i < buttons.length; i++) {
      buttons[i] = true;
      interipteurMarche[i] = false;
    }
  }
  //condition
  boolean isFinished() {
    return nbEteintes == 13;
  }

  boolean isGameOver() {
    return gameOver;
  }
  //ecran fin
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
