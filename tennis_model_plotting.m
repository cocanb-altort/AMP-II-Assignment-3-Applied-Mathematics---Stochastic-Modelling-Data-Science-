% run tennis_model.m first, then use command below to load in the relevant variables:
% load("variables.mat","marginals_with_initial","marginals_ind_mean","matchdata")

% number of matches played by each player
matches = zeros(1, M);
for m = 1:M
    matches(1,m) = sum(matchdata == m, 'all');
end

most_matches_player = find(matches(:) == max(matches(:)))
matches(most_matches_player)

median_matches_player = find(matches(:) == (min(matches(:)) + max(matches(:)))/2)
matches(median_matches_player)

least_matches_player = find(matches(:) == min(matches(:)))
matches(least_matches_player)


best_player = find(marginals_ind_mean(8316,1,:) == max(marginals_ind_mean(8316,1,:)))
marginals_ind_mean(8316,1,best_player)

worst_player = find(marginals_ind_mean(8316,1,:) == min(marginals_ind_mean(8316,1,:)))
marginals_ind_mean (8316,1,worst_player)


plot_players = [most_matches_player(1),median_matches_player(1),least_matches_player(1),best_player(1),worst_player(1)]; % choose players to plot


% plot mean skill level of selected players

fig1 = figure(1);

for m = plot_players
    x = 0:K;
    y = marginals_ind_mean(:,1,m);
    fig1 = plot(x, y);
    hold on;
end
xlabel('Match number $k$', Interpreter="latex", FontSize=14);
ylabel('Average expected skill level', Interpreter="latex", FontSize=14);
title('Average expected skill level of each player after each match',Interpreter='latex',FontSize=16);

legendList = {};
for i = 1:length(plot_players)
    m = plot_players(i);
    legendList(i) = {"Player " + m};
end
legend(legendList, Interpreter="latex", FontSize=12, Location="northwest")
hold off;
%}

% plot distribution of selected players

fig2 = figure(2);
skip = 1663;
fig2 = tiledlayout(length(plot_players),length(0:skip:K));

fig2plots = [];

for m = plot_players
    for k = 0:skip:K
        nexttile(fig2)
        bar(marginals_with_initial(k+1,:,m))
        ylim([0 max(marginals_with_initial(1:skip:K+1,:,plot_players),[],"all")*1.2])
        if k==0
            titlename = "Player $" + m + "$, Initial";
        else
            titlename = "Player $" + m + "$, Match $" + k + "$";
        end
        title(titlename, Interpreter="latex",FontSize=12)
        xlabel("Skill level ($s$)", Interpreter="latex",FontSize=12)
        yname = "$f_{" + m + "," + k + ";\Lambda}(s)$";
        ylabel(yname, Interpreter="latex",FontSize=12)
    end
end

title(fig2,"Individual filtering distributions $f_{m,k;\Lambda}(s) = \Pr( X_{m,t_k}=s|\tilde{\vec Y}_k=\tilde{\vec y}_k,\Lambda)$", Interpreter="latex",FontSize=16)


% plot mean skill level of all players
fig3 = figure(3);

for m = 1:M
    x = 0:K;
    y = marginals_ind_mean(:,1,m);
    fig3 = plot(x, y);
    hold on;
end
xlabel('Match number $k$', Interpreter="latex", FontSize=14);
ylabel('Average expected skill level', Interpreter="latex", FontSize=14);
title('Average expected skill level of each player after each match',Interpreter='latex',FontSize=16);


% plot mean skill level of players in a single match

fig4 = figure(4);

for m = least_matches_player'
    x = 0:K;
    y = marginals_ind_mean(:,1,m);
    fig4 = plot(x, y);
    hold on;
end
ylim([0,100])
xlabel('Match number $k$', Interpreter="latex", FontSize=14);
ylabel('Average expected skill level', Interpreter="latex", FontSize=14);
title('Average expected skill level of each player after each match',Interpreter='latex',FontSize=16);ylim(fig4,[0,100])