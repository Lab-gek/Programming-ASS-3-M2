class LetterUp extends Message{
    float x;
    float y;
    String letter;
    void letter(String message, int Index){
        x = Index * 50;
        y = 0;
        letter = message;
    }
void updatePosition(){
  float noisescale = 0.1;
  float xline = cardMessage.length * fontSize/ cardMessage.length;
  float xlineOffset = 10;
    if (falling) {
      for (int i = 0; i < cardMessage.length; i++) {
        float change = -(noise(y * 0.2, frameCount * 5.01) - 0.5) * 9;
        x = constrain(x + change, i*xline - xlineOffset, i*xline + xlineOffset);
        if (y < height+fontSize) {
          y = y + noise(x * noisescale, y * noisescale) *5;
        }
        else{
          y = -fontSize;
        }        
      }
    }
}
}
