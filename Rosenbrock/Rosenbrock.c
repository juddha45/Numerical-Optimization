#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include "nlopt.h"

// Forward declaration of the Rosenbrock function
double rosenbrock(unsigned n, const double *x, double *grad, void *data);

// Callback function to save iterations to a file
double callback(unsigned n, const double *x, double *grad, void *data) {
    FILE *fp = (FILE *)data;                     
    double fx = rosenbrock(n, x, grad, NULL);    
    fprintf(fp, "%f, %f, %f\n", x[0], x[1], fx); // Write to file
}

// Definition of the Rosenbrock function
double rosenbrock(unsigned n, const double *x, double *grad, void *data) {
    double a = 1.0;
    double b = 100.0;
    double fx = (a - x[0]) * (a - x[0]) + b * (x[1] - x[0] * x[0]) * (x[1] - x[0] * x[0]);
    
    if (grad) {
        grad[0] = -2 * (a - x[0]) - 4 * b * x[0] * (x[1] - x[0] * x[0]);
        grad[1] = 2 * b * (x[1] - x[0] * x[0]);
    }
    return fx;
}

int main() {
    double lb[2] = {-2, -2}; // Lower bounds
    double ub[2] = {2, 2};   // Upper bounds
    double x[2] = {-1, 1};   // Initial guess of Nelder-Mead Method
    double minf;             // Minimum value found
    
     // File pointer for storing the data
    FILE *fp = fopen("iteration_data.csv", "w");
    if (fp == NULL) {
        printf("Failed to open file for writing.\n");
        return 1;
    }

    // Create the optimizer
    nlopt_opt opt;
    opt = nlopt_create(NLOPT_LN_NELDERMEAD, 2);  // Using Nelder-Mead algorithm
    nlopt_set_lower_bounds(opt, lb);
    nlopt_set_upper_bounds(opt, ub);
    nlopt_set_min_objective(opt, callback, fp);  
    nlopt_set_xtol_rel(opt, 1e-4);              

    // Perform the optimization
    if (nlopt_optimize(opt, x, &minf) < 0) {
        printf("nlopt failed!\n");
    } else {
        printf("Found minimum at f(%g,%g) = %0.10g\n", x[0], x[1], minf);
    }
    
    fclose(fp);
    nlopt_destroy(opt); // Free up the optimizer
    
    return 0;
}
