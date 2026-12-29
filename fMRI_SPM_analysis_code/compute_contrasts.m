%%%%%%%%%%%%%%%%%
clear; close all;

spm('Defaults','fMRI');
spm_jobman('initcfg');


fileLocation = '/home/'; % Update according to your folder structure


modelFiles = dir([fileLocation 'Models_1st_fitData_mbmf_wsls_mag_Arb_agent_MBMF_system_SPE_Q_Value_motionFilter_csf_wm_MBMF_regressors_2PE_interacted_magMF_binMB_slow_new_mask_2PE_no_conditions_all_stc2_updated/modelSticks*']);





%% Contrasts
for i = 1 : length(modelFiles)
    
    clear matlabbatch matlabbatch_all;
    
    ID = modelFiles(i).name;

    
    modelDir =[fileLocation 'Models_1st_fitData_mbmf_wsls_mag_Arb_agent_MBMF_system_SPE_Q_Value_motionFilter_csf_wm_MBMF_regressors_2PE_interacted_magMF_binMB_slow_new_mask_2PE_no_conditions_all_stc2_updated/' ID ];    
    
    
    numFile = size(dir([modelDir '/beta*nii']),1);
    
    
    % specify the contrasts
    tic;
    matlabbatch{1}.spm.stats.con.spmmat = {fullfile(modelDir, 'SPM.mat')};
    matlabbatch{1}.spm.stats.con.delete = 1;
    
    numRegressors = 15;

    
    contID = 1;
    contrast = zeros(1,numRegressors);
    contrast(3)=1;
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.name = 'chosen_MF_Utility';
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.weights = contrast;
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.sessrep = 'none';
    
    
    contID = 2;
    contrast = zeros(1,numRegressors);
    contrast(4)=1;
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.name = 'rejected_MF_Utility';
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.weights = contrast;
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.sessrep = 'none';
    
    

    contID = 3;
    contrast = zeros(1,numRegressors);
    contrast(5)=1;
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.name = 'chosen_MB_Utility';
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.weights = contrast;
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.sessrep = 'none';

    
    contID = 4;
    contrast = zeros(1,numRegressors);
    contrast(6)=1;
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.name = 'rejected_MB_Utility';
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.weights = contrast;
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.sessrep = 'none';


    
    contID = 5;
    contrast = zeros(1,numRegressors);
    contrast(10)=1;
    
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.name = 'SPE_combined';
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.weights = contrast;
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.sessrep = 'none';
%     
%     
    contID = 6;
    contrast = zeros(1,numRegressors);
    contrast(12)=1;
    
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.name = 'mfRPE_123';
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.weights = contrast;
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.sessrep = 'none';
%     
% 
    contID = 7;
    contrast = zeros(1,numRegressors);
    contrast(13)=1;
    
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.name = 'mbRPE_123';
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.weights = contrast;
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.sessrep = 'none';
    


    contID = 8;
    contrast = zeros(1,numRegressors);

    contrast(3)=1;
    contrast(4)=-1;
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.name = 'chosen-rejected_MFUtility';
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.weights = contrast;
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.sessrep = 'none';
    
    
    contID = 9;
    contrast = zeros(1,numRegressors);

    contrast(5)=1;
    contrast(6)=-1;
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.name = 'chosen-rejected_MBUtility';
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.weights = contrast;
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.sessrep = 'none';
    

    
    contID = 10;
    contrast = zeros(1,numRegressors);

    contrast(12)=1;
    contrast(13)=-1;
    
    
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.name = 'mfRPE-mbRPE_123';
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.weights = contrast;
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.sessrep = 'none';
%     
    contID = 11;
    contrast = zeros(1,numRegressors);

    contrast(7)=1;
    contrast(8)=-1;
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.name = 'Left-Right';
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.weights = contrast;
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.sessrep = 'none';

    
    contID = 12;
    contrast = zeros(1,numRegressors);

    contrast(6)=1;

    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.name = 'Stimulus-Onset';
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.weights = contrast;
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.sessrep = 'none';
 
    
        
    contID = 13;
    contrast = zeros(1,numRegressors);

    contrast(3)=1;
    contrast(4)=-1;
    contrast(5)=-1;
    contrast(6)=1;
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.name = 'MF_minus_MB_Value';
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.weights = contrast;
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.sessrep = 'none';
    
        
    contID = 14;
    contrast = zeros(1,numRegressors);

    contrast(15)=1;

    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.name = 'Magnitude_Reward';
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.weights = contrast;
    matlabbatch{1}.spm.stats.con.consess{contID}.tcon.sessrep = 'none';
    

   
    % copy script and produce files into the subject directory
    save( fullfile(modelDir, 'conSpec.mat'), 'matlabbatch');
    spm_jobman('run', matlabbatch);
    fprintf('\n~~~~~ Contrast done in %.2f minutes\n', toc/60);
    
end



