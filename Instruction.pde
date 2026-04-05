class InstructionScreen {
  // DONNÉES
  String titre;
  String[] lignes;

  InstructionScreen(String t, String[] l) {
    titre = t;
    lignes = l;
  }

  void draw() {
    background(255, 182, 193);

    textAlign(CENTER);
    fill(0);

    textSize(40);
    text(titre, width/2, height/3);

    textSize(20);
    for (int i = 0; i < lignes.length; i++) {
      text(lignes[i], width/2, height/2 + i * 30);
    }

    // bouton START
    fill(255);
    rect(width/2 - width/8, height/1.2, width/4, width/8);

    fill(0);
    textSize(25);
    text("START", width/2, height/1.1);
  }

  boolean isClicked() {
    return mouseX > width/2 - width/8 &&
      mouseX < width/2 + width/8 &&
      mouseY > height/1.2 &&
      mouseY < height/1.2 + width/8;
  }
}
