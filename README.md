# MATLAB PSO Optimizer

A reusable and configurable **Particle Swarm Optimization (PSO)** implementation in MATLAB for minimizing user-defined mathematical functions.

## Overview

This project provides a modular implementation of the Particle Swarm Optimization algorithm that can be reused across different numerical optimization problems.

Instead of implementing the PSO algorithm from scratch for every problem, users can define an objective function, specify the search-space boundaries, configure the optimization parameters, and pass them to a predefined `PSO()` function.

The optimizer handles particle initialization, velocity and position updates, personal-best and global-best tracking, and convergence monitoring.

## Features

- **Reusable PSO Function:** Apply the same optimization algorithm to different objective functions.
- **Custom Objective Functions:** Accepts user-defined mathematical functions through MATLAB function handles.
- **Configurable Search Space:** Specify the number of decision variables and their lower and upper bounds.
- **Adjustable Parameters:** Configure swarm population size and maximum iterations.
- **Best Solution Tracking:** Maintains personal-best and global-best solutions throughout optimization.
- **Convergence Visualization:** Tracks the global-best objective function value across iterations.
- **Optimization Results:** Returns the best solution, minimum cost, convergence history, and final particle population.

## Project Structure

```text
MATLAB-PSO-Optimizer/
│
├── PSO.m          # Core Particle Swarm Optimization algorithm
├── Sphere.m       # Sample objective function
├── example.m      # Example demonstrating optimizer usage
│
├── images/
│   ├── convergence.png
│   └── particle-position-norms.png
│
└── README.md      # Project documentation
```

## Getting Started

### 1. Prerequisites

- MATLAB
- Statistics and Machine Learning Toolbox (required for `unifrnd`)

### 2. Clone the Repository

```bash
git clone https://github.com/Shyamkumar-T/MATLAB-PSO-Optimizer.git
```

Open the cloned directory in MATLAB.

### 3. Define the Optimization Problem

Specify the objective function, number of decision variables, and search-space boundaries.

```matlab
problem.CostFunction = @(x) Sphere(x);

problem.nVar = 5;
problem.VarMin = -10;
problem.VarMax = 10;
```

| Parameter | Description |
|---|---|
| `CostFunction` | Objective function to be minimized |
| `nVar` | Number of decision variables |
| `VarMin` | Lower search-space boundary |
| `VarMax` | Upper search-space boundary |

### 4. Configure PSO Parameters

```matlab
parameters.iterat = 1000;
parameters.nPop = 50;

parameters.pBestHistory = false;
parameters.showIterInfo = true;
```

| Parameter | Description |
|---|---|
| `iterat` | Maximum number of iterations |
| `nPop` | Number of particles in the swarm |
| `pBestHistory` | Enables iteration-wise display of particle positions |
| `showIterInfo` | Enables iteration-wise display of the global-best cost |

### 5. Run the Optimizer

Call the predefined `PSO()` function by passing the problem definition and optimization parameters.

```matlab
out = PSO(problem, parameters);
```

### 6. Access the Results

The optimizer returns a structure containing the optimization results.

```matlab
GlobalBest = out.GlobalBest;
BestCosts = out.BestCosts;
particle = out.pop;
```

**Output Description**

| Output | Description |
|---|---|
| `GlobalBest.Position` | Best solution found by the optimizer |
| `GlobalBest.Cost` | Minimum objective function value found |
| `BestCosts` | Global-best cost recorded at each iteration |
| `pop` | Final particle population, including personal-best information |

## Example: Sphere Function

The repository includes the Sphere function as a demonstration objective.

\[
f(x)=\sum_{i=1}^{n}x_i^2
\]

The function has a global minimum at:

\[
x^*=[0,0,\ldots,0]
\]

\[
f(x^*)=0
\]

For the example configuration, the optimizer searches across a five-dimensional space with each variable bounded between -10 and 10.

## Results & Visualization

The implementation generates two visualizations to inspect the optimization process.

### 1. Convergence Plot

Tracks the global-best objective function value across iterations. The decreasing cost indicates the optimizer progressively discovers better solutions.

![PSO Convergence Plot](images/convergence.png)

### 2. Particle Position Norms

Displays the Euclidean (L2) norm of the personal-best position of each particle in the final population.

![Euclidean Position of Each Particle](images/particle-position-norms.png)

These visualizations provide insight into the convergence behaviour and the final distribution of the swarm's personal-best positions.

## Customization

The optimizer can be reused for different mathematical functions without modifying its core implementation.

To optimize another function, define the objective function using a MATLAB function handle:

```matlab
problem.CostFunction = @(x) YourFunction(x);
```

Update the following parameters according to the optimization problem:

- `nVar` – Number of decision variables.
- `VarMin` – Lower search-space boundary.
- `VarMax` – Upper search-space boundary.
- `iterat` – Maximum number of iterations.
- `nPop` – Swarm population size.

The same `PSO()` function can then be used to solve the new optimization problem.

## Notes

- This implementation is designed for numerical minimization problems.
- PSO is a stochastic optimization algorithm, so results may vary across runs.
- Finding the global optimum is not guaranteed for every objective function or parameter configuration.
- Optimization performance depends on the objective function, search-space boundaries, and algorithm parameters.

## License

No license has been specified yet. Please refer to the repository's license information before reusing or distributing this implementation.
