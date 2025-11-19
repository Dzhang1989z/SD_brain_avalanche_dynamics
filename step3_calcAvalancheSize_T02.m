clear all; close all; clc;

%%
load('HeadMotionArray.mat');            % 23x2
dropIdx = union(find(HeadMotionArray(:,1)>1), find(HeadMotionArray(:,2)>1));
UsedIdx = setdiff([1:23], dropIdx);

%% HC part
AlphaValueArray = [];
BranchingRatioArray = [];

% Thres = [2.1:0.1:2.5];
Thres = [2.20];

for q = 1:length(Thres)
    Avalanche_Num_array = zeros(length(UsedIdx),1);
    BranchingRatio_array = zeros(length(UsedIdx),1);

    Avalanche_Size = []; 
    Avalanche_Size_Array = zeros(length(UsedIdx),1);
    BranchingRatio = 0;
    BranchingCount = 0;
    
    for p = 1:length(UsedIdx)
        disp(['Now thres = ' num2str(Thres(q)) ', and calculate the Avalanche size for subject #' num2str(UsedIdx(p))]);
        
        load(['./Data_3mm/BOLD_GM_T02_' num2str(UsedIdx(p)) '.mat'] );   %% BOLD_GM: 30160x212
        
        BOLD_GM = BOLD_GM(:, 1:end);  
        
        tmp = load_untouch_nii('/home/dzhang/workPrograms/MDD_multiECT_brain_dynamic/matlab_codes_DEMO_BS/Atlas/GM_mask_MNI_3mm.nii');
        GM_img = tmp.img;
        GM_idx = find(GM_img(:)==1);  %% 30160 voxels totally
        
        load('DropIdxArray.mat');
        BOLD_GM(DropIdxArray, :) = []; 
        BOLD_GM_NORM = (BOLD_GM - 100)./repmat(std(BOLD_GM')', [1 size(BOLD_GM,2)]);
           
        % step 1. extract Peak points, get raster
        n_num = size(BOLD_GM_NORM,1);
        t_len = size(BOLD_GM_NORM,2);
        signals = BOLD_GM_NORM;
        threshold = Thres(q);
         
        raster = zeros(n_num, t_len);                                          % 30160x212
        for ROI = 1 : n_num                                                    
            for TT = 1 : t_len-2                                               % TT = 1:1198
                if signals(ROI, TT) >= threshold && signals(ROI, TT+1) >= threshold ...    % 如果TT，TT+1，TT+2都大于阈�?                        && signals(ROI, TT+2) >= threshold

                    if  signals(ROI, TT) <= signals(ROI, TT+1) ...                         % 如果TT+1是波峰？ 这么找peak点？ �?��连续波峰里面只有�?��点？ 很重要的区别
                            && signals(ROI, TT+1) >= signals(ROI, TT+2)
                        raster(ROI, TT+1) = 1;
                    end 
                end
            end
        end

        % step 2. detect avalanches   
        event_sum = sum(raster,1);  % sum the event , 1x212
        timebinSize = 1;
        time_length = t_len;
    
        num_bins = floor(time_length / timebinSize);     % bin the event serise, 1x212
        eventsum_bin = [];
        
        eventsum_bin(1,:) = sum(reshape(event_sum(1 : num_bins*timebinSize), num_bins, timebinSize), 2);   % 1x212
        eventsum_bin = [0, eventsum_bin, 0];             % 1x212+2
        
        iZeroBin = find(eventsum_bin == 0);              % detect the avalanche and calculate the property of each avalanche, 212+2�?的位�?        iav = 0; % the index of avalanche  
        
        Avalanche_Size_ThisSub = []; 
        avalanches = [];
        for TT = 1 : length(iZeroBin) - 1                % 
            AA = iZeroBin(TT+1) - iZeroBin(TT);
            if  AA > 1
                iav = iav + 1; 
                avalanches.begin_time(iav) = iZeroBin(TT) + 1 - 1;% the begin time point of each avalanche�� ��ʼ��
                avalanches.end_time(iav) = iZeroBin(TT + 1) - 1 - 1;% the end time point of each avalanche�� ������
                avalanches.shape{iav} = eventsum_bin(iZeroBin(TT) + 1 : iZeroBin(TT+1) - 1);

                % calculate the duration of each avalanche
                avalanches.duration(iav) = avalanches.end_time(iav) - avalanches.begin_time(iav) + 1;

                % calculate the size of each avalanche
                avalanches.size(iav) = sum(avalanches.shape{iav});
                Avalanche_Size = [Avalanche_Size avalanches.size(iav)];
                Avalanche_Size_ThisSub = [Avalanche_Size_ThisSub avalanches.size(iav)];
            end    
        end
        
        Avalanche_Size_Array(p) = mean(Avalanche_Size_ThisSub);
        
        % step 3. calculate branch ratio
        number_events = 0;
        events_length = 0;
        shape = avalanches.shape;
        
        for num_ava = 1:length(shape)
            events_length = events_length+length(shape{num_ava});
            oneavalanche = [shape{num_ava}, 0];                      
            for nn = 1:length(oneavalanche)-1
                number_events = number_events + 1;
                branching_process(number_events) = oneavalanche(nn+1)/oneavalanche(nn);
            end
        end
        BranchingRatio = sum(branching_process)/length(branching_process);
        BranchingRatio_array(p) = BranchingRatio;
        
        disp(['Number of Avalanche is : ' num2str(num_ava)]); 
        Avalanche_Num_array(p) = num_ava;
        
    end
        
    %% Display part
    disp('----------------------------------');
    disp(['Total Number of Avalanche is  ' num2str(sum(Avalanche_Num_array)) '.']);
    disp('----------------------------------');
    
    disp(['BranchingRatio under  ' num2str(Thres(q)) ' is ' num2str(mean(BranchingRatio_array))]);
    disp('----------------------------------');
               
    %% plot PDF figures

    HowMany = unique(Avalanche_Size);
    FrequencyArray = zeros(size(HowMany));
    for p = 1:length(HowMany)
        FrequencyArray(p) = length(find(Avalanche_Size==HowMany(p)))/sum(Avalanche_Size);
    end
    
    figure(q);
    plot(log10(HowMany), log10(FrequencyArray), 'o');
    xlim([0 4]);
    ylim([-6 0]);
    set(gca,'XTick',0:1:4);
    set(gca,'XTicklabel',{'10^0','10^1','10^2','10^3','10^4'});
    set(gca,'YTick',-6:1:0);
    set(gca,'YTicklabel',{'10^-6','10^-5','10^-4','10^-3','10^-2','10^-1','10^0'});
    xlabel('Avalanche size');
    ylabel('Probability');  
    grid on;
    
    %% regression part
    LargerThres = 30;
    idx = find(HowMany<LargerThres);
    HowMany = HowMany(idx);
    FrequencyArray = FrequencyArray(idx);
    
    logHowMany = log10(HowMany);
    logFrequencyArray = log10(FrequencyArray);
    
    fit_pos = polyfit(logHowMany, logFrequencyArray, 1);
    AlphaValue = fit_pos(1);
    AlphaValue
    
    hold on;
    plot([0 log10(LargerThres)], fit_pos(1)*[0 log10(LargerThres)]+fit_pos(2), 'g-', 'LineWidth',2);
    title({['Threshold = ' num2str(Thres(q)) ] ['Branching Ratio = ' num2str(mean(BranchingRatio_array)) ', alpha = ' num2str(-AlphaValue)]});
    
    AlphaValueArray = [AlphaValueArray -AlphaValue];
    BranchingRatioArray = [BranchingRatioArray mean(BranchingRatio_array)];



 
end

save('BranchingRatio_array_T02.mat','BranchingRatio_array');   % 42x1
save('Avalanche_Size_Array_T02.mat','Avalanche_Size_Array');   % 42x1







