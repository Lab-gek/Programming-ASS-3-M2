/**
 * Follow 3. 
 * Based on code from Keith Peters (www.bit-101.com). 
 * 
 * A segmented line follows the mouse. The relative angle from
 * each segment to the next is calculated with atan2() and the
 * position of the next is calculated with sin() and cos().
 */
 //Serial
 import processing.serial.*;
 Serial myPort;

 //snake
float[] x = new float[20];
float[] y = new float[20];
float segLength = 9;
float startX, startY; 

 
void setup() {
  size(200, 200);
  smooth(); 
  strokeWeight(5);
  stroke(0, 100);
  x[0] = width/2;
  y[0] = height/2;
  myPort = new Serial(this, Serial.list()[0], 9600);
}

 
void draw() {
  background(226);
  dragSegment(0, xPos(), yPos());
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
  rotate(a);
  line(0, 0, segLength, 0);
  popMatrix();
}
//location to move to
float xPos() {
  float mod = 0.1; // potentiometer 0.1-1
  return map(constrain(mod, 0.1, 1), 0.1, 1, 0, width);
}
float yPos() {
  float mod = 0.5; // potentiometer 0.1-1
  return map(constrain(mod, 0.1, 1), 0.1, 1, 0, height);
}