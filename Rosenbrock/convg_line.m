% Rosenbrock function parameters
a = 1;  
b = 100;
T = 0.001; 
t = 0:T:10; 

% Initialize vectors to store the trajectories
x = zeros(size(t));
y = zeros(size(t));

% Define initial points
initial_points = [1.5, 0.5; 
                  0.5, 1.5]; 

% Plot setup
figure;
hold on;
grid on;
xlabel('x');
ylabel('y');
title('Trajectories to the Minima of the Rosenbrock Function');

% Array to hold legends
legends = cell(1, length(initial_points) + 1); % +1 for the minimum point

% Loop over each set of initial conditions
for j = 1:2
    % Set initial point
    x(1) = initial_points(j, 1);
    y(1) = initial_points(j, 2);

    % Gradient descent iterations
    for i = 1:length(t) - 1
        df_dx = -2*a + 2*x(i) + 4*b*x(i)*(x(i)^2 - y(i));
        df_dy = 2*b*(y(i) - x(i)^2);

        % Update positions
        x(i+1) = x(i) - T * df_dx;
        y(i+1) = y(i) - T * df_dy;
    end

    % Plot the trajectory
    plot(x, y, 'LineWidth', 2);
    legends{j} = sprintf('Trajectory from (%.1f, %.1f)', x(1), y(1)); 
end

% Mark the minimum
plot(a, a^2, 'ro', 'MarkerFaceColor', 'r'); 
legends{end} = 'Minimum';

% Enhance plot appearance
axis([0.5,1.5,0.5,1.5]);
set(gca, 'DataAspectRatio', [1 1 1]);
legend(legends, 'Location', 'best'); 
hold off;
