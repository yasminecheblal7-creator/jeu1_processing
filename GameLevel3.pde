class GameLevel3 {
  // OBSTACLES
  float[] obsX;
  float[] obsY;
  float[] obsW;
  float[] obsH;
  // BALLE
  int r = 25;
  float x;
  float y;
  float vx;
  float vy;
  float gravity;
  // ETAT DU JEU
  boolean gameOver;
  boolean started;
  boolean win;
  int tempsVictoire;
  // TROU ENTRE LES OBSTACLES
  float[] gapY;
  float gapHeight = 300;

  GameLevel3() {

    obsX = new float[8];
    obsW = new float[8];

    gravity = 0.2;
    gapY = new float[8];
    // placement initial des obstacles
    for (int i = 0; i < 8; i++) {
      obsX[i] = width + i * 300;
      gapY[i] = random(200, height - 200);
      obsW[i] = 40;
    }

    reset();
  }
  // RESET DU NIVEAU
  void reset() {
    x = 10;
    y = height/1.8 - 10;
    vx = 1;
    vy = 0;

    gameOver = false;
    started = false;
    win = false;
    tempsVictoire = 0;
  }

  void draw() {

    background(135, 206, 235);

    fill(0, 255, 0);
    rect(0, height-100, width, 100);

    // balle
    fill(255, 223, 0);
    circle(x, y, r);
    //mouvement de la balle
    if (!gameOver && started) {
      x += vx;
      y += vy;
      vy += gravity;
    }

    // support
    fill(0);
    rect(0, height/1.8, width/10, height/18);

    // obstacles
    fill(255, 0, 0);

    for (int i = 0; i < obsX.length; i++) {

      float topHeight = gapY[i] - gapHeight/2;
      float bottomY = gapY[i] + gapHeight/2;

      // haut
      fill(255, 0, 0);
      rect(obsX[i], 0, 40, topHeight);

      fill(200, 0, 0);
      rect(obsX[i]+5, 0, 30, topHeight);

      // bas
      fill(255, 0, 0);
      rect(obsX[i], bottomY, 40, height - bottomY);

      fill(200, 0, 0);
      rect(obsX[i]+5, bottomY, 30, height - bottomY);
      //collision avec les obs
      if (x + r/2 > obsX[i] && x - r/2 < obsX[i] + 40) {

        if (y - r/2 < topHeight || y + r/2 > bottomY) {
          gameOver = true;
        }
      }
    }

    // sol
    if (y + r/2 > height - 100) {
      y = height - 100 - r/2;
      gameOver = true;
    }

    // win
    if (x + r > width && !gameOver) {
      win = true;
    }

    // affichage fin
    if (gameOver) {
      vx = 0;
      vy = 0;
      fill(255, 0, 0);
      textSize(50);
      textAlign(CENTER);
      text("GAME OVER", width/2, height/2);
      return;
    }
    //affichage victoire
    if (win) {

      if (tempsVictoire == 0) {
        tempsVictoire = millis();
      }

      vx = 0;
      vy = 0;

      fill(0, 200, 0);
      textSize(50);
      textAlign(CENTER);
      text("YOU WIN", width/2, height/2);



      return;
    }


    // mouvement obstacles
    for (int i = 0; i < 8; i++) {

      obsX[i] -= 2;

      if (obsX[i] < -40) {

        float maxX = 0;

        for (int j = 0; j < obsX.length; j++) {
          if (obsX[j] > maxX) {
            maxX = obsX[j];
          }
        }

        float spacing = random(280, 400); // 👈 espace variable

        obsX[i] = maxX + spacing;

        gapY[i] = random(200, height - 200);
      }
    }
  }
  //saut
  void jump() {
    if (!started) {
      started = true;
    }

    if (!gameOver) {
      vy = -3;
    }
  }
  //verification victoire
  boolean isFinished() {
    return win && millis() - tempsVictoire > 2000;
  }
  //verification defaite
  boolean isGameOver() {
    return gameOver;
  }
  //ecran de fin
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
