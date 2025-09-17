%% Part 1
n = -5:1: 10;
%Discrete unit step functions
h1n = 0.6 * my_unit_step(n,1) - 0.6 * my_unit_step(n,6);
h2n = 0.6 * my_unit_step(n,-2) - 0.6 * my_unit_step(n,3);
x1n = 1.5 * my_unit_step(n,0) - my_unit_step(n,3) - 0.5 * my_unit_step(n,9);
x2n = (0.4 * my_unit_step(n,0) + 0.3 * n .* my_unit_step(n,0))...
    - (0.4 * my_unit_step(n,6) + 0.3 * n .* my_unit_step(n,6));

% Plotting
figure;

% Subplot h1[n]
subplot(2,2,1);
stem(n, h1n, 'filled');
title('SS h1[n]');
xlabel('n'); ylabel('Amplitude');
grid on;

% Subplot h2[n]
subplot(2,2,2);
stem(n, h2n, 'filled');
title('SS h2[n]');
xlabel('n'); ylabel('Amplitude');
grid on;

% Subplot x1[n]
subplot(2,2,3);
stem(n, x1n, 'filled');
title('SS x1[n]');
xlabel('n'); ylabel('Amplitude');
grid on;

% Subplot x2[n]
subplot(2,2,4);
stem(n, x2n, 'filled');
title('SS x2[n]');
xlabel('n'); ylabel('Amplitude');
grid on;

%% Part 2 
% Discrete convolution of x1n and h1n
[y1,ny1] = my_discr_conv(x1n,n,h1n,n);
figure;
stem(ny1, y1, 'filled');
title('SS Output y1[n] = x1[n] * h1[n]');
xlabel('n'); ylabel('Amplitude');
grid on;

%Discrete convolution of h1n and x1n
[y1_alt,ny1_alt] = my_discr_conv(h1n,n,x1n,n);
figure;
stem(ny1_alt, y1_alt, 'filled');
title('SS Output y1 alt[n] = h1[n] * x1[n]');
xlabel('n'); ylabel('Amplitude');
grid on;

figure;

% Subplot 1: x1[n]
subplot(2,2,1);
stem(n, x1n, 'filled');
title('SS x1[n]');
xlabel('n'); ylabel('Amplitude');
grid on;

% Subplot 2: h1[n]
subplot(2,2,2);
stem(n, h1n, 'filled');
title('SS h1[n]');
xlabel('n'); ylabel('Amplitude');
grid on;

% Subplot 3: y1[n] = x1[n] * h1[n]
subplot(2,2,3);
stem(ny1, y1, 'filled');
title('SS y1[n] = x1[n] * h1[n]');
xlabel('n'); ylabel('Amplitude');
grid on;

% Subplot 4: y1_alt[n] = h1[n] * x1[n]
subplot(2,2,4);
stem(ny1_alt, y1_alt, 'filled');
title('SS y1\_alt[n] = h1[n] * x1[n]');
xlabel('n'); ylabel('Amplitude');
grid on;

%% Part 3
% ADDITIVIY
% Output y1[n] = x1[n] * h1[n]
[y1n, ny1] = my_discr_conv(x1n,n,h1n,n);
% Output y2[n] = x2[n] * h1[n]
[y2n, ny2] = my_discr_conv(x2n,n,h1n,n);
figure;
stem(ny2, y2n, 'filled');
title('SS Output y2[n] = x2[n] * h1[n]');
xlabel('n'); ylabel('Amplitude');
grid on;

% Output y3[n] = x3[n] * h1[n]
x3n = x1n + x2n;
[y3n, ny3] = my_discr_conv(x3n,n,h1n,n);

% Output y3b[n] = y1[n] + y2[n]
% Create common time axis
ny3b = min(min(ny1), min(ny2)) : max(max(ny1), max(ny2));

% Zero-pad y1n and y2n to match ny3b
y1_padded = zeros(size(ny3b));
y2_padded = zeros(size(ny3b));

y1_start = find(ny3b == ny1(1));
y1_padded(y1_start : y1_start + length(y1n) - 1) = y1n;

