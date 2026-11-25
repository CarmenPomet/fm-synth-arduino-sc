const int numAnalogPins = 4;
const int numDigitalInputs = 2;

int ledPin = numDigitalInputs + 2;

int analogValues[numAnalogPins];
int digitalValues[numDigitalInputs];

void setup(){
  for (int i = 0; i < numDigitalInputs+2; i++)
    pinMode(i, INPUT_PULLUP);
  pinMode(ledPin, OUTPUT);
  Serial.begin(57600);
}

void loop(){
  if (Serial.available()){
    byte inByte = Serial.read();
    digitalWrite(ledPin, inByte);
  }

  for (int i = 0; i < numAnalogPins; i++)
    analogValues[i] = analogRead(i);

  for (int i = 0; i < numDigitalInputs; i++)
    digitalValues[i] = !digitalRead(i+2);

  Serial.print("Analog_values");
  for(int i = 0; i < numAnalogPins; i ++){
    Serial.print(" ");
    Serial.print(analogValues[i]);
  }
  Serial.println();
  
  Serial.print("Digital_values");
  for(int i = 0; i < numDigitalInputs; i ++){
    Serial.print(" ");
    Serial.print(digitalValues[i]);
  }

  Serial.println();
}
