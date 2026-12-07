int Pin8 = 8;
int Xmeter = A0;
int Ymeter = A5;


void setup() {
  Serial.begin(9600);
  pinMode(Pin8, INPUT);
}

void loop() {
  // put your main code here, to run repeatedly:
  Serial.print(digitalRead(Pin8));
  Serial.print(" ");
  Serial.print(analogRead(Xmeter));
  Serial.print(" ");
  Serial.println(analogRead(Ymeter));
}
