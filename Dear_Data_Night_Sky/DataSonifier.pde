
import processing.sound.*;

class DataSonifier {

  SinOsc sine;
  TriOsc triangle;

  float sketchHeight;

  // Pitch range
  float minPitch = 400;
  float maxPitch = 1000;

  float currentFreq = 500;
  float targetFreq = 500;

  // Oscillator settings
  float sineLevel = 0.70;
  float triangleLevel = 0.03;
  float masterVolume = 0.20;

  // ADSR envelope
  float attack = 0.05;
  float decay = 0.30;
  float sustain = 0.40;
  float release = 0.55;

  // Automatic note duration
  float noteDuration = 0.8;

  float noteStart = 0;
  float releaseStart = 0;
  float releaseLevel = 0;

  float envelope = 0;

  boolean playing = false;
  boolean releasing = false;

  DataSonifier(PApplet p) {

    sketchHeight = p.height;

    sine = new SinOsc(p);
    triangle = new TriOsc(p);

    sine.amp(0);
    triangle.amp(0);
  }

  // =================================
  // INPUT
  // =================================

  void input(float data) {

    data = constrain(data, 0, sketchHeight);

    targetFreq = map(
      data,
      0,
      sketchHeight,
      maxPitch,
      minPitch
    );

    currentFreq = targetFreq;

    noteStart = millis() / 1000.0;

    envelope = 0;

    playing = true;
    releasing = false;

    sine.amp(0);
    triangle.amp(0);

    sine.play();
    triangle.play();
  }

  // =================================
  // UPDATE
  // =================================

  void update() {

    if (!playing) return;

    float now = millis() / 1000.0;

    currentFreq = lerp(
      currentFreq,
      targetFreq,
      0.1
    );

    float elapsed = now - noteStart;

    // AUTOMATIC RELEASE
    if (!releasing && elapsed >= noteDuration) {

      releaseLevel = envelope;
      releaseStart = now;

      releasing = true;
    }

    // ATTACK AND DECAY
    if (!releasing) {

      if (elapsed < attack) {

        envelope = elapsed / attack;

      } else if (elapsed < attack + decay) {

        envelope = lerp(
          1,
          sustain,
          (elapsed - attack) / decay
        );

      } else {

        envelope = sustain;
      }

    }

    // RELEASE
    else {

      float releaseElapsed = now - releaseStart;

      envelope = releaseLevel *
        (1 - releaseElapsed / release);

      if (releaseElapsed >= release) {

        envelope = 0;

        sine.amp(0);
        triangle.amp(0);

        sine.stop();
        triangle.stop();

        playing = false;
        releasing = false;

        return;
      }
    }

    // OSCILLATORS
    sine.freq(currentFreq);
    triangle.freq(currentFreq);

    sine.amp(
      envelope * sineLevel * masterVolume
    );

    triangle.amp(
      envelope * triangleLevel * masterVolume
    );
  }
}
