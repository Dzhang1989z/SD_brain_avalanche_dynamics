clear all; clc; close all;

%% perparing PVT data
time_id = {'2', '8' };
% subject_id = {'S01','S03',  'S04', 'S05', 'S07',  'S08',  'S09',  'S11',  'S12', 'S13',  'S14',  'S15', 'S16', 'S17' 'S18', 'S20', 'S22'};
subject_id = {'S01','S03', 'S05', 'S07',   'S09',  'S11',  'S12', 'S13',  'S14',  'S15', 'S16', 'S18', 'S22'};   %% 准确率小于50%

Data_dir='D:\work program\SD brain dynamics2\PVT_data_pickout\';

save_acc = [];
save_RT = [];   
TimeArray = [];

for p = 1:length(subject_id)
    p
    subjectName = subject_id{p};
    
    for q = 1:length(time_id)
        timeName = time_id{q};
        WholeName = ['S' subjectName '-' timeName '_PVT_fmri.mat' ];
        
        tmp = load([Data_dir WholeName]);

        TimeArray = [TimeArray; tmp.BeginTime];
        
        RT = tmp.design(:,3);
        RT = RT(find(RT>0));       
        
        acc = 1 - length(find(RT>500))/length(RT);
        RT = mean(RT); 
    
        save_acc(p,q) = acc;   % 20x6
        save_RT(p,q) = RT;     
    end  
end

save_acc = 100*save_acc;

save('save_acc','save_acc');
save('save_RT','save_RT');

tmp = save_acc(:,2) - save_acc(:,1) ;
[h,p,ci,stats] = ttest(tmp);
p
stats.tstat

tmp = save_RT(:,2) - save_RT(:,1) ;
[h,p,ci,stats] = ttest(tmp);
p
stats.tstat

%% Melatonin_level 
% subject_id = {'S01','S03',  'S04', 'S05', 'S07',  'S08',  'S09',  'S11',  'S12', 'S13',  'S14',  'S15', 'S16', 'S17' 'S18', 'S20', 'S22'};
subject_id = {'S03','S04', 'S05', 'S07',  'S08',   'S09',  'S11',  'S12', 'S13',  'S14',  'S15', 'S16', 'S18', 'S22'};   %% 准确率小于50%

% A = [4.36640393	4.777378846
% 4.458873286	4.972591932
% 4.900671321	4.360819798
% 4.390736141	4.610122658
% 4.163821835	5.117800684
% 5.385772271	5.750213629
% 4.169880172	4.269583541
% 3.890710739	4.748531913
% 4.365056316	4.492881515
% 4.050409673	4.601041299
% 4.471420615	5.168798469
% 5.436285865	4.557398706
% 4.148060846	5.241404531
% 5.188793902	5.218569841];

A = [3.380064132	4.777378846
4.315032066	5.599328679
5.517133695	5.557473528
4.261098654	4.610122658
4.163821835	5.117800684
4.249572743	5.750213629
4.169880172	4.269583541
3.890710739	4.748531913
4.365056316	4.492881515
4.050409673	4.601041299
4.452314372	5.168798469
5.436285865	4.557398706
4.797878319	5.241404531
5.089540769	5.218569841]; 

tmp = A (:,2) - A (:,1) ;
[h,p,ci,stats] = ttest(tmp);
p
stats.tstat



