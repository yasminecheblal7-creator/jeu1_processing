class PageAcceuil {
  // BOUTON
  int boutonX, boutonY, boutonW, boutonH;
  // PARTICULES
  float[] px = new float[50];
  float[] py = new float[50];
  float[] pvx = new float[50];
  float[] pvy = new float[50];
  PageAcceuil() {
    // taille et position du bouton
    boutonW = width / 4;
    boutonH = height / 8;
    boutonX = width / 2 - boutonW / 2;
    boutonY = height / 2;
    // initialisation des particules
    for (int i = 0; i < px.length; i++) {
      px[i] = random(width);
      py[i] = random(height);
      pvx[i] = random(-1, 1);
      pvy[i] = random(-1, 1);
    }
  }

  void draw() {
    background(0, 255, 255);

    // texte
    textAlign(CENTER, TOP);
    textSize(34);
    fill(0);
    text("If you're ready to play click 'OPEN' and good luck", width/2, height/4);

    // bouton
    fill(0, 0, 105);
    rect(boutonX, boutonY, boutonW, boutonH);

    fill(255);
    text("OPEN", width/1.95, height/1.85);

    // déco
    fill(255, 255, 255, 120);

    for (int i = 0; i < px.length; i++) {

      ellipse(px[i], py[i], 20, 20);

      px[i] += pvx[i];
      py[i] += pvy[i];

      // rebond sur les bords
      if (px[i] < 0 || px[i] > width) pvx[i] *= -1;
      if (py[i] < 0 || py[i] > height) pvy[i] *= -1;
    }
  }

  boolean isClicked() {
    return mouseX > boutonX && mouseX < boutonX + boutonW &&
      mouseY > boutonY && mouseY < boutonY + boutonH;
  }
}
