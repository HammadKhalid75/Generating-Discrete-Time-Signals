# Discrete-Time Signals MATLAB Generator

This MATLAB script generates and plots common discrete-time signals using the `stem()` function for discrete visualization. Each signal is plotted in a separate figure window, with appropriate labels and titles. The plots are saved as PNG images for easy inclusion in documentation.

## Signal Descriptions

### Unit Impulse
The unit impulse (or Dirac delta in discrete time) is defined as δ[n] = 1 when n = 0, and 0 otherwise. It is the basic building block for discrete signals.

![Unit Impulse](Screenshot_1.png)

### Unit Step
The unit step sequence u[n] = 1 for n ≥ 0, and 0 for n < 0. It represents a sudden switch-on at n = 0.

![Unit Step](Screenshot_2.png)

### Unit Ramp
The unit ramp sequence r[n] = n for n ≥ 0, and 0 for n < 0. It increases linearly starting from n = 0.

![Unit Ramp](Screenshot_3.png)

### Exponential Signal
The exponential signal x[n] = a^n for n ≥ 0 (where |a| < 1 for decay), and 0 for n < 0. This example uses a = 0.8, showing exponential decay.

![Exponential Signal](Screenshot_4.png)

### Signum Function
The signum function sgn[n] = 1 for n > 0, -1 for n < 0, and 0 for n = 0. It indicates the sign of the index n.

![Signum Function](Screenshot_5.png)

### Sinc Function
The sinc function (unnormalized) is defined as sinc[n] = sin(n)/n for n ≠ 0, and 1 for n = 0. It is commonly used in signal processing for interpolation and filtering, showing oscillatory side lobes.

![Sinc Function](Screenshot_6.png)

## Instructions for Running the Code

1. Open MATLAB.
2. Copy the provided MATLAB code into a new script file (e.g., `discrete_signals.m`).
3. Run the script by pressing F5 or typing `discrete_signals` in the command window.
4. The script will generate plots in separate figure windows and save them as PNG files in the current working directory.
5. To view the plots in the README, ensure the PNG files are in the same directory as this `README.md` file.

Note: The range for n is -10 to 10 for most signals, but -30 to 30 for the sinc function to better illustrate its side lobes. Adjust ranges or parameters (e.g., 'a' for exponential) as needed.
