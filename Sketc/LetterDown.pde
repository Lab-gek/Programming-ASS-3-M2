class LetterDown extends Message{
    float x;
    float y;
    String letter;
    int index;
    void letter(String message, int index){
        x = index * 50;
        y = 0;
        letter = message;
        this.index = index;

    }


    void updatePosition(){
        float noisescale = 0.1;
        float xline = cardMessage.length * fontSize/ cardMessage.length;
        float xlineOffset = 10;
        if (falling) {
        
            float change = (noise(y * 0.2, frameCount * 5.01) - 0.5) * 9;
            x = constrain(x + change, index*xline - xlineOffset, index*xline + xlineOffset);
            if (y < height+fontSize) {
            y = y + noise(x * noisescale, y * noisescale) *5;
            }
            else{
            y = -fontSize;
            }        
        
        }
    }
}