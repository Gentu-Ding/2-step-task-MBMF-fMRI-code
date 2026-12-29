function [] = run2ndLevel_groups()

clear all; close all;


fileLocation = '/home/';% Update according to your folder structure

Name_modelDir1 = '_fitData_mbmf_wsls_mag_Arb_agent_MBMF_system_SPE_Q_Value_motionFilter_csf_wm_MBMF_regressors_2PE_interacted_magMF_binMB_slow_new_mask_2PE_no_conditions_all_stc2';

modelDir = [fileLocation 'Models_1st' Name_modelDir1];

all_subIDs = dir(fullfile(modelDir, 'modelSticks_*_block_event'));

Name_modelDir_output = '_fitData_no_conditions_all_stc2';

for i = 1:size(all_subIDs) 
    subIDs_all{i,1} = all_subIDs(i).name(13:16);
end
num_subIDs_all = str2double(subIDs_all);

sf_table = readtable([fileLocation 'R01_control_clusterID_wMF_formal_updated.csv']);
allIDs = sf_table.ID;
group_ID = sf_table.clusterID;

wMF_overall =  sf_table.wMF_overall_sf;
%age_overall =  sf_table.age;

j=0;
for i =1:size(num_subIDs_all)
    
    id = num_subIDs_all(i);
    
    idx = ismember(allIDs,id);
    
    j=j+1;
    
    
    group_ID_filtered(j,1) = group_ID(idx);
    
    wMF_filtered(j,1) = wMF_overall(idx);
        
    %age_filtered(j,1) = age_overall(idx);
    
    subIDs_filtered{j,1}= subIDs_all{i};
    
    
end

cov_wMF_1 = z_score(wMF_filtered(group_ID_filtered==1));

cov_wMF_2 = z_score(wMF_filtered(group_ID_filtered==2));

cov_wMF_3 = z_score(wMF_filtered(group_ID_filtered==3));

cov_wMF_4 = z_score(wMF_filtered(group_ID_filtered==4));


% cov_age_1 = z_score(age_filtered(group_ID_filtered==1));
% 
% cov_age_2 = z_score(age_filtered(group_ID_filtered==2));
% 
% cov_age_3 = z_score(age_filtered(group_ID_filtered==3));
% 
% cov_age_4 = z_score(age_filtered(group_ID_filtered==4));
% 

% extract the contrast names using the first subject directory

contrastIDs = dir(fullfile(modelDir, ['modelSticks_', subIDs_all{1}, '_block_event'], 'con_*.nii'));



subIDs_1 = subIDs_filtered(group_ID_filtered==1);

subIDs_2 = subIDs_filtered(group_ID_filtered==2);

subIDs_3 = subIDs_filtered(group_ID_filtered==3);

subIDs_4 = subIDs_filtered(group_ID_filtered==4);


%loop through each contrast


