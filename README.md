
# 🎸 LEGO EV3 Digital Electric Guitar

An interactive, stringless digital electric guitar developed using LEGO Mindstorms EV3 and MATLAB as part of an electrical engineering team project at RWTH Aachen University.

## 📌 Project Overview

This project combines hardware, software, mathematics and digital signal processing to create a playable digital musical instrument.

Physical movements are captured by LEGO EV3 sensors, processed in MATLAB and converted into digitally synthesized guitar sounds.

## ✨ Features

- Eight musical notes based on the A minor pentatonic scale
- Ultrasonic distance-based note selection
- Touch-based strumming detection
- Motor encoder-based pitch bend (±4 semitones)
- Automatic sensor calibration
- Median-based sensor data filtering
- Invalid sensor reading detection
- Harmonic sound synthesis
- Distortion, delay and FFT-based reverb
- Audio output at 44.1 kHz

## 🛠️ Technologies

- MATLAB
- LEGO Mindstorms EV3
- LEGO Technic
- Digital Signal Processing (DSP)
- Fast Fourier Transform (FFT)
- Sensor Integration
- Hardware-Software Integration

## ⚙️ System Architecture

```mermaid
flowchart TD
    A[Ultrasonic Sensor] --> D[LEGO EV3]
    B[Touch Sensor] --> D
    C[Motor Encoder] --> D
    D -->|USB| E[MATLAB]
    E --> F[Note Selection and Pitch Bend]
    F --> G[Harmonic Sound Synthesis]
    G --> H[Distortion, Delay and Reverb]
    H --> I[Audio Output]
```

## 📂 Project Structure

| File | Description |
|---|---|
| `guitar.m` | Main control loop and hardware interaction |
| `calibrateGuitar.m` | Sensor calibration and measurement filtering |
| `getNote.m` | Distance-based musical note selection |
| `playNote.m` | Digital sound synthesis and audio effects |

## 🎵 Musical Notes

| Note | Frequency |
|---|---:|
| A3 | 220.00 Hz |
| C4 | 261.63 Hz |
| D4 | 293.66 Hz |
| E4 | 329.63 Hz |
| G4 | 392.00 Hz |
| A4 | 440.00 Hz |
| C5 | 523.25 Hz |
| D5 | 587.33 Hz |

## 🔊 Digital Signal Processing

The sound synthesis pipeline includes:

- Fundamental frequency and higher harmonics
- Exponential amplitude decay
- Attack and release envelopes
- Nonlinear distortion using the hyperbolic tangent function
- Echo effect with a 450 ms delay
- FFT-based convolution reverb
- Peak amplitude normalization

## 🚀 Getting Started

### Requirements

- MATLAB
- Compatible MATLAB EV3 communication library
- LEGO Mindstorms EV3 brick
- Ultrasonic sensor connected to Port 4
- Touch sensor connected to Port 1
- Motor connected to Port A
- USB connection to a computer

### Running the Project

After establishing the EV3 connection and initializing the compatible `brickObj` object, run:

```matlab
guitar(brickObj);
```

Follow the calibration instructions in the MATLAB Command Window.

Move the slider to select a note, press the touch sensor to play it and move the motor lever to adjust the pitch of the next triggered note.

Press `Ctrl+C` to stop the program.

## 🧩 Engineering Challenges

During development, the team worked on several technical challenges:

- Reliable ultrasonic sensor measurements
- Accurate calibration and note separation
- Synchronization of note indices and frequency values
- Pitch-bend calibration and frequency calculations
- Hardware and software debugging

## 👩‍💻 My Contributions

As an active member of the development team, I contributed throughout the entire project lifecycle, including:

- Mechanical assembly of the LEGO guitar
- MATLAB software development
- Sensor integration and calibration
- Hardware-software integration
- Testing and debugging
- Collaborative problem-solving

All development stages were carried out collaboratively.

## 👥 Project Team

- Marjan Dorri
- Youssef Khelifa
- Zhekai Luo
- Emil Osmanov

## 🎓 Academic Context

Developed as part of an electrical engineering project at RWTH Aachen University, Germany.

The mechanical construction was based on the existing EL3CTRIC GUITAR LEGO building instructions by Daniele Benedettelli.

## 🔮 Future Improvements

- Continuous pitch bend during note playback
- Improved responsiveness during fast playing


<p align="center">
  <img src="guitar.jpeg" width="350" alt="LEGO EV3 Digital Electric Guitar">
</p>
<p align="center">
  <em>Our LEGO EV3 digital guitar prototype at RWTH Aachen University.</em>
</p>

- More realistic guitar sound synthesis
- Additional selectable audio effects

---

Developed with MATLAB, LEGO Mindstorms EV3 and teamwork.
