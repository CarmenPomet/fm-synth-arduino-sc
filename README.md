# FM SYNTH PROJECT

 #### *Status : Version 1.0* / *Date : 11.12.2026*

## Project Description
This project is inspired by Alexandros Drymonitis' *Digital Electronics for Musicians Book* (2nd ed.).
I't is a DIY FM digital synthesizer that runs via a microcontroller (I use AZ Delivery UNO) connected via USB to my personal computer.
It runs in paralell with Arduino IDE and SuperCollider (SC). 

## Hardware 
 - 4 pots (I have used 10kΩ): for controlling the carrier frequency, the modulator frequency, the modulation index and the amplitude.
 - 2 switches: one for turning on/off the synth and the second one for changing the waveform.

 ![FM synth](https://github.com/CarmenPomet/Repo-Arduino-Projects/blob/master/media/analog-digital-inputs.jpeg)
> [*see photos at media folder for patching*](https://github.com/CarmenPomet/Repo-Arduino-Projects/tree/master/media)

## Communication 
Arduino IDE communicates with SC, translating the analog interaction to musical parameters of the synth.
The communication between IDE and SC is via the serial port. Baud speed is 57600. >**Note**: IDE's Serial Monitor must be closed when running SC (only one program can use the serial port at a time). 

## Demos
[Watch the FM synth demo](https://youtu.be/QMFmhRT0AuM)

## Files section
[Arduino IDE patch](https://github.com/CarmenPomet/Repo-Arduino-Projects/blob/master/arduino/IDE-serial/IDE-serial.ino) 
|
[SuperCollider patch](https://github.com/CarmenPomet/Repo-Arduino-Projects/blob/master/supercollider/fm_serial.scd)
