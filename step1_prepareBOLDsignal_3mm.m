clear all; close all; clc;

%% load GM mask
tmp = load_untouch_nii('/home/dzhang/workPrograms/MDD_multiECT_brain_dynamic/matlab_codes_DEMO_BS/Atlas/GM_mask_MNI_3mm.nii');
GM_img = tmp.img;
GM_idx = find(GM_img(:)==1);  %% 30160 voxels totally

%% T02 part
tmp = dir('/mnt/sda/DATA/BeijingSleepDeprivation');
tmp([1, 2, 3, 4]) = [];

for p = 1:length(tmp)
    subName = tmp(p,1).name; 
    disp(['Now extracting the BOLD signal for subject #' subName]);
    tmpImg = load_untouch_nii(['/mnt/sda/DATA/BeijingSleepDeprivation/' subName '/T02/Rest_warped_3mm.nii']);
    img = tmpImg.img;                              % 61x73x61x212
    [x y z t] = size(img);
    img = reshape(img, [x*y*z t]);
    BOLD_GM = img(GM_idx,:);                    % 30160x212
    save(['./Data_3mm/BOLD_GM_T02_' num2str(p)], 'BOLD_GM'); 
end


%% T08 part
tmp = dir('/mnt/sda/DATA/BeijingSleepDeprivation');
tmp([1, 2, 3, 4]) = [];

for p = 1:length(tmp)
    subName = tmp(p,1).name; 
    disp(['Now extracting the BOLD signal for subject #' subName]);
    tmpImg = load_untouch_nii(['/mnt/sda/DATA/BeijingSleepDeprivation/' subName '/T08/Rest_warped_3mm.nii']);
    img = tmpImg.img;                              % 61x73x61x212
    [x y z t] = size(img);
    img = reshape(img, [x*y*z t]);
    BOLD_GM = img(GM_idx,:);                    % 30160x212
    save(['./Data_3mm/BOLD_GM_T08_' num2str(p)], 'BOLD_GM'); 
end




