// FM synth controlled by Arduino
// Arduino sends text lines at 57600 baud:
//   "Analog_values 512 300 20 800"   (pots A0..A3)
//   "Digital_values 1 0"             (buttons D2, D3)
// LED on D4 is set by the byte SC sends back.
// Close the Arduino Serial Monitor first

SerialPort.listDevices;
s.boot;

FreqScope.new

// ===== SYNTH (DSP part) =====
(
SynthDef(\fm, { |out = 0, carrierFreq = 200, modFreq = 100, index = 0, amp = 0, wave = 0|
    var p, sine, tri, mod, freq, sig;

    // one phasor drives both shapes
    p = Phasor.ar(0, modFreq * SampleDur.ir, 0, 1);
    sine = cos(p * 2pi);
    tri = (min(p, 1 - p) * 4) - 1;
    mod = Select.ar(wave.clip(0, 1), [sine, tri]);

	//index controls brightness
	//mod goes -1 to +1 * index (deviation)
	//Ramp.kr smooths pot movements over 20 ms
    mod  = mod * Ramp.kr(index, 0.02) * modFreq;

    freq = carrierFreq + mod;
    sig  = SinOsc.ar(freq);

    amp  = Ramp.kr((amp / 1023).squared, 0.02);

    Out.ar(out, sig * amp * 0.5 ! 2);
}).add;
)


// ===== SERIAL READER =====
(
SerialPort.closeAll;
~port  = SerialPort("/dev/tty.usbserial-110", 57600, crtscts: false);
~synth = Synth(\fm);
~lastDig = [nil, nil];   // for [change]

// one line in → route by its first word
~parse = { |line|
    var items = line.split($ ).reject(_.isEmpty);
    var key   = items[0].asSymbol;
    var vals  = items[1..].collect(_.asInteger);

    switch(key,
        \Analog_values, {
            if(vals.size == 4) {
                ~synth.set(\carrierFreq, vals[0], \modFreq, vals[1],
                           \index, vals[2], \amp, vals[3]);
            };
        },
        \Digital_values, {
            if(vals.size == 2) {
                // button 1 → [dsp $1]  +  LED feedback
                if(vals[0] != ~lastDig[0]) {
                    ~synth.run(vals[0] == 1);   // DSP on/off
                    ~port.put(vals[0]);         // LED on pin 4
                };
                // button 2 → [change] → choose_waveform
                if(vals[1] != ~lastDig[1]) { ~synth.set(\wave, vals[1]) };
                ~lastDig = vals;
            };
        }
    );
};

~reader = Routine {
    var line = "";
    loop {
        var byte = ~port.read;
        case
        { byte == 10 } { ~parse.(line); line = "" }      // \n → line complete
        { byte != 13 } { line = line ++ byte.asAscii };  // ignore \r
    };
}.play;
)


// ===== STOP =====
~reader.stop; ~synth.free; SerialPort.closeAll;


s.makeGui