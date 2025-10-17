% run player_skill_original.m and player_skills_decoupling.m first

% log-likelihood graph
fig1 = figure(1);
plot(1:400,loglikelihoodoriginal)
hold on;
plot(1:400,loglikelihooddecouple)
xlabel('Match number $k$', Interpreter="latex", FontSize=14);
ylabel('Log-likelihood $\mathcal{L}(k)$', Interpreter="latex", FontSize=14);
title('Log-likelihoods of the original and decoupling models',Interpreter='latex',FontSize=16);
legend("original model","decoupling model",Interpreter='latex');

% log-likelihood difference graph
fig2 = figure(2);
plot(1:400,loglikelihoodoriginal-loglikelihooddecouple)
xlabel('Match number $k$', Interpreter="latex", FontSize=14);
ylabel('$\mathcal{L}_\mathrm{original}(k)-\mathcal{L}_\mathrm{decoupling}(k)$', Interpreter="latex", FontSize=14);
title('Difference in the log-likelihoods between the models',Interpreter='latex',FontSize=16);
