clc;
clear;
clear all;

%% Problem definition
problem.CostFunction = @(x) Sphere(x);
problem.nVar = 5; %Dimension of the search range
problem.VarMin = -10; %Minimum value of each particle swarm(xi)
problem.VarMax = 10; %Maximum value of each particle swarm(xi)

%%Parameters of PSO
parameters.iterat = 1000; %Number of iteration =s of the main pso loop to reach convergence
parameters.nPop = 50; %Number of swarm(population size)
parameters.pBestHistory = false; %Show the best position(local best position) of each particle at each iteration(set to false)
parameters.showIterInfo = true; %show the best cost (global best cost) at each iteration(set to true).

%%Calling PSO function
out = PSO(problem,parameters);
BestCosts = out.BestCosts;
particle = out.pop;
GlobalBest = out.GlobalBest;
