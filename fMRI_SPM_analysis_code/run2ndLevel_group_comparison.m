function [] = run2ndLevel_group_comparison()

clear all; close all;


fileLocation = '/home/'; % Update according to your folder structure

Name_modelDir = '_fitData_mbmf_wsls_mag_Arb_agent_MBMF_system_SPE_Q_Value_motionFilter_csf_wm_MBMF_regressors_2PE_interacted_magMF_binMB_slow_new_mask_2PE_no_conditions_all_stc2';

modelDir = [fileLocation 'Models_1st' Name_modelDir];

all_subIDs = dir(fullfile(modelDir, 'modelSticks_*_block_event'));


for i = 1:size(all_subIDs)
    subIDs_all{i,1} = all_subIDs(i).name(13:16);
end
num_subIDs_all = str2double(subIDs_all);

sf_table = readtable([fileLocation 'R01_control_clusterID_wMF_formal_updated.csv']);
allIDs = sf_table.ID;
group_ID = sf_table.clusterID;



j=0;
for i =1:size(num_subIDs_all)
    
    id = num_subIDs_all(i);
    
    idx = ismember(allIDs,id);
    
    j=j+1;
    
    
    group_ID_filtered(j,1) = group_ID(idx);
    
    subIDs_filtered{j,1}= subIDs_all{i};
    
    
end



subIDs_1 = subIDs_filtered(group_ID_filtered==1);  % Mixture

subIDs_2 = subIDs_filtered(group_ID_filtered==2);  % MF

subIDs_3 = subIDs_filtered(group_ID_filtered==3);  % MB

subIDs_4 = subIDs_filtered(group_ID_filtered==4);  % Other
  


% extract the contrast names using the first subject directory

contrastID_1 = dir(fullfile(modelDir, ['modelSticks_', subIDs_all{1}, '_block_event'], 'con_0008.nii'));

contrastID_2 = dir(fullfile(modelDir, ['modelSticks_', subIDs_all{1}, '_block_event'], 'con_0009.nii'));

contrastID_3 = dir(fullfile(modelDir, ['modelSticks_', subIDs_all{1}, '_block_event'], 'con_0005.nii'));

