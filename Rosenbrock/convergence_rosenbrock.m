% Rosenbrock's function parameters
a = 1;
b = 100;
T = 0.001; 

% Grid settings for the initial points
x1_min = 0;
x2_min = 0;
x1_max = 2;
x2_max = 2;
dx = 0.5; % Step size in the grid

% Number of points in each dimension
n1 = round((x1_max - x1_min) / dx) + 1;
n2 = round((x2_max - x2_min) / dx) + 1;

% Iteration settings
max_iters = 200; % Max number of iterations to simulate

% Initialize matrices to hold the grid points and the iteration count
x1_grid = linspace(x1_min, x1_max, n1);
x2_grid = linspace(x2_min, x2_max, n2);
[X1, X2] = meshgrid(x1_grid, x2_grid);
K = zeros(size(X1)); % Matrix to store number of iterations taken

% Iterate over each point in the grid
for j = 1:n1
    for i = 1:n2
        x1 = X1(i, j);
        x2 = X2(i, j);
        iter_count = 0;
        
        while iter_count < max_iters
            % Update the point using the gradients of the Rosenbrock function
            grad_x1 = -2*(a - x1) - 4*b*x1*(x2 - x1^2);
            grad_x2 = 2*b*(x2 - x1^2);
            
            % Gradient step
            x1 = x1 - T * grad_x1;
            x2 = x2 - T * grad_x2;
            
            % Check for convergence within some tolerance to the minimum (1,1)
            if sqrt((x1-1)^2 + (x2-1)^2) < 0.0001
                break;
            end
            
            iter_count = iter_count + 1;
        end
        
        K(i, j) = iter_count;
    end
end

% Visualization
figure;
surf(X1, X2, K, 'EdgeColor', 'none'); % Surface plot of iteration counts
colorbar;
xlabel('x');
ylabel('y');
zlabel('Number of Iterations');
title('Convergence plot');
view(3);
shading interp; % Interpolated shading for smooth color transition
hold on
plot3(1,1,0,'ro')
