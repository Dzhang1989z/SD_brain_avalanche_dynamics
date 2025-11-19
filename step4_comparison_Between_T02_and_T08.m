clear all; clc; close all;

load('HeadMotionArray.mat');            % 23x2
dropIdx = union(find(HeadMotionArray(:,1)>1), find(HeadMotionArray(:,2)>1));
UsedIdx = setdiff([1:23], dropIdx);

% compare Aval-size
load('Avalanche_Size_Array_T02.mat');   % 17x1
HC = Avalanche_Size_Array;
mean(HC)

load('Avalanche_Size_Array_T08.mat');   % 17x1
MDD_before = Avalanche_Size_Array;
mean(MDD_before)


tmp = MDD_before - HC;
[h,p,ci,stats] = ttest(tmp);
p
stats.tstat

%% compare Branching-ratio
load('BranchingRatio_array_T02.mat');   % 17x1
HC = BranchingRatio_array;
mean(HC)

load('BranchingRatio_array_T08.mat');   % 17x1
MDD_before = BranchingRatio_array;
mean(MDD_before)


tmp = MDD_before - HC;
[h,p,ci,stats] = ttest(tmp);
p
stats.tstat

