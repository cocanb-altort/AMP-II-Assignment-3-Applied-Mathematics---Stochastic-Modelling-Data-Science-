% create P matrix (transition matrix for individual skills)
% create a map between states of systems and integers delta^m
% create the big P matrix
% marginals?
% observation probabilities (O)

clear all;

% variables
S = 100; % number of skill levels

playerdata = readmatrix('tennis_players.csv');

M = max(playerdata(:,1)); % number of players
h = 0.05; % probability of not staying at the same skill level
kappa = 1; % strength of effect of skill difference

% observed observation sequence

matchdata = readmatrix('tennis_matches.csv');

yw = matchdata(:,2)';
yl = matchdata(:,3)';
tk = matchdata(:,1)'; % times at which each match occurs


% calculate time differences between matches
timediff = [tk(1)];
for i = 2:length(tk)
    timediff(i) = tk(i) - tk(i-1);
end

K=min(length(yw),length(yl));

% initial distribution of skills for each individual player (each row is one player)

% modified identity matrix
%{
p0_ind = zeros(M,S);
k = min(M,S);
p0_ind(:,k) = 1;
p0_ind(1:k,1:k) = eye(k);
%}

% equal probability that each player has each skill
p0_ind = ones(M,S)/S;

% custom setting
%p0_ind = [0,0,0.5,0.5;0,1,0,0;1,0,0,0];

% logistic function
function y = logistic(x, kappa)
    y = 1/(1+exp(-kappa*x));
end

% create the transition matrix P_ind for individual skills
function matrix = createPmatrix (S, h)
    matrix = diag(ones(1,S)*(1-h)) + diag([ones(1,S-2)*h/2 h], -1) + diag([h ones(1,S-2)*h/2], 1);
end

P_ind = createPmatrix(S, h);

winLossProbability = zeros(S);
for i = 1:S
    for j = 1:S
        winLossProbability(i,j) = logistic(i-j, kappa);
    end
end

% each time step
marginals_ind = [];

for k = 1:K
    "Match " + k
    if k == 1
        % evolve forward
        marginals_ind(1,:,:) = (p0_ind*P_ind^timediff(k))';
        matchjoint = (p0_ind(yw(1),:)' * p0_ind(yl(1),:));
        [p0_ind(yw(1),:); p0_ind(yl(1),:)]
    else
        marginals_ind(k,:,:) = (permute(marginals_ind(k-1,:,:),[3 2 1])*P_ind^timediff(k))';
        matchjoint = (permute(marginals_ind(k-1,:,yw(k)),[3 2 1])' * permute(marginals_ind(k-1,:,yl(k)),[3 2 1]));
        [permute(marginals_ind(k-1,:,yw(k)),[3 2 1]); permute(marginals_ind(k-1,:,yl(k)),[3 2 1])]
    end

    % for players in a match, modify distribution using the observation data
    jointfilter = matchjoint .* winLossProbability;

    % normalise joint filtering distribution
    jointfilter = jointfilter / sum(jointfilter,"all");

    update1 = sum(jointfilter,2)';
    update2 = sum(jointfilter,1);

    marginals_ind(k,:,yw(k)) = update1;
    marginals_ind(k,:,yl(k)) = update2;

    permute(marginals_ind(k,:,:),[3 2 1]);
end

marginals_with_initial (1,:,:) = permute(p0_ind,[3 2 1]);

marginals_with_initial (2:K+1,:,:) = marginals_ind;

% find the average skill level of each player at each time step
marginals_ind_mean = [];
for k = 0:K
    for m = 1:M
        marginals_ind_mean(k+1,1,m) = sum(marginals_with_initial(k+1,:,m) .* [1:S]);
    end
end
marginals_ind_mean;


