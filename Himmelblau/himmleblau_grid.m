% Define the Himmelblau function 
func = @(x, y) (x.^2 + y - 11).^2 + (x + y.^2 - 7).^2;

% Generate a grid of x and y values
x_grid = linspace(-6, 6, 400); 
y_grid = linspace(-6, 6, 400); 
[X, Y] = meshgrid(x_grid, y_grid); 

% Evaluate the Himmelblau function at every point in the grid
Z = func(X, Y);

figure;
surf(X, Y, Z, 'EdgeColor', 'none');
hold on;

% Add contour lines to the plot for better depth perception
contour3(X, Y, Z, 50, 'k');

filename = 'C:\\msys64\\home\\JuddhaRajJaishi\\Himmelblau\\iteration_data.csv'; 
data = readmatrix(filename, 'Delimiter', ';');

% Extract columns for x, y, and f(x, y)
x = data(:, 1);
y = data(:, 2);
f = data(:, 3);

% Create a 3D scatter plot of the iteration data using white color
scatter3(x, y, f, 36, [1 1 1], 'filled'); 

% Enhance the plot with labels and a title
xlabel('X');
ylabel('Y');
zlabel('F(X, Y)');
title('3D Surface and Scatter Plot of Himmelblau Function with White Iteration Points');
view(-45, 30);
colormap(jet);
colorbar;
shading interp;
camlight right;
lighting phong;
material shiny;
hold off;
