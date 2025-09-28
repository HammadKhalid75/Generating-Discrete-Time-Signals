% Define the range for n (discrete time index) for most signals
n = -10:10;

% For sinc function, use a wider range to show side lobes properly
n_sinc = -30:30;

% Unit Impulse Signal: delta[n] = 1 for n=0, 0 otherwise
impulse = (n == 0);  % Logical array, 1 at n=0
figure(1);
stem(n, impulse);
title('Discrete time unit impulse signal');
xlabel('discrete time n --->');
ylabel('amplitude');
grid on;
saveas(gcf, 'unit_impulse.png');  % Save plot as image for README

% Unit Step Sequence: u[n] = 1 for n>=0, 0 otherwise
step = (n >= 0);  % Logical array, 1 for n>=0
figure(2);
stem(n, step);
title('Unit step sequence');
xlabel('discrete time n --->');
ylabel('amplitude');
grid on;
saveas(gcf, 'unit_step.png');  % Save plot as image for README

% Unit Ramp Sequence: r[n] = n for n>=0, 0 otherwise
ramp = n .* (n >= 0);  % Multiply n by step function
figure(3);
stem(n, ramp);
title('Unit ramp sequence');
xlabel('discrete time n --->');
ylabel('amplitude');
grid on;
saveas(gcf, 'unit_ramp.png');  % Save plot as image for README

% Exponential Signal: x[n] = a^n for n>=0, 0 otherwise (with |a| < 1 for decay)
a = 0.8;  % Decay factor, choose between 0 and 1
exponential = (a .^ n) .* (n >= 0);  % Element-wise power and multiplication
figure(4);
stem(n, exponential);
title('discrete time exponential signal');
xlabel('discrete time n --->');
ylabel('amplitude');
grid on;
saveas(gcf, 'exponential_signal.png');  % Save plot as image for README

% Signum Function: sgn[n] = 1 for n>0, -1 for n<0, 0 for n=0
signum = sign(n);  % Built-in sign function in MATLAB
figure(5);
stem(n, signum);
title('discrete time signum function');
xlabel('discrete time n --->');
ylabel('amplitude');
grid on;
saveas(gcf, 'signum_function.png');  % Save plot as image for README

% Sinc Function: sinc[n] = sin(n)/n for n≠0, 1 for n=0 (unnormalized)
sinc_func = zeros(size(n_sinc));  % Initialize array
nonzero_idx = n_sinc ~= 0;  % Indices where n ≠ 0
sinc_func(nonzero_idx) = sin(n_sinc(nonzero_idx)) ./ n_sinc(nonzero_idx);  % sin(n)/n
sinc_func(~nonzero_idx) = 1;  % Limit as n->0 is 1
figure(6);
stem(n_sinc, sinc_func);
title('discrete time sinc function');
xlabel('discrete time n --->');
ylabel('amplitude');
grid on;
saveas(gcf, 'sinc_function.png');  % Save plot as image for README