% Define grid for surface
[X, Y] = meshgrid(-2:0.1:2, -1:0.1:3);
Z = (1 - X).^2 + 100 * (Y - X.^2).^2;  % Rosenbrock function

% Load the iteration data from a CSV file
data = csvread("C:\msys64\home\JuddhaRajJaishi\Rosenbrock\iteration_data.csv");
x = data(:, 1);
y = data(:, 2);
f = data(:, 3);  % Assuming f is the function value at (x, y)

% Total number of iterations
num_iterations = length(x);
colors = jet(num_iterations);  % Color map for iterations

% Plot the Rosenbrock function as a surface
figure;
surf(X, Y, Z, 'EdgeColor', 'none', 'FaceColor', 'interp');
hold on;

% Use the function values 'f' or interpolate Z values if 'f' is not exactly Z(x, y)
z_scatter = interp2(X, Y, Z, x, y, 'linear');
scatter3(x, y, z_scatter + 1, 50, colors, 'filled'); 

% Highlight the final iteration point with pitch black
scatter3(x(end), y(end), f(end) + 1, 100, 'k', 'filled'); 

% Enhancing the plot
colorbar; % Adds a color bar to indicate the height (z-value)
title('Combined 3D Surface and Iteration Scatter Plot');
xlabel('x');
ylabel('y');
zlabel('f(x, y)');
grid on;
view(-30, 10);  % Adjust the viewing angle for optimal visibility
hold off;
