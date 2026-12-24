# MATLAB PSO Optimizer

A reusable and configurable **Particle Swarm Optimization (PSO)** module implemented in MATLAB for finding the minimum of user-defined mathematical functions.

## Overview

This project provides a modular implementation of the Particle Swarm Optimization algorithm that can be reused to solve numerical optimization problems.

Instead of implementing the PSO algorithm from scratch for every problem, users can define an objective function, specify the search-space boundaries, configure the optimization parameters, and pass them to the predefined `PSO()` function.

The optimizer handles particle initialization, velocity and position updates, personal-best and global-best tracking, and convergence monitoring.

## Features

- **Reusable PSO Function:** A standalone optimization function that can be applied to different objective functions.
- **Custom Objective Functions:** Supports user-defined mathematical functions through MATLAB function handles.
- **Configurable Search Space:** Specify the number of variables and their minimum and maximum bounds.
- **Adjustable Parameters:** Configure swarm population size and maximum iterations.
- **Best Solution Tracking:** Maintains personal-best and global-best solutions throughout optimization.
- **Convergence Visualization:** Generates plots showing the best cost across iterations.
- **Optimization History:** Option to display particle positions and iteration-wise best costs.

## Project Structure

```text
MATLAB-PSO-Optimizer/
│
├── PSO.m       # Core Particle Swarm Optimization algorithm
├── Sphere.m    # Sample objective function (Sphere function)
├── pso_.m      # Example script demonstrating PSO usage
│
└── README.md   # Project documentation
```

## Getting Started

### 1. Prerequisites

- MATLAB
- Statistics and Machine Learning Toolbox (for `unifrnd`)

### 2. Clone the Repository

```bash
git clone https://github.com/Shyamkumar-T/MATLAB-PSO-Optimizer.git
```

Navigate to the project directory in MATLAB.

### 3. Define the Optimization Problem

Specify the objective function, number of decision variables, and search-space boundaries.

```matlab
problem.CostFunction = @(x) Sphere(x);

problem.nVar = 5;
problem.VarMin = -10;
problem.VarMax = 10;
```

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
| `pBestHistory` | Enables display of particle positions |
| `showIterInfo` | Displays the best cost at each iteration |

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

- `GlobalBest.Position` – Best solution found.
- `GlobalBest.Cost` – Minimum objective function value found.
- `BestCosts` – Best objective function value recorded at each iteration.
- `pop` – Final particle population and their stored personal-best information.

## Example: Sphere Function

The repository includes the Sphere function as a demonstration objective.

\[
f(x)=\sum_{i=1}^{n}x_i^2
\]

The function has a global minimum at:

\[
x^*=[0,0,\ldots,0], \qquad f(x^*)=0
\]

By configuring the objective function as `Sphere(x)`, the PSO module searches for the minimum within the specified variable bounds.

## Visualization

The optimizer generates two plots:

1. **Particle Best-Position Norms:** Displays the Euclidean norm of each particle's stored personal-best position.
2. **Convergence Plot:** Tracks the best objective function value across iterations.

These visualizations help inspect the optimization process and convergence behaviour.

## Customization

To optimize a different mathematical function, create a MATLAB function file or function handle and update:

```matlab
problem.CostFunction = @(x) YourFunction(x);
```

Adjust `nVar`, `VarMin`, and `VarMax` according to the problem's dimensionality and search-space constraints.

The core PSO implementation can then be reused without modifying its internal algorithm.

## Notes

- This implementation is designed for numerical minimization problems.
- PSO is a stochastic optimization algorithm; results can vary across runs.
- Finding the global optimum is not guaranteed for every objective function or parameter configuration.
- The quality of the solution depends on the objective function, search-space boundaries, and PSO parameters.

## License

This project is open for educational and experimental use. A formal license can be added to specify reuse and distribution permissions.
