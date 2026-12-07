class Message{
    boolean button;
    float x;
    float y;
    //Serial processing Comes in with the following format;
    // button(0/1) x(0-1023) y(0-1023)
    //read until the last line, and split that message on a space 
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
                    //print for debugging 
                    print(button);
                    print(x);
                    println(x);

                }
            }
        }
    }


}