% Group 1 (Mixture Group)
for cI = 1 : length(contrastIDs)
    
    % use the contrast name/number as the directory to hold results
    [~,condTargetDir,~] = fileparts(contrastIDs(cI).name);
    % the target diectory to save results into
    targetDir = fullfile(['Models_2nd' Name_modelDir_output '_groupMixture_r21c_updated'], condTargetDir);
    
    if isfolder( targetDir )
        delete( fullfile(targetDir, '*.mat'));
        delete( fullfile(targetDir, '*.nii'));
    else
        mkdir(targetDir);
    end
    
    % show what's about to be done
    disp(['Model Dir: ', modelDir]);
    disp(['Condition: ', condTargetDir]);
    disp(['Target Dir: ', targetDir]);
    
    % pull out all contrast scans
    conditionalScans = cell(numel(subIDs_1),1);
    for sI = 1 : numel(conditionalScans)
        disp(subIDs_1{sI});
        conditionalScans{sI,1} = fullfile(modelDir, ['modelSticks_', subIDs_1{sI}, '_block_event'], [condTargetDir '.nii,1']);
    end
    
    % set up the model spec
    spm('defaults', 'FMRI');
    spm_jobman('initcfg');
    clear matlabbatch;
    matlabbatch{1}.spm.stats.factorial_design.dir = {targetDir};
    matlabbatch{1}.spm.stats.factorial_design.des.t1.scans = conditionalScans;
    
    matlabbatch{1}.spm.stats.factorial_design.cov(1).c = cov_wMF_1;
    matlabbatch{1}.spm.stats.factorial_design.cov(1).cname = 'wMF';
    matlabbatch{1}.spm.stats.factorial_design.cov(1).iCFI = 1;
    matlabbatch{1}.spm.stats.factorial_design.cov(1).iCC = 1;
    
    % matlabbatch{1}.spm.stats.factorial_design.cov(2).c = cov_age_1;
    % matlabbatch{1}.spm.stats.factorial_design.cov(2).cname = 'age';
    % matlabbatch{1}.spm.stats.factorial_design.cov(2).iCFI = 1;
    % matlabbatch{1}.spm.stats.factorial_design.cov(2).iCC = 1;
    
    %matlabbatch{1}.spm.stats.factorial_design.cov = struct('c', {}, 'cname', {}, 'iCFI', {}, 'iCC', {});
    matlabbatch{1}.spm.stats.factorial_design.multi_cov = struct('files', {}, 'iCFI', {}, 'iCC', {});
    matlabbatch{1}.spm.stats.factorial_design.masking.tm.tm_none = 1; %1
    matlabbatch{1}.spm.stats.factorial_design.masking.im = 1; %1
    matlabbatch{1}.spm.stats.factorial_design.masking.em = {''};
    matlabbatch{1}.spm.stats.factorial_design.globalc.g_omit = 1;
    matlabbatch{1}.spm.stats.factorial_design.globalm.gmsca.gmsca_no = 1;
    matlabbatch{1}.spm.stats.factorial_design.globalm.glonorm = 1;
    
    
    % copy script and produce files into the subject directory
    tic;
    fprintf(['\n~~~~~ Model spec for: ' modelDir ': ~~~~~ \n']);
    save( fullfile(targetDir, 'modelSpec.mat'), 'matlabbatch');
    spm_jobman('run', matlabbatch);
    fprintf('\n~~~~~ Model spec done in %.2f minutes\n', toc/60);
    
    
    % estimate the model
    clear matlabbatch;
    matlabbatch{1}.spm.stats.fmri_est.spmmat = {fullfile(targetDir, 'SPM.mat')};
    matlabbatch{1}.spm.stats.fmri_est.write_residuals = 0;
    matlabbatch{1}.spm.stats.fmri_est.method.Classical = 1;
    % copy script and produce files into the subject directory
    tic;
    fprintf(['\n~~~~~ Model estimate for ' modelDir ': ~~~~~ \n']);
    save( fullfile(targetDir, 'modelEst.mat'), 'matlabbatch');
    spm_jobman('run', matlabbatch);
    fprintf('\n~~~~~ Model spec done in %.2f minutes\n', toc/60);
    
    % define contrasts
    clear matlabbatch;
    matlabbatch{1}.spm.stats.con.spmmat = {fullfile(targetDir, 'SPM.mat')};
    matlabbatch{1}.spm.stats.con.consess{1}.tcon.name = 'Pos';
    matlabbatch{1}.spm.stats.con.consess{1}.tcon.convec = [1 0];
    matlabbatch{1}.spm.stats.con.consess{1}.tcon.sessrep = 'none';
    matlabbatch{1}.spm.stats.con.consess{2}.tcon.name = 'Neg';
    matlabbatch{1}.spm.stats.con.consess{2}.tcon.convec = [-1 0];
    matlabbatch{1}.spm.stats.con.consess{2}.tcon.sessrep = 'none';
    matlabbatch{1}.spm.stats.con.delete = 1;
    % save to file and run
    fprintf('\n~~~~~ Contrasts built ~~~~~ \n');
    save( fullfile(targetDir, 'modelContrasts.mat'), 'matlabbatch');
    spm_jobman('run', matlabbatch);
    fprintf('\n~~~~~ Contrast done in %.2f minutes\n', toc/60);