y2_start = find(ny3b == ny2(1));
y2_padded(y2_start : y2_start + length(y2n) - 1) = y2n;

y3bn = y1_padded + y2_padded;

% Plots y3[n] and y3b[n]
figure;
subplot(2,1,1);
stem(ny3, y3n, 'filled');
title('SS Output y3[n] = x3[n] * h1[n]');
xlabel('n'); ylabel('Amplitude');
grid on;

subplot(2,1,2);
stem(ny3b, y3bn, 'filled');
title('SS Output y3b[n] = y1[n] + y2[n]');
xlabel('n'); ylabel('Amplitude');
grid on;

% SCALABILITY
% Output y4[n]
x4n = x1n * 5;
[y4n, ny4] = my_discr_conv(x4n, n, h1n, n);

% Output y4b[n]
y4bn = y1n * 5;

%Plots y4n and y4b[n]
figure;

subplot(2,1,1);
stem(ny4, y4n, 'filled');
title('SS Output y4[n] = x4[n] * h1[n]');
xlabel('n'); ylabel('Amplitude');
grid on;

subplot(2,1,2);
stem(ny4, y4bn, 'filled');
title('SS Output y4b[n] = x4[n] * h1[n]');
xlabel('n'); ylabel('Amplitude');
grid on;

% ADDITIVITY AND SCALABILITY
% Output y5[n]
x5n = 4 * x2n - 2 * x1n;
[y5n, ny5] = my_discr_conv(x5n, n, h1n, n);

% Output y5b[n]
% Common time index for y1n and y2n
ny5b = min(min(ny1), min(ny2)) : max(max(ny1), max(ny2));

y1_padded = zeros(size(ny5b));
y2_padded = zeros(size(ny5b));

y1_start = find(ny5b == ny1(1));
y1_padded(y1_start : y1_start + length(y1n) - 1) = y1n;

y2_start = find(ny5b == ny2(1));
y2_padded(y2_start : y2_start + length(y2n) - 1) = y2n;

y5bn = 4 * y2_padded - 2 * y1_padded;

% Plots y5[n] and y5b[n]
figure;

subplot(2,1,1);
stem(ny5, y5n, 'filled');
title('SS Output y5[n] = x5[n] * h1[n]');
xlabel('n'); ylabel('Amplitude');
grid on;

subplot(2,1,2);
stem(ny5b, y5bn, 'filled');
title('SS Output y5b[n] = x5[n] * h1[n]');
xlabel('n'); ylabel('Amplitude');
grid on;

%% Part 4 
figure;
% Plot x1[n]
subplot(3,1,1);
stem(n, x1n, 'filled');
title('SS x1[n]');
xlabel('n'); ylabel('Amplitude');
grid on;

% Plot h1[n]
subplot(3,1,2);
stem(n, h1n, 'filled');
title('SS h1[n]');
xlabel('n'); ylabel('Amplitude');
grid on;

% Plot y1[n]
subplot(3,1,3);
stem(ny1, y1, 'filled');
title('SS y1[n] = x1[n] * h1[n]');
xlabel('n'); ylabel('Amplitude');
grid on;

% Plot h1[n] and h2[n]
figure;
subplot(3,1,1);
stem(n, h1n, 'filled');
title('SS h1[n]');
xlabel('n'); ylabel('Amplitude');
grid on;

subplot(3,1,2);
stem(n, h2n, 'filled');
title('SS h2[n]');
xlabel('n'); ylabel('Amplitude');
grid on;

% Output y12[n]
[y12n,ny12] = my_discr_conv(x1n, n, h2n, n);

% Plots for y12[n], x1[n], and h2[n]

figure;
subplot(3,1,1);
stem(n, x1n, 'filled');
title('SS x1[n]');
xlabel('n'); ylabel('Amplitude');
grid on;

subplot(3,1,2);
stem(n, h2n, 'filled');
title('SS h2[n]');
xlabel('n'); ylabel('Amplitude');
grid on;

subplot(3,1,3);
stem(ny12, y12n, 'filled');
title('SS y12[n] = x1[n] * h2[n]');
xlabel('n'); ylabel('Amplitude');
grid on;

