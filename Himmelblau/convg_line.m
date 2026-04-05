% Himmelblau's function parameters
T = 0.01; 
t = 0:T:10; 

% Initialize vectors to store the trajectories
x = zeros(size(t));
y = zeros(size(t));

% Define initial points near each of the four minima and one common point
common_point = [-0.28, 0.04]; 
initial_points = [3.18, 1.15;
                  -2.78, 5.27;
                  -3.74, -1.27;
                  5.39, -1.84;
                  common_point]; 

% Plot setup
figure;
hold on;
grid on;
xlabel('x');
ylabel('y');
title('Trajectories to Minimas of Himmelblau''s Function');

% Loop over each set of initial conditions
for j = 1:5 
    % Adjust initial point slightly for additional variety
    x(1) = initial_points(j, 1);
    y(1) = initial_points(j, 2);

    % Gradient descent iterations
    for i = 1:length(t) - 1
        df_dx = 2 * (2 * x(i) * (x(i)^2 + y(i) - 11) + x(i) + y(i)^2 - 7);
        df_dy = 2 * (x(i)^2 + y(i) + 2 * y(i) * (y(i)^2 + x(i) - 7) - 11);

        % Update positions
        x(i+1) = x(i) - T * df_dx;
        y(i+1) = y(i) - T * df_dy;
    end

    % Plot the trajectory
    plot(x, y, 'LineWidth', 2);
end

% Mark the minima
plot(3, 2, 'ro', -2.805118, 3.131312, 'ro', -3.779310, -3.283186, 'ro', 3.584428, -1.848126, 'ro');
plot(common_point(1), common_point(2), 'kx', 'MarkerFaceColor', 'k');

% Enhance plot appearance
axis([-6 6 -6 6]);
set(gca, 'DataAspectRatio', [1 1 1]);
legend('Trajectory 1', 'Trajectory 2', 'Trajectory 3', 'Trajectory 4', 'Trajectory5', 'Minima', 'Location', 'best');
hold off;
