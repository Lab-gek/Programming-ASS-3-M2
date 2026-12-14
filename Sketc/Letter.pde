class LetterUp{
    float x;
    float y;
    String letter;
    void letter(String message, int Index){
        x = Index * 50;
        y = 0;
        letter = message;
    }

    void drawLetter(){
        text(letter, x, y);
    }
}