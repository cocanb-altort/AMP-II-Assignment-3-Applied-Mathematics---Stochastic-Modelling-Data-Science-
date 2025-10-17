rng(2918374)

M = 3; % number of players
T = 400; % number of time steps
period = 10; % player 3 oscillation period

skillLevels = [2 4 1]

yw = [];
yl = [];

% logistic function
function y = logistic(x,kappa)
    y = 1/(1+exp(-kappa*x));
end

for i = 1:T
    % update player 3 skill
    skillLevels(3) = 2*sin(2*pi*i/period)+3;

    % randomly select two players for a match
    player1 = randi([1,M]);
    remainingPlayers = [1:player1-1 player1+1:M];
    player2 = remainingPlayers(randi([1,M-1]));

    % probability of player 1 winning
    player1WinRate = logistic(skillLevels(player1)-skillLevels(player2), kappa);
    
    % random number
    randomNum = rand();

    % we assume the player with a higher skill level always wins
    if randomNum <= player1WinRate
        yw = [yw, player1];
        yl = [yl, player2];
    else
        yw = [yw, player2];
        yl = [yl, player1];
    end
end

% print answer
ywString = "[";
ylString = "[";
for i = 1:T
    ywString = ywString + yw(i);
    ylString = ylString + yl(i);
    if i<T
        ywString = ywString + ",";
        ylString = ylString + ",";
    else
        ywString = ywString + "]";
        ylString = ylString + "]";
    end
end

ywString
ylString