end % for each contrast


% 
% Group 2 (MF Group)
for cI = 1 : length(contrastIDs)
    
    % use the contrast name/number as the directory to hold results
    [~,condTargetDir,~] = fileparts(contrastIDs(cI).name);
    % the target diectory to save results into
    targetDir = fullfile(['Models_2nd' Name_modelDir_output '_groupMF_r21c_updated'], condTargetDir);
    
    if isfolder( targetDir )
        delete( fullfile(targetDir, '*.mat'));
        delete( fullfile(targetDir, '*.nii'));
    else
        mkdir(targetDir);
    end
    
    % show what's about to be done
    disp(['Model Dir: ', modelDir]);
    disp(['Condition: ', condTargetDir]);
    disp(['Target Dir: ', targetDir]);
    
    % pull out all contrast scans
    conditionalScans = cell(numel(subIDs_2),1);
    for sI = 1 : numel(conditionalScans)
        disp(subIDs_2{sI});
        conditionalScans{sI,1} = fullfile(modelDir, ['modelSticks_', subIDs_2{sI}, '_block_event'], [condTargetDir '.nii,1']);
    end
    
    % set up the model spec
    spm('defaults', 'FMRI');
    spm_jobman('initcfg');
    clear matlabbatch;
    matlabbatch{1}.spm.stats.factorial_design.dir = {targetDir};
    matlabbatch{1}.spm.stats.factorial_design.des.t1.scans = conditionalScans;
        
    matlabbatch{1}.spm.stats.factorial_design.cov(1).c = cov_wMF_2;
    matlabbatch{1}.spm.stats.factorial_design.cov(1).cname = 'wMF';
    matlabbatch{1}.spm.stats.factorial_design.cov(1).iCFI = 1;
    matlabbatch{1}.spm.stats.factorial_design.cov(1).iCC = 1;
    
    % matlabbatch{1}.spm.stats.factorial_design.cov(2).c = cov_age_2;
    % matlabbatch{1}.spm.stats.factorial_design.cov(2).cname = 'age';
    % matlabbatch{1}.spm.stats.factorial_design.cov(2).iCFI = 1;
    % matlabbatch{1}.spm.stats.factorial_design.cov(2).iCC = 1;
    % 
    %matlabbatch{1}.spm.stats.factorial_design.cov = struct('c', {}, 'cname', {}, 'iCFI', {}, 'iCC', {});
    matlabbatch{1}.spm.stats.factorial_design.multi_cov = struct('files', {}, 'iCFI', {}, 'iCC', {});
    matlabbatch{1}.spm.stats.factorial_design.masking.tm.tm_none = 1; %1
    matlabbatch{1}.spm.stats.factorial_design.masking.im = 1; %1
    matlabbatch{1}.spm.stats.factorial_design.masking.em = {''};
    matlabbatch{1}.spm.stats.factorial_design.globalc.g_omit = 1;
    matlabbatch{1}.spm.stats.factorial_design.globalm.gmsca.gmsca_no = 1;
    matlabbatch{1}.spm.stats.factorial_design.globalm.glonorm = 1;
    
    
    % copy script and produce files into the subject directory
    tic;
    fprintf(['\n~~~~~ Model spec for: ' modelDir ': ~~~~~ \n']);
    save( fullfile(targetDir, 'modelSpec.mat'), 'matlabbatch');
    spm_jobman('run', matlabbatch);
    fprintf('\n~~~~~ Model spec done in %.2f minutes\n', toc/60);
    
    
    % estimate the model
    clear matlabbatch;
    matlabbatch{1}.spm.stats.fmri_est.spmmat = {fullfile(targetDir, 'SPM.mat')};
    matlabbatch{1}.spm.stats.fmri_est.write_residuals = 0;
    matlabbatch{1}.spm.stats.fmri_est.method.Classical = 1;
    % copy script and produce files into the subject directory
    tic;
    fprintf(['\n~~~~~ Model estimate for ' modelDir ': ~~~~~ \n']);
    save( fullfile(targetDir, 'modelEst.mat'), 'matlabbatch');
    spm_jobman('run', matlabbatch);
    fprintf('\n~~~~~ Model spec done in %.2f minutes\n', toc/60);
    
    % define contrasts
    clear matlabbatch;
    matlabbatch{1}.spm.stats.con.spmmat = {fullfile(targetDir, 'SPM.mat')};
    matlabbatch{1}.spm.stats.con.consess{1}.tcon.name = 'Pos';
    matlabbatch{1}.spm.stats.con.consess{1}.tcon.convec = [1 0];
    matlabbatch{1}.spm.stats.con.consess{1}.tcon.sessrep = 'none';
    matlabbatch{1}.spm.stats.con.consess{2}.tcon.name = 'Neg';
    matlabbatch{1}.spm.stats.con.consess{2}.tcon.convec = [-1 0];
    matlabbatch{1}.spm.stats.con.consess{2}.tcon.sessrep = 'none';
    matlabbatch{1}.spm.stats.con.delete = 1;
    % save to file and run
    fprintf('\n~~~~~ Contrasts built ~~~~~ \n');
    save( fullfile(targetDir, 'modelContrasts.mat'), 'matlabbatch');
    spm_jobman('run', matlabbatch);
    fprintf('\n~~~~~ Contrast done in %.2f minutes\n', toc/60);
