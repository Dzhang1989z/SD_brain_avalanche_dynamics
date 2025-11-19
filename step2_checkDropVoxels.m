clear all; close all; clc;

%% 
DropIdxArrayT02 = [];
DropIdxArrayT08 = [];

load('HeadMotionArray.mat');            % 23x2
dropIdx = union(find(HeadMotionArray(:,1)>1), find(HeadMotionArray(:,2)>1));
UsedIdx = setdiff([1:23], dropIdx);
% UsedIdx = [1:23];

%% T02 part
for p = 1:length(UsedIdx)
    load(['./Data_3mm/BOLD_GM_T02_' num2str(UsedIdx(p)) '.mat']); 
    dropIdx = find(BOLD_GM(:,1)==0);
    DropIdxArrayT02 = union(DropIdxArrayT02, dropIdx); 
    
    % 
    dropIdx2 = find(BOLD_GM(:,1)==100);
    DropIdxArrayT02 = union(DropIdxArrayT02, dropIdx2); 
    
end


%% T08 part
for p = 1:length(UsedIdx)
    load(['./Data_3mm/BOLD_GM_T08_' num2str(UsedIdx(p)) '.mat']); 
    dropIdx = find(BOLD_GM(:,1)==0);
    DropIdxArrayT08 = union(DropIdxArrayT08, dropIdx); 
    
    dropIdx2 = find(BOLD_GM(:,1)==100);
    DropIdxArrayT08 = union(DropIdxArrayT08, dropIdx2); 
end

DropIdxArray = [DropIdxArrayT02; DropIdxArrayT08];
DropIdxArray = unique(DropIdxArray);
save('DropIdxArray', 'DropIdxArray');
