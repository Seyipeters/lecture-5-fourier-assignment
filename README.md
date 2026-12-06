# Lecture 5 – Fourier Series, DTFT and DFT

## Exercise 1: Square Wave from Harmonics

### Prediction

As odd harmonics are added, the approximation should begin to resemble a periodic square wave. The main transition from negative to positive amplitude should become sharper, and the waveform should approach the constant levels of approximately −1 and 1. Adding harmonics also introduces small oscillations near the transitions.

### Results

The four plots use the highest odd harmonics H = 1, 3, 9, and 25. With H = 1, the result is only a sinusoid. H = 3 gives a rough stepped shape, H = 9 gives flatter levels and sharper edges, and H = 25 gives the closest approximation. Increases in H improve the approximation between transitions but do not remove all edge oscillation.

Near each sharp transition, small overshoots and ringing are visible. This is the Gibbs phenomenon. The overshoot does not disappear as more harmonics are added; it becomes narrower and moves closer to the discontinuity.

## Exercise 2: Two Frequencies with the FFT

### Prediction

The signal

```text
x = 0.8*sin(2π15t) + 0.4*sin(2π40t)
```

contains a 15 Hz component with amplitude 0.8 and a 40 Hz component with amplitude 0.4.

### Bin Spacing

The recording has:

```text
N = fs × T = 200 × 1 = 200 samples
Δf = fs/N = 200/200 = 1 Hz
```

### Spectrum Result

The single-sided spectrum has peaks at 15 Hz and 40 Hz. After converting the two-sided FFT to single-sided amplitude, the measured amplitudes are approximately 0.8 and 0.4. These match the original sine-wave amplitudes because both frequencies lie exactly on the DFT frequency grid.

The time-domain plot shows the combined oscillation, and the `two-frequency-spectrum.png` figure clearly separates the two frequency components.

## Exercise 3: Spectral Leakage

### Selected Student Digit and Frequency

- **d = 4**
- **f2 = 13.2 + 0.17 × 4 = 13.88 Hz**

### Prediction

The 15 Hz component should remain a sharp peak because it completes an integer number of cycles in one second. The 13.88 Hz component should produce spectral leakage in a one-second recording because 13.88 is not an integer frequency under a 1 Hz bin grid.

### One-Second Recording

For N = 200 samples,

```text
Δf = fs/N = 200/200 = 1 Hz
```

The 13.88 Hz component can only be represented by nearby bins, so its energy spreads into neighboring frequencies rather than appearing as one perfect narrow peak.

### Four-Second Recording

For N = 800 samples,

```text
Δf = fs/N = 200/800 = 0.25 Hz
```

The same frequencies are sampled over four seconds, giving a finer frequency grid and longer observation time. The 13.88 Hz component is closer to a bin and appears narrower and more concentrated than in the one-second spectrum. The 15 Hz component remains at 15 Hz.

### Zero-Padding

An FFT of length `4 × length(x)` uses 800 output points for the one-second data. This makes the plotted spectrum look smoother and gives an output-bin spacing of 0.25 Hz, but it does not add four seconds of recording or any new measured signal information. Zero-padding interpolates the spectrum estimate; it does not reduce the uncertainty or improve frequency resolution by itself.

The three plots are combined in `leakage-comparison.png`.

## Exercise 4: DTFT and DFT

### DTFT and DFT

The 1000-point DTFT uses a dense frequency grid from −π to π and gives a continuous-looking magnitude curve for the finite four-sample sequence.

`fft(x,4)` samples the DTFT at four normalized frequencies. It therefore shows the four-point DFT values. `fft(x,64)` also computes the DFT of the same sequence by interpreting the FFT length as 64; the extra FFT points correspond to interpolation of the DTFT through zero-padding.

Zero-padding does **not** add new samples to the original sequence. MATLAB adds zeros after `x` before it computes the 64-point FFT, so the sequence is longer for computation. It does not add new time-domain measurements or improve the fundamental resolution of the original four samples.

The DTFT magnitude becomes zero at approximately `-π/2`, `π/2`, `-π`, and `π` in the plotted range.

## AI Usage

AI tools were used only for MATLAB syntax and code-structure guidance. The predictions, bin calculations, plots, and explanations were checked by running the code and inspecting the generated figures.