% loop through each contrast
for cI = 1 : length(contrastID_1)
    
    % use the contrast name/number as the directory to hold results
    
    
    [~,condTargetDir1,~] = fileparts(contrastID_1(cI).name);
    [~,condTargetDir2,~] = fileparts(contrastID_2(cI).name);
    [~,condTargetDir3,~] = fileparts(contrastID_3(cI).name);
    
    targetDir1 = fullfile('Models_2nd_fitData_Decision_Utility_group_comparison_stc2_r21c_updated', 'MF_decision_utility_mf_mb');
    
    targetDir2 = fullfile('Models_2nd_fitData_Decision_Utility_group_comparison_stc2_r21c_updated', 'MB_decision_utility_mf_mb');
    
    targetDir3 = fullfile('Models_2nd_fitData_Decision_Utility_group_comparison_stc2_r21c_updated', 'SPE_mf_mb');

    
    if isfolder( targetDir1 )
        delete( fullfile(targetDir1, '*.mat'));
        delete( fullfile(targetDir1, '*.nii'));
    else
        mkdir(targetDir1);
    end
    
    if isfolder( targetDir2 )
        delete( fullfile(targetDir2, '*.mat'));
        delete( fullfile(targetDir2, '*.nii'));
    else
        mkdir(targetDir2);
    end
    
    
    if isfolder( targetDir3 )
        delete( fullfile(targetDir3, '*.mat'));
        delete( fullfile(targetDir3, '*.nii'));
    else
        mkdir(targetDir3);
    end
    
    

    
    % show what's about to be done
    disp(['Model Dir Control: ', modelDir]);
    disp(['Condition1: ', condTargetDir1]);
    disp(['Condition2: ', condTargetDir2]);
    disp(['Condition2: ', condTargetDir3]);

    
    disp(['Target Dir1: ', targetDir1]);
    disp(['Target Dir2: ', targetDir2]);
    disp(['Target Dir3: ', targetDir3]);

    
    % pull out all contrast scans for contrast 1
    conditionalScans_group1_MFDU = cell(numel(subIDs_1),1);
    for sI = 1 : numel(conditionalScans_group1_MFDU)
        disp(subIDs_1{sI});
        conditionalScans_group1_MFDU{sI} = fullfile(modelDir, ['modelSticks_', subIDs_1{sI}, '_block_event'], [condTargetDir1 '.nii,1']);
    end
    
    
    conditionalScans_group2_MFDU = cell(numel(subIDs_2),1);
    for sI = 1 : numel(conditionalScans_group2_MFDU)
        disp(subIDs_2{sI});
        conditionalScans_group2_MFDU{sI} = fullfile(modelDir, ['modelSticks_', subIDs_2{sI}, '_block_event'], [condTargetDir1 '.nii,1']);
    end
    
    
    conditionalScans_group3_MFDU = cell(numel(subIDs_3),1);
    for sI = 1 : numel(conditionalScans_group3_MFDU)
        disp(subIDs_3{sI});
        conditionalScans_group3_MFDU{sI} = fullfile(modelDir, ['modelSticks_', subIDs_3{sI}, '_block_event'], [condTargetDir1 '.nii,1']);
    end
    
    
    conditionalScans_group4_MFDU = cell(numel(subIDs_4),1);
    for sI = 1 : numel(conditionalScans_group4_MFDU)
        disp(subIDs_4{sI});
        conditionalScans_group4_MFDU{sI} = fullfile(modelDir, ['modelSticks_', subIDs_4{sI}, '_block_event'], [condTargetDir1 '.nii,1']);
    end
    
    
     % pull out all contrast scans for contrast 2
    conditionalScans_group1_MBDU = cell(numel(subIDs_1),1);
    for sI = 1 : numel(conditionalScans_group1_MBDU)
        disp(subIDs_1{sI});
        conditionalScans_group1_MBDU{sI} = fullfile(modelDir, ['modelSticks_', subIDs_1{sI}, '_block_event'], [condTargetDir2 '.nii,1']);
    end
    
    
    conditionalScans_group2_MBDU = cell(numel(subIDs_2),1);
    for sI = 1 : numel(conditionalScans_group2_MBDU)
        disp(subIDs_2{sI});
        conditionalScans_group2_MBDU{sI} = fullfile(modelDir, ['modelSticks_', subIDs_2{sI}, '_block_event'], [condTargetDir2 '.nii,1']);
    end
    
    
    conditionalScans_group3_MBDU = cell(numel(subIDs_3),1);
    for sI = 1 : numel(conditionalScans_group3_MBDU)
        disp(subIDs_3{sI});
        conditionalScans_group3_MBDU{sI} = fullfile(modelDir, ['modelSticks_', subIDs_3{sI}, '_block_event'], [condTargetDir2 '.nii,1']);
    end
    
    
    conditionalScans_group4_MBDU = cell(numel(subIDs_4),1);
    for sI = 1 : numel(conditionalScans_group4_MBDU)
        disp(subIDs_4{sI});
        conditionalScans_group4_MBDU{sI} = fullfile(modelDir, ['modelSticks_', subIDs_4{sI}, '_block_event'], [condTargetDir2 '.nii,1']);
    end
    
    
    % pull out all contrast scans for contrast 3
    conditionalScans_group1_SPE = cell(numel(subIDs_1),1);
    for sI = 1 : numel(conditionalScans_group1_SPE)
        disp(subIDs_1{sI});
        conditionalScans_group1_SPE{sI} = fullfile(modelDir, ['modelSticks_', subIDs_1{sI}, '_block_event'], [condTargetDir3 '.nii,1']);
    end
    
    
    conditionalScans_group2_SPE = cell(numel(subIDs_2),1);
    for sI = 1 : numel(conditionalScans_group2_SPE)
        disp(subIDs_2{sI});
        conditionalScans_group2_SPE{sI} = fullfile(modelDir, ['modelSticks_', subIDs_2{sI}, '_block_event'], [condTargetDir3 '.nii,1']);
    end
    
    
    conditionalScans_group3_SPE = cell(numel(subIDs_3),1);
    for sI = 1 : numel(conditionalScans_group3_SPE)
        disp(subIDs_3{sI});
        conditionalScans_group3_SPE{sI} = fullfile(modelDir, ['modelSticks_', subIDs_3{sI}, '_block_event'], [condTargetDir3 '.nii,1']);
    end
    
    
    conditionalScans_group4_SPE = cell(numel(subIDs_4),1);
    for sI = 1 : numel(conditionalScans_group4_SPE)
        disp(subIDs_4{sI});
        conditionalScans_group4_SPE{sI} = fullfile(modelDir, ['modelSticks_', subIDs_4{sI}, '_block_event'], [condTargetDir3 '.nii,1']);
    end
    
    

    % set up the model spec
    spm('defaults', 'FMRI');
    spm_jobman('initcfg');
    clear matlabbatch;     
    %
    matlabbatch{1}.spm.stats.factorial_design.dir = {targetDir1};
    matlabbatch{1}.spm.stats.factorial_design.des.t2.scans1 = conditionalScans_group2_MFDU;
    matlabbatch{1}.spm.stats.factorial_design.des.t2.scans2 = conditionalScans_group3_MFDU;
    matlabbatch{1}.spm.stats.factorial_design.des.t2.dept = 0;
    matlabbatch{1}.spm.stats.factorial_design.des.t2.variance = 1;
    matlabbatch{1}.spm.stats.factorial_design.des.t2.gmsca = 0;
    matlabbatch{1}.spm.stats.factorial_design.des.t2.ancova = 0;
    matlabbatch{1}.spm.stats.factorial_design.cov = struct('c', {}, 'cname', {}, 'iCFI', {}, 'iCC', {});
    matlabbatch{1}.spm.stats.factorial_design.multi_cov = struct('files', {}, 'iCFI', {}, 'iCC', {});
    matlabbatch{1}.spm.stats.factorial_design.masking.tm.tm_none = 1;
    matlabbatch{1}.spm.stats.factorial_design.masking.im = 1;
    matlabbatch{1}.spm.stats.factorial_design.masking.em = {''};
    matlabbatch{1}.spm.stats.factorial_design.globalc.g_omit = 1;
    matlabbatch{1}.spm.stats.factorial_design.globalm.gmsca.gmsca_no = 1;
    matlabbatch{1}.spm.stats.factorial_design.globalm.glonorm = 1;
      
    %
 
    % copy script and produce files into the subject directory
    tic;
    fprintf(['\n~~~~~ Model spec for: ' modelDir ': ~~~~~ \n']);
    save( fullfile(targetDir1, 'modelSpec.mat'), 'matlabbatch');
    spm_jobman('run', matlabbatch);
    fprintf('\n~~~~~ Model spec done in %.2f minutes\n', toc/60);
    
    
    % estimate the model
    clear matlabbatch;
    matlabbatch{1}.spm.stats.fmri_est.spmmat = {fullfile(targetDir1, 'SPM.mat')};
    matlabbatch{1}.spm.stats.fmri_est.write_residuals = 0;
    matlabbatch{1}.spm.stats.fmri_est.method.Classical = 1;
    % copy script and produce files into the subject directory
    tic;
    fprintf(['\n~~~~~ Model estimate for ' modelDir ': ~~~~~ \n']);
    save( fullfile(targetDir1, 'modelEst.mat'), 'matlabbatch');
    spm_jobman('run', matlabbatch);
    fprintf('\n~~~~~ Model spec done in %.2f minutes\n', toc/60);
    
    % define contrasts
    clear matlabbatch;
    matlabbatch{1}.spm.stats.con.spmmat = {fullfile(targetDir1, 'SPM.mat')};
    matlabbatch{1}.spm.stats.con.consess{1}.tcon.name = 'MFDecisionUtility_MF-MB';
    matlabbatch{1}.spm.stats.con.consess{1}.tcon.weights = [1 -1];
    matlabbatch{1}.spm.stats.con.consess{1}.tcon.sessrep = 'none';
    matlabbatch{1}.spm.stats.con.consess{2}.tcon.name = 'MFDecisionUtility_MB-MF';
    matlabbatch{1}.spm.stats.con.consess{2}.tcon.weights = [-1 1];
    matlabbatch{1}.spm.stats.con.consess{2}.tcon.sessrep = 'none';
    matlabbatch{1}.spm.stats.con.delete = 1;
    
    
    %
   
    % save to file and run
    fprintf('\n~~~~~ Contrasts built ~~~~~ \n');
    save( fullfile(targetDir1, 'modelContrasts.mat'), 'matlabbatch');
    spm_jobman('run', matlabbatch);
    fprintf('\n~~~~~ Contrast done in %.2f minutes\n', toc/60);
    
    
    % set up the model spec
    spm('defaults', 'FMRI');
    spm_jobman('initcfg');
    clear matlabbatch;     
    %
    matlabbatch{1}.spm.stats.factorial_design.dir = {targetDir2};
    matlabbatch{1}.spm.stats.factorial_design.des.t2.scans1 = conditionalScans_group2_MBDU;
    matlabbatch{1}.spm.stats.factorial_design.des.t2.scans2 = conditionalScans_group3_MBDU;
    matlabbatch{1}.spm.stats.factorial_design.des.t2.dept = 0;
    matlabbatch{1}.spm.stats.factorial_design.des.t2.variance = 1;
    matlabbatch{1}.spm.stats.factorial_design.des.t2.gmsca = 0;
    matlabbatch{1}.spm.stats.factorial_design.des.t2.ancova = 0;
    matlabbatch{1}.spm.stats.factorial_design.cov = struct('c', {}, 'cname', {}, 'iCFI', {}, 'iCC', {});
    matlabbatch{1}.spm.stats.factorial_design.multi_cov = struct('files', {}, 'iCFI', {}, 'iCC', {});
    matlabbatch{1}.spm.stats.factorial_design.masking.tm.tm_none = 1;
    matlabbatch{1}.spm.stats.factorial_design.masking.im = 1;
    matlabbatch{1}.spm.stats.factorial_design.masking.em = {''};
    matlabbatch{1}.spm.stats.factorial_design.globalc.g_omit = 1;
    matlabbatch{1}.spm.stats.factorial_design.globalm.gmsca.gmsca_no = 1;
    matlabbatch{1}.spm.stats.factorial_design.globalm.glonorm = 1;
      
    %
 
    % copy script and produce files into the subject directory
    tic;
    fprintf(['\n~~~~~ Model spec for: ' modelDir ': ~~~~~ \n']);
    save( fullfile(targetDir2, 'modelSpec.mat'), 'matlabbatch');
    spm_jobman('run', matlabbatch);
    fprintf('\n~~~~~ Model spec done in %.2f minutes\n', toc/60);
    
    
    % estimate the model
    clear matlabbatch;
    matlabbatch{1}.spm.stats.fmri_est.spmmat = {fullfile(targetDir2, 'SPM.mat')};
    matlabbatch{1}.spm.stats.fmri_est.write_residuals = 0;
    matlabbatch{1}.spm.stats.fmri_est.method.Classical = 1;
    % copy script and produce files into the subject directory
    tic;
    fprintf(['\n~~~~~ Model estimate for ' modelDir ': ~~~~~ \n']);
    save( fullfile(targetDir2, 'modelEst.mat'), 'matlabbatch');
    spm_jobman('run', matlabbatch);
    fprintf('\n~~~~~ Model spec done in %.2f minutes\n', toc/60);
    
    
    % define contrasts
    clear matlabbatch;
    matlabbatch{1}.spm.stats.con.spmmat = {fullfile(targetDir2, 'SPM.mat')};
    matlabbatch{1}.spm.stats.con.consess{1}.tcon.name = 'MBDecisionUtility_MF-MB';
    matlabbatch{1}.spm.stats.con.consess{1}.tcon.weights = [1 -1];
    matlabbatch{1}.spm.stats.con.consess{1}.tcon.sessrep = 'none';
    matlabbatch{1}.spm.stats.con.consess{2}.tcon.name = 'MBDecisionUtility_MB-MF';
    matlabbatch{1}.spm.stats.con.consess{2}.tcon.weights = [-1 1];
    matlabbatch{1}.spm.stats.con.consess{2}.tcon.sessrep = 'none';
    matlabbatch{1}.spm.stats.con.delete = 1;
    
    
    %
   
    % save to file and run
    fprintf('\n~~~~~ Contrasts built ~~~~~ \n');
    save( fullfile(targetDir2, 'modelContrasts.mat'), 'matlabbatch');
    spm_jobman('run', matlabbatch);
    fprintf('\n~~~~~ Contrast done in %.2f minutes\n', toc/60);
    
    
     % set up the model spec
    spm('defaults', 'FMRI');
    spm_jobman('initcfg');
    clear matlabbatch;     
    %
    matlabbatch{1}.spm.stats.factorial_design.dir = {targetDir3};
    matlabbatch{1}.spm.stats.factorial_design.des.t2.scans1 = conditionalScans_group2_SPE;
    matlabbatch{1}.spm.stats.factorial_design.des.t2.scans2 = conditionalScans_group3_SPE;
    matlabbatch{1}.spm.stats.factorial_design.des.t2.dept = 0;
    matlabbatch{1}.spm.stats.factorial_design.des.t2.variance = 1;
    matlabbatch{1}.spm.stats.factorial_design.des.t2.gmsca = 0;
    matlabbatch{1}.spm.stats.factorial_design.des.t2.ancova = 0;
    matlabbatch{1}.spm.stats.factorial_design.cov = struct('c', {}, 'cname', {}, 'iCFI', {}, 'iCC', {});
    matlabbatch{1}.spm.stats.factorial_design.multi_cov = struct('files', {}, 'iCFI', {}, 'iCC', {});
    matlabbatch{1}.spm.stats.factorial_design.masking.tm.tm_none = 1;
    matlabbatch{1}.spm.stats.factorial_design.masking.im = 1;
    matlabbatch{1}.spm.stats.factorial_design.masking.em = {''};
    matlabbatch{1}.spm.stats.factorial_design.globalc.g_omit = 1;
    matlabbatch{1}.spm.stats.factorial_design.globalm.gmsca.gmsca_no = 1;
    matlabbatch{1}.spm.stats.factorial_design.globalm.glonorm = 1;
      
    %
 
    % copy script and produce files into the subject directory
    tic;
    fprintf(['\n~~~~~ Model spec for: ' modelDir ': ~~~~~ \n']);
    save( fullfile(targetDir3, 'modelSpec.mat'), 'matlabbatch');
    spm_jobman('run', matlabbatch);
    fprintf('\n~~~~~ Model spec done in %.2f minutes\n', toc/60);
    
    
    % estimate the model
    clear matlabbatch;
    matlabbatch{1}.spm.stats.fmri_est.spmmat = {fullfile(targetDir3, 'SPM.mat')};
    matlabbatch{1}.spm.stats.fmri_est.write_residuals = 0;
    matlabbatch{1}.spm.stats.fmri_est.method.Classical = 1;
    % copy script and produce files into the subject directory
    tic;
    fprintf(['\n~~~~~ Model estimate for ' modelDir ': ~~~~~ \n']);
    save( fullfile(targetDir3, 'modelEst.mat'), 'matlabbatch');
    spm_jobman('run', matlabbatch);
    fprintf('\n~~~~~ Model spec done in %.2f minutes\n', toc/60);
    
    % define contrasts
    clear matlabbatch;
    matlabbatch{1}.spm.stats.con.spmmat = {fullfile(targetDir3, 'SPM.mat')};
    matlabbatch{1}.spm.stats.con.consess{1}.tcon.name = 'SPE_MF-MB';
    matlabbatch{1}.spm.stats.con.consess{1}.tcon.weights = [1 -1];
    matlabbatch{1}.spm.stats.con.consess{1}.tcon.sessrep = 'none';
    matlabbatch{1}.spm.stats.con.consess{2}.tcon.name = 'SPE_MB-MF';
    matlabbatch{1}.spm.stats.con.consess{2}.tcon.weights = [-1 1];
    matlabbatch{1}.spm.stats.con.consess{2}.tcon.sessrep = 'none';
    matlabbatch{1}.spm.stats.con.delete = 1;
    
    
    %
   
    % save to file and run
    fprintf('\n~~~~~ Contrasts built ~~~~~ \n');
    save( fullfile(targetDir3, 'modelContrasts.mat'), 'matlabbatch');
    spm_jobman('run', matlabbatch);
    fprintf('\n~~~~~ Contrast done in %.2f minutes\n', toc/60);
    
    
  
    
    

end % for each contrast


end
