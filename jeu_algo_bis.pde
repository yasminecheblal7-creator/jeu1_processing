// ===================== DECLARATION DES OBJETS =====================
PageAcceuil pageAcceuil;
GameLevel1 gameLevel1;
GameLevel2 gameLevel2;
GameLevel3 gameLevel3;
InstructionScreen instruction1;
InstructionScreen instruction2;
InstructionScreen instruction3;
// ===================== ETAT DU JEU =====================
// 0 = accueil
// 1 = instruction level 1
// 2 = jeu 1
// 3 = victoire 1
// 4 = instruction level 2
// 5 = jeu 2
// 6 = instruction level 3
// 7 = jeu 3
// 8 = fin
int etat = 0;

// =================variables utiles ======================
int tempsVictoire = 0;
int dureeAffichage = 2000;

void setup() {
  size(1000, 900);
  //creation des objets
  pageAcceuil = new PageAcceuil();
  gameLevel1 = new GameLevel1();
  gameLevel2 = new GameLevel2();
  gameLevel3 = new GameLevel3();
  //instruction level1
  instruction1 = new InstructionScreen(
    "Level 1: The Hungry Snake",
    new String[]{
    "Eat 5 squares",
    "You become faster each time",
    "Avoid walls!"
    }
    );
  //instruction level2
  instruction2 = new InstructionScreen(
    "Level 2: The Light Escaper",
    new String[]{
    "Turn off all lights",
    "Avoid touching them",
    "Finish before time runs out"
    }
    );
  //instruction level3
  instruction3 = new InstructionScreen(
    "Level 3: The Jumping Ball",
    new String[]{
    "Click to jump",
    "Avoid obstacles",
    "Reach the end"
    }
    );
}
void draw() {
  //==================================PAGE ACCUEIL==============================================
  if (etat == 0) {
    pageAcceuil.draw();
  }//========================================instruction nv 1=========================================
  else if (etat == 1) {
    instruction1.draw();
  }
  //=============================================jeu1======================================
  else if (etat == 2) {
    gameLevel1.draw();
    //si perdu bouton restart
    if (gameLevel1.gameOver) {
      drawRestartButton("GAME OVER");
    }
    //si gagné page suivante
    if (gameLevel1.isFinished()) {
      etat = 3;
      tempsVictoire = millis();
    }
  }
  //================================won apres le jeu 1=================================
  else if (etat == 3) {
    background(144, 238, 144);
    textSize(54);
    text("good job, you won", width/2, height/2);
    text("let's go to the next level", width/2, height/2+60);
    //transition automatoque
    if (millis() - tempsVictoire > dureeAffichage ) {
      etat = 4;
    }
  }//============================page d'instruction nv 2====================================

  else if (etat == 4) {
    instruction2.draw();
  }//====================================jeu2======================================================
  else if (etat == 5 ) {
    gameLevel2.draw();
    if (gameLevel2.gameOver) {
      drawRestartButton("GAME OVER");
    }
    if (gameLevel2.isFinished()) {
      etat = 6;
    }
  }//===========================================instruction nv3=============================
  else if (etat == 6) {
    instruction3.draw();
  }
  //==========================================jeu 3==========================================
  else if (etat == 7) {
    gameLevel3.draw();
    if (gameLevel3.gameOver) {
      drawRestartButton("GAME OVER");
    }

    if (gameLevel3.isFinished()) {
      drawRestartButton("YOU WIN");
    }
  }


  //================================page final=============================================
  else if (etat == 8) {
    background(144, 238, 144);
    textAlign(CENTER);
    textSize(50);
    fill(255);
    text("CONGRATULATIONS!", width/2, height/2 - 50);
    textSize(30);
    text("You won all the levels!", width/2, height/2 + 20);
    text("Thanks for playing!", width/2, height/2 + 60);
  }
}
void mousePressed() {
  //acceuil vers instruction 1
  if (etat == 0) {
    if (pageAcceuil.isClicked()) {
      etat =1;
    }
  } //instruction1 vers jeu1
  else if (etat == 1 && instruction1.isClicked()) {
    etat = 2;
  } //instruction2 vers jeu 2
  else if (etat == 4 && instruction2.isClicked()) {
    etat = 5;
    gameLevel2.start();
  }//instruction3 vers jeu 3
  else if (etat == 6 && instruction3.isClicked()) {
    etat = 7;
    gameLevel3.reset();
  } else if (etat == 7) {

    gameLevel3.jump();
  }
  //===========bouton restart global================
  if (
    (
    (etat == 2 && gameLevel1.gameOver) ||
    (etat == 5 && gameLevel2.gameOver) ||
    (etat == 7 && (gameLevel3.gameOver || gameLevel3.isFinished()))
    )
    &&
    mouseX > width/2 - 100 && mouseX < width/2 + 100 &&
    mouseY > height/2 + 50 && mouseY < height/2 + 110
    ) {
    //reset les jeux
    gameLevel1.reset();
    gameLevel2.start();
    gameLevel3.reset();
    //retour au menu
    etat = 0;
  }
}

void keyPressed() {
  if (etat == 2) {
    gameLevel1.changeDirection(keyCode);
  }
}
void drawRestartButton(String message) {

  fill(0, 0, 0, 150);
  rect(0, 0, width, height);

  fill(255);
  textAlign(CENTER);
  textSize(50);
  text(message, width/2, height/2);
  //bouton
  fill(0, 150, 255);
  rect(width/2 - 100, height/2 + 50, 200, 60);

  fill(255);
  textSize(25);
  text("RESTART", width/2, height/2 + 90);
}
