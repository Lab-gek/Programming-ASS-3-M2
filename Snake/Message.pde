class Message{
    boolean button;
    float x;
    float y;
    void serialMessage(){
        print("Serial message: ");
        while (myPort.available() > 0) {
            String line = myPort.readStringUntil('\n');
            if (line != null) {
                String[] list = split(line, ' ');
                if (list.length == 3) {
                    button = list[0].equals("1");
                    x = float(list[1]);
                    y = float(list[2]);
                    println(x," ", y);
                    //convert the number to an position
                    x= map(x, 0, 1023, 0, width);
                    y= map(y, 0, 1023, 0, height);
                    print(button);
                    print(x);
                    println(x);

                }
            }
        }
    }


}