clear all; clc; close all;

subjectIDarray = {'03','04','06','07','08','09','10','11','12','13','14','15','16','21','22','23','24','26','27','28','29','30','31'};
timeIDarray = {'02','08'};

DataDir = '/mnt/sda/DATA/BeijingSleepDeprivation';

HeadMotionArray = zeros(23,2);
for p = 1:length(subjectIDarray)
    tmpName = subjectIDarray{p};
    
    for q = 1:length(timeIDarray)
        tmpTime = timeIDarray{q};

        if exist([DataDir '/S' tmpName '/T' tmpTime '/Rest_mc.1D'])
            HDtmp = load([DataDir '/S' tmpName '/T' tmpTime '/Rest_mc.1D']);
            HeadMotionArray(p,q) = max(abs(HDtmp(:)));
        end
    end
end

save('HeadMotionArray','HeadMotionArray') %% 23x2