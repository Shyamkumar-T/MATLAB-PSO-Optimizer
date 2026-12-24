function out = PSO(problem,parameters)
    %% Problem definition
    CostFunction = problem.CostFunction;
    nVar = problem.nVar; %Dimension of the search range
    VarSize = [1 nVar]; %The dimension or the shape of the result to be 1 row and nVar columns(horizontal vector)
    VarMin = problem.VarMin; %Minimum value of each particle swarm(xi)
    VarMax = problem.VarMax; %Maximum value of each particle swarm(xi)

    %%Parameters of pso
    kappa = 1;
    phi1 = 2.05;
    phi2 = 2.05;
    phi = phi1+phi2;
    chi = (2*kappa)/(abs(2-phi-sqrt(phi^2-4*phi)));
    iterat = parameters.iterat; %Number of iteration =s of the main pso loop to reach convergence
    nPop = parameters.nPop; %Number of swarm(population size)
    w = chi; %Inertia term('a' in the notes)
    wdamp = 1;
    c1 = chi*phi1; %Cognitive Coefficient [coefficient of (p-x)] ('b' in the notes)
    c2 = chi*phi2; %Social Coefficient [coeffiecient of (pbar-x)] ('bbar'in the notes)

    %Initialise the global best
    GlobalBest.Cost = inf; %The cost of the particle is inf(for minimisation problem, and would be -inf for maximisation problem) - The worst possible value of xi

    %%Initialisation
    empty_particle.Position = []; %The position of each particle (empty particle to be null)
    empty_particle.Velocity = 0; %Initially the velocity of the particle or empty particle to be 0
    empty_particle.Cost = [];
    empty_particle.Best.Position = [];
    empty_particle.Best.Cost = [];
    particle = repmat(empty_particle,nPop,1);

    %%Flags
    MaxVelocity = 0.2*(VarMax-VarMin);
    MinVelocity = -MaxVelocity;

    for i=1:nPop
        %Initialise the position and the velocity
        particle(i).Position = unifrnd(VarMin,VarMax,VarSize);
        particle(i).Velocity = zeros(VarSize);
        %Evaluate the Cost
        particle(i).Cost = CostFunction(particle(i).Position);
        %Update the Personal Best
        particle(i).Best.Position = particle(i).Position;
        particle(i).Best.Cost = particle(i).Cost;
        %Update the GlobalBest
        if particle(i).Cost<GlobalBest.Cost
            GlobalBest = particle(i).Best;
        end
    end
    BestCosts = zeros(iterat,1);

    %%Main loop of PSO
    for it = 1:iterat
        for i = 1:nPop
            % Update Velocity (note .* for element-wise multiplication)
            particle(i).Velocity = (w * particle(i).Velocity) ...
                + (c1 * rand(VarSize) .* (particle(i).Best.Position - particle(i).Position)) ...
                + (c2 * rand(VarSize) .* (GlobalBest.Position - particle(i).Best.Position));

            %Handle lower and upper bound of Velocity
            particle(i).Velocity = min(particle(i).Velocity,MaxVelocity);
            particle(i).Velocity = max(MinVelocity,particle(i).Velocity);
            
            % Update Position
            particle(i).Position = particle(i).Position + particle(i).Velocity;

            %Handle Lower(VarMin) and Upper(VarMax) bound limits
            particle(i).Position = max(particle(i).Position,VarMin);
            particle(i).Position = min(particle(i).Position,VarMax);
            
            % Evaluate Cost
            particle(i).Cost = CostFunction(particle(i).Position);

            % Update Personal Best
            if particle(i).Cost < particle(i).Best.Cost
                particle(i).Best.Position = particle(i).Position;
                particle(i).Best.Cost = particle(i).Cost;

                % Update Global Best
                if particle(i).Best.Cost < GlobalBest.Cost
                    GlobalBest = particle(i).Best;
                end
            end
            if(parameters.pBestHistory)
                disp(['Iteration ' num2str(it) ': Position of ' num2str(i) 'th particle = ' num2str(particle(i).Position)]);
            end
        end
        BestCosts(it) = GlobalBest.Cost;
        if(parameters.showIterInfo)
            disp(['Iteration ' num2str(it) ': Best Cost = ' num2str(BestCosts(it))]);
        end
        w = w*wdamp;
    end
    out.pop = particle;
    out.GlobalBest = GlobalBest;
    out.BestCosts = BestCosts;
    %%Results
    BestNorms = zeros(nPop, 1);
    for i = 1:nPop
        BestNorms(i) = norm(particle(i).Best.Position);
    end

    figure;
    semilogy(1:nPop, BestNorms, '-o', 'LineWidth', 1.5);
    xlabel('Particle i');
    ylabel('L2 Norm of Best Position');
    title('Euclidean Position of Each Particle');
    grid on;

    figure;
    semilogy(BestCosts,'LineWidth',2);
    xlabel('Iterations');
    ylabel('Best Costs');
    title('Best Costs at each iteration');
    grid on;
end     