#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include "nlopt.h"

// File to store optimization data
FILE *file;

// Callback function to record each iteration
double himmelblau(unsigned n, const double *x, double *grad, void *data) {
    if (grad) {
        grad[0] = 2 * (2 * x[0] * (x[0]*x[0] + x[1] - 11) + x[0] + x[1]*x[1] - 7);
        grad[1] = 2 * (x[0]*x[0] + 2 * x[1] * (x[0] + x[1]*x[1] - 7) + x[1] - 11);
    }
    double val = (x[0]*x[0] + x[1] - 11)*(x[0]*x[0] + x[1] - 11) + (x[0] + x[1]*x[1] - 7)*(x[0] + x[1]*x[1] - 7);
    fprintf(file, "%g;%g;%g\n", x[0], x[1], val); 
    return val;
}

int main() {
    nlopt_opt opt;
    double lb[2] = {-6, -6}; // Lower bounds
    double ub[2] = {6, 6};   // Upper bounds
    double minf;             // Minimum value found
    double x[2];             // Initial guess
    double initial_guesses[4][2] = {
        {3, 2},                 // Near the first known minimum
        {-2.805118, 3.131312},  // Near the second known minimum
        {-3.779310, -3.283186}, // Near the third known minimum
        {3.584428, -1.848126}   // Near the fourth known minimum
    };

    // Open CSV file to write
    file = fopen("iteration_data.csv", "w");

    for (int i = 0; i < 4; i++) {
        x[0] = initial_guesses[i][0];
        x[1] = initial_guesses[i][1];

        // Create the optimizer
        opt = nlopt_create(NLOPT_LN_BOBYQA, 2);
        nlopt_set_lower_bounds(opt, lb);
        nlopt_set_upper_bounds(opt, ub);
        nlopt_set_min_objective(opt, himmelblau, NULL);
        nlopt_set_xtol_rel(opt, 1e-4);

        if (nlopt_optimize(opt, x, &minf) < 0) {
            printf("Optimization failed!\n");
        } else {
            printf("Found minimum at f(%g,%g) = %0.10g\n", x[0], x[1], minf);
        }
        nlopt_destroy(opt);
    }

    fclose(file); // Close the file

    return 0;
}
