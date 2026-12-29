function [] = run2ndLevel_covariate_1()

clear all; close all;


fileLocation = '/home/';% Update according to your folder structure

Name_modelDir = '_fitData_mbmf_wsls_mag_Arb_agent_MBMF_system_SPE_Q_Value_motionFilter_csf_wm_MBMF_regressors_2PE_interacted_magMF_binMB_slow_new_mask_2PE_no_conditions_all_stc2'; %_control_stc2_mbRPEforbinary
%Name_modelDir = '_MBDV'; %_control_stc2_mbRPEforbinary

modelDir = [fileLocation 'Models_1st' Name_modelDir];

all_subIDs = dir(fullfile(modelDir, 'modelSticks_*_block_event'));

for i = 1:size(all_subIDs) 
    subIDs_all{i,1} = all_subIDs(i).name(13:16);
end


sf_table = readtable([fileLocation 'R01_control_clusterID_wMF_formal_updated.csv']);
cluster_label = sf_table.clusterID;
allIDs_orig = sf_table.ID;
allIDs = allIDs_orig(cluster_label~=4);
wMF_overall =  sf_table.wMF_overall_sf(cluster_label~=4);

num_subIDs_all = str2double(subIDs_all);

j=0;

for i =1:size(allIDs)
    
    id = allIDs(i);
    
    idx = ismember(allIDs,id);
    
    fl_idx = ismember(num_subIDs_all,id);
    

    if  sum(fl_idx)==1 
        
        j=j+1;
        

        wMF_filtered(j,1) = wMF_overall(idx);
        
        subIDs_filtered{j,1} = subIDs_all{fl_idx};

    else
        disp(id);
    
    end

end


subIDs_control = subIDs_filtered;  % Control


covariate = wMF_filtered;


% extract the contrast names using the first subject directory

contrastIDs = dir(fullfile(modelDir, ['modelSticks_', subIDs_all{1}, '_block_event'], 'con_*.nii'));


% loop through each contrast
for cI = 1 : length(contrastIDs) 
    
    % use the contrast name/number as the directory to hold results
    [~,condTargetDir,~] = fileparts(contrastIDs(cI).name);
    % the target diectory to save results into
    
    targetDir = fullfile(['Models_2nd_fitData_no_conditions_all_stc2_Controls_no_other_filtered_wMF_r21c_updated'], condTargetDir);
    %targetDir = fullfile(['Models_2nd_MBDV'], condTargetDir);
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
    conditionalScans = cell(numel(subIDs_control),1);
    for sI = 1 : numel(conditionalScans)
        disp(subIDs_control{sI});
        conditionalScans{sI,1} = fullfile(modelDir, ['modelSticks_', subIDs_control{sI}, '_block_event'], [condTargetDir '.nii,1']);
    end
    
    % set up the model spec
    spm('defaults', 'FMRI');
    spm_jobman('initcfg');
    clear matlabbatch;
    matlabbatch{1}.spm.stats.factorial_design.dir = {targetDir};
    matlabbatch{1}.spm.stats.factorial_design.des.t1.scans = conditionalScans;
    matlabbatch{1}.spm.stats.factorial_design.cov.c = covariate;
    matlabbatch{1}.spm.stats.factorial_design.cov.cname = 'wMF';
    matlabbatch{1}.spm.stats.factorial_design.cov.iCFI = 1;
    matlabbatch{1}.spm.stats.factorial_design.cov.iCC = 1;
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
    matlabbatch{1}.spm.stats.con.consess{3}.tcon.name = 'Pos*wMF';
    matlabbatch{1}.spm.stats.con.consess{3}.tcon.convec = [0 1];
    matlabbatch{1}.spm.stats.con.consess{3}.tcon.sessrep = 'none';
    matlabbatch{1}.spm.stats.con.consess{4}.tcon.name = 'Neg*wMF';
    matlabbatch{1}.spm.stats.con.consess{4}.tcon.convec = [0 -1];
    matlabbatch{1}.spm.stats.con.consess{4}.tcon.sessrep = 'none';

       
    matlabbatch{1}.spm.stats.con.delete = 1;
    % save to file and run
    fprintf('\n~~~~~ Contrasts built ~~~~~ \n');
    save( fullfile(targetDir, 'modelContrasts.mat'), 'matlabbatch');
    spm_jobman('run', matlabbatch);
    fprintf('\n~~~~~ Contrast done in %.2f minutes\n', toc/60);
end % for each contrast


end