end % for each contrast



% Group 3 (MB Group)
for cI = 1 : length(contrastIDs)
    
    % use the contrast name/number as the directory to hold results
    [~,condTargetDir,~] = fileparts(contrastIDs(cI).name);
    % the target diectory to save results into
    targetDir = fullfile(['Models_2nd' Name_modelDir_output '_groupMB_r21c_updated'], condTargetDir);
    
    if isfolder( targetDir )
        delete( fullfile(targetDir, '*.mat'));
        delete( fullfile(targetDir, '*.nii'));
    else
        mkdir(targetDir);
    end
    
    % show what's about to be done
    disp(['Model Dir: ', modelDir]);
    disp(['Condition: ', condTargetDir]);
    disp(['Target Dir: ', targetDir]);
    
    % pull out all contrast scans
    conditionalScans = cell(numel(subIDs_3),1);
    for sI = 1 : numel(conditionalScans)
        disp(subIDs_3{sI});
        conditionalScans{sI,1} = fullfile(modelDir, ['modelSticks_', subIDs_3{sI}, '_block_event'], [condTargetDir '.nii,1']);
    end
    
    % set up the model spec
    spm('defaults', 'FMRI');
    spm_jobman('initcfg');
    clear matlabbatch;
    matlabbatch{1}.spm.stats.factorial_design.dir = {targetDir};
    matlabbatch{1}.spm.stats.factorial_design.des.t1.scans = conditionalScans;
       
    matlabbatch{1}.spm.stats.factorial_design.cov(1).c = cov_wMF_3;
    matlabbatch{1}.spm.stats.factorial_design.cov(1).cname = 'wMF';
    matlabbatch{1}.spm.stats.factorial_design.cov(1).iCFI = 1;
    matlabbatch{1}.spm.stats.factorial_design.cov(1).iCC = 1;
    
    % matlabbatch{1}.spm.stats.factorial_design.cov(2).c = cov_age_3;
    % matlabbatch{1}.spm.stats.factorial_design.cov(2).cname = 'age';
    % matlabbatch{1}.spm.stats.factorial_design.cov(2).iCFI = 1;
    % matlabbatch{1}.spm.stats.factorial_design.cov(2).iCC = 1;
    
    %matlabbatch{1}.spm.stats.factorial_design.cov = struct('c', {}, 'cname', {}, 'iCFI', {}, 'iCC', {});
    matlabbatch{1}.spm.stats.factorial_design.multi_cov = struct('files', {}, 'iCFI', {}, 'iCC', {});
    matlabbatch{1}.spm.stats.factorial_design.masking.tm.tm_none = 1; %1
    matlabbatch{1}.spm.stats.factorial_design.masking.im = 1; %1
    matlabbatch{1}.spm.stats.factorial_design.masking.em = {''};
    matlabbatch{1}.spm.stats.factorial_design.globalc.g_omit = 1;
    matlabbatch{1}.spm.stats.factorial_design.globalm.gmsca.gmsca_no = 1;
    matlabbatch{1}.spm.stats.factorial_design.globalm.glonorm = 1;
    
    
    % copy script and produce files into the subject directory
    tic;
    fprintf(['\n~~~~~ Model spec for: ' modelDir ': ~~~~~ \n']);
    save( fullfile(targetDir, 'modelSpec.mat'), 'matlabbatch');
    spm_jobman('run', matlabbatch);
    fprintf('\n~~~~~ Model spec done in %.2f minutes\n', toc/60);
    
    
    % estimate the model
    clear matlabbatch;
    matlabbatch{1}.spm.stats.fmri_est.spmmat = {fullfile(targetDir, 'SPM.mat')};
    matlabbatch{1}.spm.stats.fmri_est.write_residuals = 0;
    matlabbatch{1}.spm.stats.fmri_est.method.Classical = 1;
    % copy script and produce files into the subject directory
    tic;
    fprintf(['\n~~~~~ Model estimate for ' modelDir ': ~~~~~ \n']);
    save( fullfile(targetDir, 'modelEst.mat'), 'matlabbatch');
    spm_jobman('run', matlabbatch);
    fprintf('\n~~~~~ Model spec done in %.2f minutes\n', toc/60);
    
    % define contrasts
    clear matlabbatch;
    matlabbatch{1}.spm.stats.con.spmmat = {fullfile(targetDir, 'SPM.mat')};
    matlabbatch{1}.spm.stats.con.consess{1}.tcon.name = 'Pos';
    matlabbatch{1}.spm.stats.con.consess{1}.tcon.convec = [1 0];
    matlabbatch{1}.spm.stats.con.consess{1}.tcon.sessrep = 'none';
    matlabbatch{1}.spm.stats.con.consess{2}.tcon.name = 'Neg';
    matlabbatch{1}.spm.stats.con.consess{2}.tcon.convec = [-1 0];
    matlabbatch{1}.spm.stats.con.consess{2}.tcon.sessrep = 'none';
    matlabbatch{1}.spm.stats.con.delete = 1;
    % save to file and run
    fprintf('\n~~~~~ Contrasts built ~~~~~ \n');
    save( fullfile(targetDir, 'modelContrasts.mat'), 'matlabbatch');
    spm_jobman('run', matlabbatch);
    fprintf('\n~~~~~ Contrast done in %.2f minutes\n', toc/60);
