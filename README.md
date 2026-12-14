# Optimization Techniques MATLAB Laboratory

Repository for MATLAB codes from UMA035 Optimization Techniques Laboratory experiments.

## Table of Contents

1. [Basic Feasible Solution (BFS)](#1-basic-feasible-solution-bfs)
2. [Linear Programming Problem Plotting](#2-linear-programming-problem-plotting)
3. [Steepest Descent Method](#3-steepest-descent-method)
4. [Least Cost Method](#4-least-cost-method)
5. [Big M Method](#5-big-m-method)

---

## Experiments

### 1. Basic Feasible Solution (BFS)
**File:** `basicFeasibleSolution.m`

Finds all basic feasible solutions for a linear programming problem using combinatorial approach. Checks feasibility conditions and identifies the optimal solution.

**Key Features:**
- Combinatorial generation of basic solutions
- Feasibility checking
- Optimal solution identification

---

### 2. Linear Programming Problem Plotting
**File:** `plottingLpp.m`

Graphical solution method for linear programming problems with two decision variables. Plots constraints, identifies corner points, and finds the optimal solution geometrically.

**Key Features:**
- Constraint visualization
- Corner point identification
- Graphical optimization
- Feasibility region plotting

---

### 3. Steepest Descent Method
**File:** `steepestDescent.m`

Implements the Steepest Descent Method for unconstrained optimization of multivariable functions. Uses gradient-based iterative approach with fixed step size.

**Problem:**
```
Minimize: f(x1,x2) = x1 - x2 + 2*x1² + 2*x1*x2 + x2²
Initial point: (0, 0)
Step size: α = 0.1
Tolerance: 0.5
```

**Expected Results:**
- Convergence: 13 iterations
- Solution: x1 ≈ -0.6629, x2 ≈ 0.9545
- Objective value: f(x) ≈ -1.0929

**Note:** Due to the relatively large tolerance (0.5), the numerical solution converges to an approximate minimum. The analytical minimum is at x1=-1, x2=1.5 with f(x)=-1.25.

---

### 4. Least Cost Method
**File:** `leastCostMethod.m`

Finds an initial basic feasible solution (IBFS) for transportation problems using the Least Cost Method. Allocates shipments starting from the cell with minimum transportation cost.

**Problem:**
```
Transportation Cost Matrix:
     D1  D2  D3  D4  Supply
S1   19  30  50  10    27
S2   70  30  40  60    29
S3   40   8  70  20    38

Demand: 25  28  26  15
Total: Supply = 94, Demand = 94 (Balanced)
```

**Expected Results:**
```
Allocation Matrix:
    12   0   0  15
     3   0  26   0
    10  28   0   0

Total Transportation Cost: 2252
```

**Note:** The Least Cost Method provides an initial basic feasible solution but does not guarantee global optimality. For optimal solution, further optimization methods (MODI/Stepping Stone) should be applied.

---

### 5. Big M Method
**File:** `bigMMethod.m`

Solves linear programming problems with equality and greater-than-or-equal-to constraints using the Big M Method (Simplex with artificial variables).

**Problem:**
```
Minimize: Z = 2*x1 + x2
Subject to:
  3*x1 + x2 = 3
  4*x1 + 3*x2 >= 6
  x1 + 2*x2 <= 3
  x1, x2 >= 0
```

**Expected Results:**
- x1 = 0.6
- x2 = 1.2
- Minimum Z = 2.4
- All artificial variables = 0 (feasible solution)

**Method:** Problem is converted to maximization form with M=1000, artificial variables are introduced for equality and >= constraints, and the simplex algorithm iterates until optimality.

---

## Usage

Each MATLAB file is self-contained and can be run independently:

```matlab
% Run any experiment
run('steepestDescent.m')
run('leastCostMethod.m')
run('bigMMethod.m')
```

## Requirements

- MATLAB R2016b or later (for `array2table` function)
- Alternative: GNU Octave with compatible table functions

## Validation

All experiments have been numerically validated. See `validate_experiments.py` for verification details.

## Notes

- Original laboratory code has been preserved with minimal corrections for correctness
- All corrections are documented within the respective MATLAB files
- Code follows undergraduate laboratory examination standards
- Variable names and algorithms match university laboratory requirements

---

## Repository Structure

```
.
├── basicFeasibleSolution.m  # Basic Feasible Solution
├── plottingLpp.m            # LPP Graphical Solution
├── steepestDescent.m        # Steepest Descent Method
├── leastCostMethod.m        # Transportation Problem - Least Cost
├── bigMMethod.m             # Simplex with Artificial Variables
├── validate_experiments.py  # Numerical validation script
└── README.md                # This file
```

---

**Course:** UMA035 Optimization Techniques  
**Institution:** University Laboratory Experiments  
**Maintained by:** [@shaxntanu](https://github.com/shaxntanu)
