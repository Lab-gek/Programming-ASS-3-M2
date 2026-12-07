/**
 * Follow 3. 
 * Based on code from Keith Peters (www.bit-101.com). 
 * 
 * A segmented line follows the mouse. The relative angle from
 * each segment to the next is calculated with atan2() and the
 * position of the next is calculated with sin() and cos().

 And Modified to follow the position of a potentiometer and a button By
 Thijmen en Xueting 
 */
 //Serial
 import processing.serial.*;
 Serial myPort;
 Message message;
 //snake
float[] x = new float[20];
float[] y = new float[20];
float segLength = 9;
float startX, startY; 

 
void setup() {
  size(600, 600);
  smooth(); 
  strokeWeight(5);
  stroke(0, 100);
  x[0] = width/2;
  y[0] = height/2;
  myPort = new Serial(this, Serial.list()[0], 9600);
  String[] ports = Serial.list();
  printArray(ports);
  message = new Message();
  message.serialMessage();
  println("Done setup");
}

 
void draw() {

  message.serialMessage();
  background(226);
//Takes the currenct X and Y from the potentiometer  
  dragSegment(0, message.x, message.y);
  
  println("drawing position: " + message.x + ", " + message.y);
  for(int i=0; i<x.length-1; i++) {
    dragSegment(i+1, x[i], y[i]);
  }
}
 
void dragSegment(int i, float xin, float yin) {

  float dx = xin - x[i];
  float dy = yin - y[i];
  float angle = atan2(dy, dx);  
  x[i] = xin - cos(angle) * segLength;
  y[i] = yin - sin(angle) * segLength;

  segment(x[i], y[i], angle);
}
 
void segment(float x, float y, float a) {
  pushMatrix();
  translate(x, y);
  stroke(fillColor(message.button));
  rotate(a);
  line(0, 0, segLength, 0);
  popMatrix();
}

color fillColor(boolean isFilled) {
  if (isFilled == true) {
    return color(100,185, 104);
  } else {
    return color(234, 180, 180);
  }
}