end % for each contrast


% Group 4 (Other Group)
for cI = 1 : length(contrastIDs)
    
    % use the contrast name/number as the directory to hold results
    [~,condTargetDir,~] = fileparts(contrastIDs(cI).name);
    % the target diectory to save results into
    targetDir = fullfile(['Models_2nd' Name_modelDir_output '_groupOther_r21c_updated'], condTargetDir);
    
    if isfolder( targetDir )
        delete( fullfile(targetDir, '*.mat'));
        delete( fullfile(targetDir, '*.nii'));
    else
        mkdir(targetDir);
    end
    
    % show what's about to be done
    disp(['Model Dir: ', modelDir]);
    disp(['Condition: ', condTargetDir]);
    disp(['Target Dir: ', targetDir]);
    
    % pull out all contrast scans
    conditionalScans = cell(numel(subIDs_4),1);
    for sI = 1 : numel(conditionalScans)
        disp(subIDs_4{sI});
        conditionalScans{sI,1} = fullfile(modelDir, ['modelSticks_', subIDs_4{sI}, '_block_event'], [condTargetDir '.nii,1']);
    end
    
    % set up the model spec
    spm('defaults', 'FMRI');
    spm_jobman('initcfg');
    clear matlabbatch;
    matlabbatch{1}.spm.stats.factorial_design.dir = {targetDir};
    matlabbatch{1}.spm.stats.factorial_design.des.t1.scans = conditionalScans;
        
    matlabbatch{1}.spm.stats.factorial_design.cov(1).c = cov_wMF_4;
    matlabbatch{1}.spm.stats.factorial_design.cov(1).cname = 'wMF';
    matlabbatch{1}.spm.stats.factorial_design.cov(1).iCFI = 1;
    matlabbatch{1}.spm.stats.factorial_design.cov(1).iCC = 1;
    
    % matlabbatch{1}.spm.stats.factorial_design.cov(2).c = cov_age_4;
    % matlabbatch{1}.spm.stats.factorial_design.cov(2).cname = 'age';
    % matlabbatch{1}.spm.stats.factorial_design.cov(2).iCFI = 1;
    % matlabbatch{1}.spm.stats.factorial_design.cov(2).iCC = 1;
    % 
    %matlabbatch{1}.spm.stats.factorial_design.cov = struct('c', {}, 'cname', {}, 'iCFI', {}, 'iCC', {});
    matlabbatch{1}.spm.stats.factorial_design.multi_cov = struct('files', {}, 'iCFI', {}, 'iCC', {});
    matlabbatch{1}.spm.stats.factorial_design.masking.tm.tm_none = 1; %1
    matlabbatch{1}.spm.stats.factorial_design.masking.im = 1; %1
    matlabbatch{1}.spm.stats.factorial_design.masking.em = {''};
    matlabbatch{1}.spm.stats.factorial_design.globalc.g_omit = 1;
    matlabbatch{1}.spm.stats.factorial_design.globalm.gmsca.gmsca_no = 1;
    matlabbatch{1}.spm.stats.factorial_design.globalm.glonorm = 1;
    
    
    % copy script and produce files into the subject directory
    tic;
    fprintf(['\n~~~~~ Model spec for: ' modelDir ': ~~~~~ \n']);
    save( fullfile(targetDir, 'modelSpec.mat'), 'matlabbatch');
    spm_jobman('run', matlabbatch);
    fprintf('\n~~~~~ Model spec done in %.2f minutes\n', toc/60);
    
    
    % estimate the model
    clear matlabbatch;
    matlabbatch{1}.spm.stats.fmri_est.spmmat = {fullfile(targetDir, 'SPM.mat')};
    matlabbatch{1}.spm.stats.fmri_est.write_residuals = 0;
    matlabbatch{1}.spm.stats.fmri_est.method.Classical = 1;
    % copy script and produce files into the subject directory
    tic;
    fprintf(['\n~~~~~ Model estimate for ' modelDir ': ~~~~~ \n']);
    save( fullfile(targetDir, 'modelEst.mat'), 'matlabbatch');
    spm_jobman('run', matlabbatch);
    fprintf('\n~~~~~ Model spec done in %.2f minutes\n', toc/60);
    
    % define contrasts
    clear matlabbatch;
    matlabbatch{1}.spm.stats.con.spmmat = {fullfile(targetDir, 'SPM.mat')};
    matlabbatch{1}.spm.stats.con.consess{1}.tcon.name = 'Pos';
    matlabbatch{1}.spm.stats.con.consess{1}.tcon.convec = [1 0];
    matlabbatch{1}.spm.stats.con.consess{1}.tcon.sessrep = 'none';
    matlabbatch{1}.spm.stats.con.consess{2}.tcon.name = 'Neg';
    matlabbatch{1}.spm.stats.con.consess{2}.tcon.convec = [-1 0];
    matlabbatch{1}.spm.stats.con.consess{2}.tcon.sessrep = 'none';
    matlabbatch{1}.spm.stats.con.delete = 1;
    % save to file and run
    fprintf('\n~~~~~ Contrasts built ~~~~~ \n');
    save( fullfile(targetDir, 'modelContrasts.mat'), 'matlabbatch');
    spm_jobman('run', matlabbatch);
    fprintf('\n~~~~~ Contrast done in %.2f minutes\n', toc/60);
end % for each contrast
% 




end
