% Himmelblau's function parameters
T = 0.001; 
x1_min = -6;
x2_min = -6;
x1_max = 6;
x2_max = 6;
dx = 0.05;
kmax = 300; 
n = round((x1_max - x1_min) / dx) + 1; 

% Initialize grids
xk = linspace(x1_min, x1_max, n);
yk = linspace(x2_min, x2_max, n);
zk = zeros(n, n);
[X, Y] = meshgrid(xk, yk);

% Iterate over each point in the grid
for j = 1:n
    for i = 1:n
        x = X(i, j);
        y = Y(i, j);
        for k = 1:kmax
            df_dx = 2 * (2 * x * (x^2 + y - 11) + x + y^2 - 7);
            df_dy = 2 * (x^2 + y + 2 * y * (y^2 + x - 7) - 11);

            % Update positions using the gradients
            x = x - T * df_dx;
            y = y - T * df_dy;
            
            % Check for convergence to any of the four known minima
            if sqrt((x-3)^2 + (y-2)^2) < 0.1 || sqrt((x+2.805118)^2 + (y-3.283186)^2) < 0.15 || sqrt((x-3.584428)^2 + (y+1.848126)^2) < 0.1 || sqrt((x+3.779310)^2 + (y+3.283186)^2) < 0.1
                break;
            end
        end
        zk(i, j) = k; % Store the number of iterations it took
    end
end

% Visualization
figure;
surf(X, Y, zk, 'EdgeColor', 'none');
colorbar;
xlabel('x');
ylabel('y');
zlabel('Number of Iterations');
title('Convergence Plot');
view(3); % Top-down view
shading interp; % Smooth shading
hold on;

% Add markers for each minimum
plot3(3, 2, 0, 'ro');
plot3(-2.805118, 3.131312, 0, 'ro');
plot3(-3.779310, -3.283186, 0, 'ro');
plot3(3.584428, -1.848126, 0, 'ro');
plot3(-0.270845, -0.923039, kmax, 'rx')
hold off;
axis tight; 
