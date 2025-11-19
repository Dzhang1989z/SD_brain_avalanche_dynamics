clear all; clc; close all; 

tmp = [3 6 14 16];
PVTin17idx = setdiff([1:17], tmp);

%%  Branching Ratio part
% load Aval-size data
load('BranchingRatio_array_T02.mat');   % 17x1
TmpBefore = BranchingRatio_array;

load('BranchingRatio_array_T08.mat');   % 17x1
TmpAfter = BranchingRatio_array;

BranchingRatio_array_Change = TmpAfter - TmpBefore;    % 17x1
Avalanche_Size_Change = BranchingRatio_array_Change(PVTin17idx);

% load PVT data
load('save_acc.mat');
load('save_RT.mat');
Acc_Change = save_acc(:,2) -  save_acc(:,1);
RT_Change = save_RT(:,2) -  save_RT(:,1);

% correlation
[R_pos, P_pos] = corr(Avalanche_Size_Change, Acc_Change)
[R_neg, P_neg] = corr(Avalanche_Size_Change, RT_Change)

% plot part
% figure 1
figure(1);
x = Avalanche_Size_Change';
y = Acc_Change';

[h, p] = sort(x);
x = x(p);
y = y(p);

plot(x, y, 'bx');
hold on;
[p, s] = polyfit(x, y, 1);
[yfit, dy] = polyconf(p, x, s, 'predopt', 'curve');
plot(x, yfit, 'color', 'r');
plot(x, yfit-dy, 'color', 'r','linestyle',':');
plot(x, yfit+dy, 'color', 'r','linestyle',':');
title({['r = ' num2str(R_pos) ', p = ' num2str(P_pos)]}, 'FontSize', 12);
xlabel('Branching ratio change');
ylabel('Accuracy change');

% figure 1
figure(2);
x = Avalanche_Size_Change';
y = RT_Change';

[h, p] = sort(x);
x = x(p);
y = y(p);

plot(x, y, 'bx');
hold on;
[p, s] = polyfit(x, y, 1);
[yfit, dy] = polyconf(p, x, s, 'predopt', 'curve');
plot(x, yfit, 'color', 'r');
plot(x, yfit-dy, 'color', 'r','linestyle',':');
plot(x, yfit+dy, 'color', 'r','linestyle',':');
title({['r = ' num2str(R_neg) ', p = ' num2str(P_neg)]}, 'FontSize', 12);
xlabel('Branching ratio change');
ylabel('RT change');