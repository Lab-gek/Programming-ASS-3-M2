class Message {
LetterUp letterUp;
LetterDown letterDown;
  String[] message = loadStrings("text.txt");
  String[] cardMessage = {};
  //Vars for position
  //current position
  float[] x = new float[cardMessage.length];
  float[] y = new float[cardMessage.length];
  //orginal position of the x and y
  float[] orgX = new float[cardMessage.length];
  float[] orgY = new float[cardMessage.length];

  //Vars for waterfall
  boolean falling = false;
  boolean orgPosition = true;
  float fontSize = 48;
  
  void createMessage() {
    String content = join(message, " ");
    for (int i = 0; i < content.length(); i++) {
      cardMessage = append(cardMessage, str(content.charAt(i)));
      x = append(x, i * 50);
      y= append(y, 0);
      if(int(random(1)) == 0){
        letterUp = new LetterUp();
        letterUp.letter(str(content.charAt(i)), i);
      }
      else{
        letterDown = new LetterDown();
        letterDown.letter(str(content.charAt(i)), i);
      }
    }
    orgX = x.clone();
    orgY = y.clone();
  }



  void update() {
    float rotation = 0;
    
    for (int i = 0; i < cardMessage.length; i++) {
      pushMatrix();
      rotation = noise(i * 0.1, frameCount * 0.01) * PI/4;
      rotate(-rotation);
      text(cardMessage[i], 10 + x[i], 50 + y[i] );
      popMatrix();
    }
    
    updatePosition();
  }
  void clicked() {

    if (falling) {
      falling = false;
      println("Animation stopped");
    } else {
      falling = true;
      println("Animation started");
    }
  }



  //Check if the letters are in their original position
  boolean originalPosition() {
    for (int i = 0; i < cardMessage.length; i++) {
      if (x[i] != orgX[i] || y[i] != orgY[i]) {
        orgPosition = false;
      }
      else{
        orgPosition = true;
      }
    }
    return orgPosition;
  }
  


}