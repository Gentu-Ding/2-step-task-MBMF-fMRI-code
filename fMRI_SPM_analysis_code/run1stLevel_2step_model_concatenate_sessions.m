function [] = model_Sticks_2step_model_concatenate_sessions_1st_level()

% set up SPM
clear all; close all;

spm('Defaults','fMRI');
spm_jobman('initcfg');



fileLocation = '/home/'; % Update according to your folder structure

csvFiles=dir([fileLocation 'Control_csv_f/sub*.csv']); % Check OSF data folder: Control_structural_functional_behavior_csv 

%MRI_files = dir([fileLocation 'MBMF_Hab_bids/derivatives/fmriprep-23p1p3/sub*html']); % Check OpenNeuro dataset 



MRI_files = dir([fileLocation 'MBMF_Hab_bids/derivatives/fmriprep-23p1p3/sub*']); 
MRI_files = MRI_files([MRI_files.isdir] & ~endsWith({MRI_files.name}, '.html'));

for i =1:size(MRI_files,1)
    MRI_Names{i,1} = MRI_files(i).name;
end


LOW_RPE     = 2;
HIGH_RPE    = 1;

LOW_SPE     = 2;
HIGH_SPE    = 1;

STATE_CONT  = 2;
STIM_CONT   = 1;



j=0;
for i =1:size(csvFiles,1)
    
    name = csvFiles(i).name;
    
    TF_MRI = contains(MRI_Names,['MBMFHab' name(4:7)]);
    num =  str2double(name(4:7));
    if sum(TF_MRI)==1 
        task_order = MRI_Names{TF_MRI}(end);
        if name(end-4)=='1' || task_order=='1' || name(end-4)=='2' || task_order=='2'
            j=j+1;
            csvNames{j,1} = csvFiles(i).name;
            
        end
    end
end



k=0;
for i = 1:length(csvNames)
    
    
    clear matlabbatch matlabbatch_all;
    
    %name = subIDs_OCD{i};
    %TF = contains(name(1:4),subjectIDs);
    
    subid = csvNames{i}(4:7);
    
    
    
    TF_MRI = contains(MRI_Names,['MBMFHab' subid]);
    
    scanID = MRI_Names{TF_MRI}(end-5:end);
    
    
    currentFolder = [fileLocation 'fMRI_control_func_mat'];
    
    files = dir(fullfile(currentFolder, 'sub*.mat'));
    
    for ii =1:size(files,1)
        names{ii,1} = files(ii).name;
    end
    
    behav_patID = [subid '_ses'];
    TF = contains(names,behav_patID);
    
    behav_fileName = files(TF).name;
    
    
    %load([fileLocation 'wding/analysis_SPM/fMRI_patient_func_mat/' behav_fileName]);
    %first_trial_Cont = task_MBMF_fMRI.trials.condContingent(1);
    
    k=k+1;
    TF=1;
    if TF==1 %contains(subid,curr_subid)
    
        modelDir = fullfile([fileLocation, 'Models_1st_fitData_mbmf_wsls_mag_Arb_agent_MBMF_system_SPE_Q_Value_motionFilter_csf_wm_MBMF_regressors_2PE_interacted_magMF_binMB_slow_new_mask_2PE_no_conditions_all_stc2_updated/', ['modelSticks_' subid '_block_event']]);
    %%
    %
    % * ITEM1
    % * ITEM2
    
        mkdir(modelDir);
    else 
        continue
    end
    
    %a=subID;
    
    currentFolder = [fileLocation 'fMRI_control_func_mat'];
    
    files = dir(fullfile(currentFolder, 'sub*.mat'));
    
    for ii =1:size(files,1)
        names{ii,1} = files(ii).name;
    end
    
    behav_patID = [subid '_ses'];
    TF = contains(names,behav_patID);
    
    behav_fileName = files(TF).name;
    
    
    load([fileLocation 'fMRI_control_func_mat/' behav_fileName]);
    
    
    compID = subid;
    TF = contains(csvNames,compID);
    
    compName = csvNames{TF}(1:end-4);
    %compName = csvNames{i}(1:end-4);
    
    load([fileLocation 'comp_variables_R01/lap_subjects_sfMRI/new5_magMF_binMB_no_spe_lr/' compName '.mat']);
    
    
    planetID =  double(task_MBMF_fMRI.trials.outcome1>2)+1;
    padID = task_MBMF_fMRI.trials.outcome1;
    
    
    chosen_mfUtil = nan(size(fitData.choice,1),1);
    chosen_mbUtil = nan(size(fitData.choice,1),1);
    
    rejected_mfUtil = nan(size(fitData.choice,1),1);
    rejected_mbUtil = nan(size(fitData.choice,1),1);
    
    chosen_RPE_weighted_mfUtil = nan(size(fitData.choice,1),1);
    chosen_RPE_weighted_mbUtil = nan(size(fitData.choice,1),1);
    
    rejected_RPE_weighted_mfUtil = nan(size(fitData.choice,1),1);
    rejected_RPE_weighted_mbUtil = nan(size(fitData.choice,1),1);
    
    chosen_mfWSLSUtil = nan(size(fitData.choice,1),1);
    chosen_mbWSLSUtil = nan(size(fitData.choice,1),1);
    
    chosen_actUtil = nan(size(fitData.choice,1),1);
    chosen_mf_Q_value = nan(size(fitData.choice,1),1);
    chosen_mb_Q_value = nan(size(fitData.choice,1),1);
    
    chosen_wmf_Q_value = nan(size(fitData.choice,1),1);
    chosen_wmb_Q_value = nan(size(fitData.choice,1),1);
    chosen_Q_value = nan(size(fitData.choice,1),1);
    
    avg_mf_Q_value = nan(size(fitData.choice,1),1);
    avg_mb_Q_value = nan(size(fitData.choice,1),1);
    
    rejected_actUtil = nan(size(fitData.choice,1),1);
    rejected_mf_Q_value = nan(size(fitData.choice,1),1);
    rejected_mb_Q_value = nan(size(fitData.choice,1),1);
    rejected_wmf_Q_value = nan(size(fitData.choice,1),1);
    rejected_wmb_Q_value = nan(size(fitData.choice,1),1);
    rejected_Q_value = nan(size(fitData.choice,1),1);
    
    chosen_rejected_actUtil_diff = nan(size(fitData.choice,1),1);
    chosen_rejected_actUtil_sum = nan(size(fitData.choice,1),1);
    
    chosen_rejected_Q_diff = nan(size(fitData.choice,1),1);
    chosen_rejected_Q_sum = nan(size(fitData.choice,1),1);
    
    mfQ1 = nan(size(fitData.choice,1),1);
    mfQ2 = nan(size(fitData.choice,1),1);
    mfQ3 = nan(size(fitData.choice,1),1);
    
    mbQ1 = nan(size(fitData.choice,1),1);
    mbQ2 = nan(size(fitData.choice,1),1);
    mbQ3 = nan(size(fitData.choice,1),1);
    
    mfRPE_outcome = nan(size(fitData.choice,1),1);
    mbRPE_outcome = nan(size(fitData.choice,1),1);
    
    for ii= 1 : size(fitData.choice)
        
        if ~isnan(fitData.choice(ii))
            
            chosen_mfUtil(ii,1) = fitData.mfUtility(ii,fitData.choice(ii));
            chosen_mbUtil(ii,1) = fitData.mbUtility(ii,fitData.choice(ii));
            
            chosen_RPE_weighted_mfUtil(ii,1) = fitData.RPE_weighted_mfUtility(ii,fitData.choice(ii));
            chosen_RPE_weighted_mbUtil(ii,1) = fitData.RPE_weighted_mbUtility(ii,fitData.choice(ii));
            
            rejected_mfUtil(ii,1) = fitData.mfUtility(ii,3-fitData.choice(ii));
            rejected_mbUtil(ii,1) = fitData.mbUtility(ii,3-fitData.choice(ii));
            
            rejected_RPE_weighted_mfUtil(ii,1) = fitData.RPE_weighted_mfUtility(ii,3-fitData.choice(ii));
            rejected_RPE_weighted_mbUtil(ii,1) = fitData.RPE_weighted_mbUtility(ii,3-fitData.choice(ii));
            
            %chosen_mfWSLSUtil(ii,1) = fitData.mfWSLSUtil(ii,fitData.choice(ii));
            %chosen_mbWSLSUtil(ii,1) = fitData.mbWSLSUtil(ii,fitData.choice(ii));
            
            chosen_actUtil(ii,1) = fitData.actUtil(ii,fitData.choice(ii));
            
            
            chosen_mf_Q_value(ii,1) = fitData.mfQ1(ii,fitData.choice(ii));
            chosen_mb_Q_value(ii,1) = fitData.mbQ1(ii,fitData.choice(ii));
            
            %chosen_wmf_Q_value(ii,1) = fitData.weighted_mfQ1(ii,fitData.choice(ii));
            %chosen_wmb_Q_value(ii,1) = fitData.weighted_mbQ1(ii,fitData.choice(ii));
            
            chosen_Q_value(ii,1) = fitData.Q_Net(ii,fitData.choice(ii));
            
            avg_mf_Q_value(ii,1) = mean(fitData.mfQ1(ii,:));
            avg_mb_Q_value(ii,1) = mean(fitData.mbQ1(ii,:));
            
            rejected_actUtil(ii,1) = fitData.actUtil(ii,3-fitData.choice(ii));
            
            rejected_mf_Q_value(ii,1) = fitData.mfQ1(ii,3-fitData.choice(ii));
            rejected_mb_Q_value(ii,1) = fitData.mbQ1(ii,3-fitData.choice(ii));
            
            %rejected_wmf_Q_value(ii,1) = fitData.weighted_mfQ1(ii,3-fitData.choice(ii));
            %rejected_wmb_Q_value(ii,1) = fitData.weighted_mbQ1(ii,3-fitData.choice(ii)); % 42,-20,68
            
            rejected_Q_value(ii,1) = fitData.Q_Net(ii,3-fitData.choice(ii));
            
            chosen_rejected_actUtil_diff(ii,1) = chosen_actUtil(ii,1) - rejected_actUtil(ii,1);
            chosen_rejected_actUtil_sum(ii,1) = chosen_actUtil(ii,1) + rejected_actUtil(ii,1);
            
            chosen_rejected_Q_diff(ii,1) = chosen_Q_value(ii,1) - rejected_Q_value(ii,1);
            chosen_rejected_Q_sum(ii,1) = chosen_Q_value(ii,1) + rejected_Q_value(ii,1);
            
            mfQ1(ii,1) = chosen_mf_Q_value(ii,1);
            mfQ2(ii,1) = fitData.mfQ2(ii,planetID(ii));
            mfQ3(ii,1) = fitData.mfQ3(ii,padID(ii));
            
            mbQ1(ii,1) = chosen_mb_Q_value(ii,1);
            mbQ2(ii,1) = fitData.mbQ2(ii,planetID(ii));
            mbQ3(ii,1) = fitData.mbQ3(ii,padID(ii));
            
            mfRPE_outcome(ii,1) = fitData.outcomeMag(ii,1)/100 - mfQ1(ii,1);
            mbRPE_outcome(ii,1) = fitData.outcomeMag(ii,1)/100 - mbQ1(ii,1);
            
        end
    end
    
    
    
    %  util_Diff = fitData.qDiff;
    
    
    
    All_mfQ(1,:)  = mfQ1';
    All_mfQ(2,:)  = mfQ2';
    %All_mfQ(3,:)  = mfQ3';
    
    len = size(All_mfQ,1) * size(All_mfQ,2);
    
    Int_mfQ = reshape(All_mfQ,[len,1]);
    
    
    
    All_mbQ(1,:)  = mbQ1';
    All_mbQ(2,:)  = mbQ2';
    %All_mbQ(3,:)  = mbQ3';
    
    len = size(All_mbQ,1) * size(All_mbQ,2);
    
    Int_mbQ = reshape(All_mbQ,[len,1]);
    
    RPE_3rd = fitData.mbRPE3;
    
    % Integrate mf RPE
    
    trial_filter = task_MBMF_fMRI.trials.condReward==HIGH_RPE;
    
    highRew3 (1,:) = trial_filter';
    highRew3 (2,:) = trial_filter';
    highRew3 (3,:) = trial_filter';
    
    len = size(highRew3,1) * size(highRew3,2);
    Int_highRew3 = reshape(highRew3,[len,1]);
    
    
    trial_filter = task_MBMF_fMRI.trials.condReward==LOW_RPE;
    
    lowRew3 (1,:) = trial_filter';
    lowRew3 (2,:) = trial_filter';
    lowRew3 (3,:) = trial_filter';
    
    len = size(lowRew3,1) * size(lowRew3,2);
    Int_lowRew3 = reshape(lowRew3,[len,1]);
    
    
    
    
    mfRPE_1st = fitData.mfRPE1;
    
    mfRPE_2nd = fitData.mfRPE2;
    
    mfRPE_3rd = fitData.mfRPE3;
    
    fastMFRPE = fitData.fastMFRPE;
    fastMBRPE = fitData.fastMBRPE;
    
    
    Two_mfRPE(1,:)  = mfRPE_1st';
    Two_mfRPE(2,:)  = mfRPE_2nd';
    
    len = size(Two_mfRPE,1) * size(Two_mfRPE,2);
    
    mfRPE_1st_2nd = reshape(Two_mfRPE,[len,1]);
    
    
    All_mfRPE(1,:)  = mfRPE_1st';
    All_mfRPE(2,:)  = mfRPE_2nd';
    All_mfRPE(3,:)  = mfRPE_3rd';
    
    %
    len = size(All_mfRPE,1) * size(All_mfRPE,2);
    
    mfRPE_1st_2nd_3rd = reshape(All_mfRPE,[len,1]);
    
    All_mfRPE_fast(1,:)  = mfRPE_1st';
    All_mfRPE_fast(2,:)  = mfRPE_2nd';
    All_mfRPE_fast(3,:)  = mfRPE_3rd';
    All_mfRPE_fast(4,:)  = fastMFRPE';
    
    len = size(All_mfRPE_fast,1) * size(All_mfRPE_fast,2);
    
    
    mfRPE_1st_2nd_3rd_fast = reshape(All_mfRPE_fast,[len,1]);
    
    
    for l = 1:size(Int_highRew3)
        
        if Int_highRew3(l,1)==1
            highRew_mfRPE_1st_2nd_3rd(l,1) = mfRPE_1st_2nd_3rd(l,1);
        else
            highRew_mfRPE_1st_2nd_3rd(l,1) = nan;
        end
        
        
    end
    
    
    for l = 1:size(Int_lowRew3)
        
        if Int_lowRew3(l,1)==1
            lowRew_mfRPE_1st_2nd_3rd(l,1) = mfRPE_1st_2nd_3rd(l,1);
        else
            lowRew_mfRPE_1st_2nd_3rd(l,1) = nan;
        end
        
        
    end
    
    zs_highRew_mfRPE_1st_2nd_3rd = z_score(highRew_mfRPE_1st_2nd_3rd);
    
    zs_lowRew_mfRPE_1st_2nd_3rd = z_score(lowRew_mfRPE_1st_2nd_3rd);
    
    zs_highRew_mfRPE_1st_2nd_3rd(isnan(zs_highRew_mfRPE_1st_2nd_3rd)) = 0;
    zs_lowRew_mfRPE_1st_2nd_3rd(isnan(zs_lowRew_mfRPE_1st_2nd_3rd)) = 0;
    
    %zscore_mfRPE_1st_2nd_3rd = zs_highRew_mfRPE_1st_2nd_3rd + zs_lowRew_mfRPE_1st_2nd_3rd;
    
    zscore_mfRPE_1st_2nd_3rd = z_score(mfRPE_1st_2nd_3rd);
    
    zscore_mfRPE_1st_2nd_3rd_fast = z_score(mfRPE_1st_2nd_3rd_fast);
    
    
    
    
    
    
    % Integrate mb RPE
    mbRPE_1st = fitData.mbRPE1;
    
    mbRPE_2nd = fitData.mbRPE2;
    
    mbRPE_3rd = fitData.mbRPE3;
    
    
    
    
    
    Two_mbRPE(1,:)  = mbRPE_1st';
    Two_mbRPE(2,:)  = mbRPE_2nd';
    
    len = size(Two_mbRPE,1) * size(Two_mbRPE,2);
    
    mbRPE_1st_2nd = reshape(Two_mbRPE,[len,1]);
    
    
    All_mbRPE(1,:)  = mbRPE_1st';
    All_mbRPE(2,:)  = mbRPE_2nd';
    All_mbRPE(3,:)  = mbRPE_3rd';
    
    len = size(All_mbRPE,1) * size(All_mbRPE,2);
    
    mbRPE_1st_2nd_3rd = reshape(All_mbRPE,[len,1]);
    
    zscore_mbRPE_1st_2nd_3rd = z_score(mbRPE_1st_2nd_3rd);
    
    All_mbRPE_fast(1,:)  = mbRPE_1st';
    All_mbRPE_fast(2,:)  = mbRPE_2nd';
    All_mbRPE_fast(3,:)  = mbRPE_3rd';
    All_mbRPE_fast(4,:)  = fastMBRPE';
    
    len = size(All_mbRPE_fast,1) * size(All_mbRPE_fast,2);
    
    mbRPE_1st_2nd_3rd_fast = reshape(All_mbRPE_fast,[len,1]);
    
    zscore_mbRPE_1st_2nd_3rd_fast = z_score(mbRPE_1st_2nd_3rd_fast);
    

    
    SPE_1st = fitData.SPE1;
    SPE_1st(isnan(task_MBMF_fMRI.trials.resp1)) = NaN;
    
    SPE_2nd = fitData.SPE2;
    
    %SPE_3rd = abs(fitData.MB_RPE);
    
    All_SPE(1,:)  = SPE_1st';
    All_SPE(2,:)  = SPE_2nd';
    %All_SPE(3,:)  = nanzscore(SPE_3rd)';
    
    len = size(All_SPE,1) * size(All_SPE,2);
    
    SPE_1st_2nd = reshape(All_SPE,[len,1]);
    
    
    
    
    Q_value_events2(1,:) = task_MBMF_fMRI.trials.tStim1On';
    Q_value_events2(2,:) = task_MBMF_fMRI.trials.tState2On';
    %Q_value_events3(3,:) = task_MBMF_fMRI.trials.tTerminalState2On';
    len = size(Q_value_events2,1) * size(Q_value_events2,2);
    
    Int_Q_value_events2 = reshape(Q_value_events2,[len,1]);
    
    
    
    All_events2(1,:) = task_MBMF_fMRI.trials.tState2On';
    All_events2(2,:) = task_MBMF_fMRI.trials.tTerminalState2On';
    
    len = size(All_events2,1) * size(All_events2,2);
    
    Int_events2 = reshape(All_events2,[len,1]);
    
    
    All_events3(1,:) = task_MBMF_fMRI.trials.tState2On';
    All_events3(2,:) = task_MBMF_fMRI.trials.tTerminalState2On';
    All_events3(3,:) = task_MBMF_fMRI.trials.tFBOn_Bin';
    
    
    len = size(All_events3,1) * size(All_events3,2);
    
    Int_events3 = reshape(All_events3,[len,1]);
    
    
    All_durations3(1,:) = task_MBMF_fMRI.trials.tTerminalState2On' - task_MBMF_fMRI.trials.tState2On';
    All_durations3(2,:) = task_MBMF_fMRI.trials.tFBOn_Bin' - task_MBMF_fMRI.trials.tTerminalState2On';
    All_durations3(3,1:153) = task_MBMF_fMRI.trials.tStim1On(2:end)' - task_MBMF_fMRI.trials.tFBOn_Bin(1:end-1)';
    All_durations3(3,77) = 1.5; % last trial outcome on-screen
    All_durations3(3,154) = 1.5; % last trial outcome on-screen
    
    len = size(All_durations3,1) * size(All_durations3,2);
    
    Int_durations3 = reshape(All_durations3,[len,1]);
    
    outcome_duration(1:153,1) = task_MBMF_fMRI.trials.tStim1On(2:end)' - task_MBMF_fMRI.trials.tFBOn_Bin(1:end-1)';
    outcome_duration(77,1) = 1.5;
    outcome_duration(154,1) = 1.5;
    
    
    iti_duration = task_MBMF_fMRI.trials.tStim1On - task_MBMF_fMRI.trials.tStart;
    
    
    runs = {'1','2'};
    
    % specify the model
    tic;
    
    matlabbatch{1}.spm.stats.fmri_spec.dir = {modelDir};
    matlabbatch{1}.spm.stats.fmri_spec.timing.units = 'secs';
    matlabbatch{1}.spm.stats.fmri_spec.timing.RT = 1.12;
    matlabbatch{1}.spm.stats.fmri_spec.timing.fmri_t = 72;
    matlabbatch{1}.spm.stats.fmri_spec.timing.fmri_t0 = 36;
    matlabbatch{1}.spm.stats.fmri_spec.fact = struct('name', {}, 'levels', {});
    matlabbatch{1}.spm.stats.fmri_spec.bases.hrf.derivs = [0 0];
    matlabbatch{1}.spm.stats.fmri_spec.volt = 1;
    matlabbatch{1}.spm.stats.fmri_spec.global = 'None';
    matlabbatch{1}.spm.stats.fmri_spec.mthresh = -Inf;
    matlabbatch{1}.spm.stats.fmri.hpf = 180;
    
    
    
    TF_MRI = contains(MRI_Names,['MBMFHab' subid]);
    
    scanID = MRI_Names{TF_MRI}(end-5:end);
    
    
    
    
    maskDir= [fileLocation 'MBMF_Hab_bids/derivatives/fmriprep-23p1p3/sub-JODMBMFHab' scanID '/func']; % OpenNeuro data

    maskFile = ['sub-JODMBMFHab' scanID '_task-MBMF_run-combined_space-MNI152NLin2009cAsym_desc-brain_mask.nii'];
    
    

    
    matlabbatch{1}.spm.stats.fmri_spec.mask = {fullfile(maskDir, maskFile)};
    
  
    matlabbatch{1}.spm.stats.fmri_spec.cvi = 'None';
    
    
    
    rI=1;
    
    
    
    func2nd78 = 78;
    
    
    isPrev_HighRPE = [nan; task_MBMF_fMRI.trials.condReward(1:end-1) == task_MBMF_fMRI.REWARD_HIGH];
    isPrev_LowSPE = [nan; task_MBMF_fMRI.trials.condState(1:end-1) == task_MBMF_fMRI.STATE_LOW];
    isPrev_STATE = [nan; task_MBMF_fMRI.trials.condContingent(1:end-1) == task_MBMF_fMRI.CONT_STATE];
    
    
    isPrev_HighRPE(isPrev_HighRPE==0) =-1;
    isPrev_LowSPE(isPrev_LowSPE==0) =-1;
    isPrev_STATE(isPrev_STATE==0) =-1;
    
    isPrev_HighRPE(func2nd78)=nan;
    isPrev_LowSPE(func2nd78)=nan;
    isPrev_STATE(func2nd78)=nan;
    
    isPrev_PE = isPrev_STATE;
    
    
    
    
    isValidTrial1 = ~isnan(task_MBMF_fMRI.trials.resp1) & ~isnan(isPrev_STATE) & ~isnan(isPrev_HighRPE) & ~isnan(isPrev_LowSPE);
    
    isPrevValid = [1 isValidTrial1(1:end-1)']';
    
    
    isValidTrial_event = isValidTrial1; % & TOI_trials==1;
    
    isValidTrial_event_left = isValidTrial1 & task_MBMF_fMRI.trials.resp1 == 1;
    isValidTrial_event_right = isValidTrial1 & task_MBMF_fMRI.trials.resp1 == 2;
    
    
    
    
    
    isValidTrial_event_highRew = isValidTrial1  & task_MBMF_fMRI.trials.condReward==task_MBMF_fMRI.REWARD_HIGH;
    
    isValidTrial_event_lowRew = isValidTrial1 & task_MBMF_fMRI.trials.condReward==task_MBMF_fMRI.REWARD_LOW ;
    
    
    
    isValidTrial_event_win = isValidTrial1 & task_MBMF_fMRI.trials.outcomeBin==1; % & TOI_trials==1;
    
    isValidTrial_event_loss = isValidTrial1 & task_MBMF_fMRI.trials.outcomeBin==0; % & TOI_trials==1;
    
    
    isPrevRare = [nan; task_MBMF_fMRI.trials.doRareTrans(1:end-1)];
    isPrevWin = [nan; task_MBMF_fMRI.trials.outcomeBin(1:end-1)];
    isStay = [nan; task_MBMF_fMRI.trials.resp1(1:end-1)==task_MBMF_fMRI.trials.resp1(2:end)];
    
    
    
    isStay(func2nd78,1)=nan;
    isPrevRare(func2nd78,1)=nan;
    isPrevWin(func2nd78,1)=nan;
    
    
    validTrials3 (1,:) = isValidTrial_event';
    validTrials3 (2,:) = isValidTrial_event';
    validTrials3 (3,:) = isValidTrial_event';
    
    len = size(validTrials3,1) * size(validTrials3,2);
    Int_validTrials3 = reshape(validTrials3,[len,1]);
    
    
    mfRPE_higher_mbRPE = mfRPE_1st_2nd_3rd>mbRPE_1st_2nd_3rd;
    
    Int_validTrials3_mfRPE_higher_mbRPE = Int_validTrials3 & mfRPE_higher_mbRPE;
    
    mbRPE_higher_mfRPE = mbRPE_1st_2nd_3rd>mfRPE_1st_2nd_3rd;
    
    Int_validTrials3_mbRPE_higher_mfRPE = Int_validTrials3 & mbRPE_higher_mfRPE;
    
    
    validTrials3 (1,:) = isValidTrial_event';
    validTrials3 (2,:) = isValidTrial_event';
    validTrials3 (3,:) = logical(0).*isValidTrial_event';
    
    len = size(validTrials3,1) * size(validTrials3,2);
    filter_validTrials3_12 = reshape(validTrials3,[len,1]);
    
    
    validTrials3 (1,:) = logical(0).*isValidTrial_event';
    validTrials3 (2,:) = logical(0).*isValidTrial_event';
    validTrials3 (3,:) = isValidTrial_event';
    
    len = size(validTrials3,1) * size(validTrials3,2);
    filter_validTrials3_3 = reshape(validTrials3,[len,1]);
    
    
    
    validTrials4 (1,:) = isValidTrial_event';
    validTrials4 (2,:) = isValidTrial_event';
    validTrials4 (3,:) = logical(0).*isValidTrial_event';
    validTrials4 (4,:) = logical(0).*isValidTrial_event';
    
    len = size(validTrials4,1) * size(validTrials4,2);
    filter_validTrials4_12 = reshape(validTrials4,[len,1]);
    
    
    validTrials4 (1,:) = logical(0).*isValidTrial_event';
    validTrials4 (2,:) = logical(0).*isValidTrial_event';
    validTrials4 (3,:) = isValidTrial_event';
    validTrials4 (4,:) = logical(0).*isValidTrial_event';
    
    len = size(validTrials4,1) * size(validTrials4,2);
    filter_validTrials4_3 = reshape(validTrials4,[len,1]);
    
    validTrials4 (1,:) = logical(0).*isValidTrial_event';
    validTrials4 (2,:) = logical(0).*isValidTrial_event';
    validTrials4 (3,:) = logical(0).*isValidTrial_event';
    validTrials4 (4,:) = isValidTrial_event';
    
    len = size(validTrials4,1) * size(validTrials4,2);
    filter_validTrials4_4 = reshape(validTrials4,[len,1]);
    
    
    
    validTrials2 (1,:) = isValidTrial_event';
    validTrials2 (2,:) = isValidTrial_event';
    
    
    len = size(validTrials2,1) * size(validTrials2,2);
    Int_validTrials2 = reshape(validTrials2,[len,1]);
    
    
    planetID =  2*double(task_MBMF_fMRI.trials.outcome1(isValidTrial_event)>2)-1;
    
    padLocation = 2*rem(task_MBMF_fMRI.trials.outcome1(isValidTrial_event),2)-1;
    
    
    
    
    isValidTrial_block = task_MBMF_fMRI.trials.condContingent== task_MBMF_fMRI.CONT_STIM | task_MBMF_fMRI.trials.condContingent== task_MBMF_fMRI.CONT_STATE; %& ~isnan(task_MBMF_fMRI.trials.resp1);
    
    
    diff_for_mfRPE = mfRPE_1st - mbRPE_1st;
    
    outcome_magnitude = task_MBMF_fMRI.trials.outcomeMag/100;
    
    outcome_binary  = task_MBMF_fMRI.trials.outcomeBin;
    
    
    
    zs_mfRPE_12 = zscore_mfRPE_1st_2nd_3rd(filter_validTrials3_12);
    zs_mbRPE_12 = zscore_mbRPE_1st_2nd_3rd(filter_validTrials3_12);
    
    matrix_mbRPE_mfRPE=horzcat(zs_mbRPE_12,zs_mfRPE_12);
    
    gmo_matrix_mbRPE_mfRPE = spm_orth(matrix_mbRPE_mfRPE);
    orth_mbRPE_base = gmo_matrix_mbRPE_mfRPE(:,1);
    orth_mfRPE = gmo_matrix_mbRPE_mfRPE(:,2);
    
    
    
    zscore_mfRPE_3rd = z_score(mfRPE_1st_2nd_3rd(filter_validTrials3_3));
    
    zscore_outcome_magnitude = z_score(outcome_magnitude(isValidTrial_event));
    
    zscore_outcome_binary = z_score(outcome_binary(isValidTrial_event));
    
    matrix_mfRPE_outcome = horzcat(zscore_mfRPE_3rd,zscore_outcome_magnitude);
    gmo_matrix_mfRPE_outcome = spm_orth(matrix_mfRPE_outcome);
    orth_mfRPE3 = gmo_matrix_mfRPE_outcome(:,1);
    orth_outcome_once = gmo_matrix_mfRPE_outcome(:,2);
    
    zscore_mbRPE_3rd = z_score(mbRPE_1st_2nd_3rd(filter_validTrials3_3));
    
    matrix_mbRPE_outcome = horzcat(zscore_mbRPE_3rd,orth_outcome_once);
    gmo_matrix_mbRPE_outcome = spm_orth(matrix_mbRPE_outcome);
    orth_mbRPE3 = gmo_matrix_mbRPE_outcome(:,1);
    orth_outcome_twice = gmo_matrix_mbRPE_outcome(:,2);
    
    
    zscore_chosen_mbUtil = zscore(chosen_mbUtil(isValidTrial_event));
    zscore_chosen_mfUtil = zscore(chosen_mfUtil(isValidTrial_event));
    
    matrix_chosen_mbUtil_mfUtil = horzcat(zscore_chosen_mbUtil, zscore_chosen_mfUtil);
    gmo_matrix_chosen_mbUtil_mfUtil = spm_orth(matrix_chosen_mbUtil_mfUtil);
    orth_chosen_mbUtil_base = gmo_matrix_chosen_mbUtil_mfUtil(:,1);
    orth_chosen_mfUtil = gmo_matrix_chosen_mbUtil_mfUtil(:,2);
    
    zscore_rejected_mbUtil = zscore(rejected_mbUtil(isValidTrial_event));
    zscore_rejected_mfUtil = zscore(rejected_mfUtil(isValidTrial_event));
    
    matrix_rejected_mbUtil_mfUtil = horzcat(zscore_rejected_mbUtil, zscore_rejected_mfUtil);
    gmo_matrix_rejected_mbUtil_mfUtil = spm_orth(matrix_rejected_mbUtil_mfUtil);
    orth_rejected_mbUtil_base = gmo_matrix_rejected_mbUtil_mfUtil(:,1);
    orth_rejected_mfUtil = gmo_matrix_rejected_mbUtil_mfUtil(:,2);
    
    
    
    scanDir= [fileLocation 'MBMF_Hab_bids/derivatives/fmriprep-23p1p3/sub-JODMBMFHab' scanID '/func'];
    
    multi_reg_Dir = [fileLocation 'MBMF_Hab_bids/derivatives/fmriprep-23p1p3/sub-JODMBMFHab' scanID '/func'];
   
    
    run1_scans = cellstr(spm_select('ExtFPList', scanDir, ['s8_skullStripped_sub-JODMBMFHab' scanID '_task-MBMF_run-1_space-MNI152NLin2009cAsym_desc-preproc_bold.nii']));
    run2_scans = cellstr(spm_select('ExtFPList', scanDir, ['s8_skullStripped_sub-JODMBMFHab' scanID '_task-MBMF_run-2_space-MNI152NLin2009cAsym_desc-preproc_bold.nii']));
    
    two_session_scans = vertcat(run1_scans,run2_scans);
    
    matlabbatch{1}.spm.stats.fmri_spec.sess(rI).scans = two_session_scans;
    
    matlabbatch{1}.spm.stats.fmri_spec.sess(rI).multi_reg = {fullfile(multi_reg_Dir, ['sub-JODMBMFHab' scanID '_new_confounds_mbmfRun1&2_no_tcompcor_new.txt'])};
    
 
    
    TR=1.12;
    
    num_run1_scans = length(run1_scans);
    num_run2_scans = length(run2_scans);
    
    
    if size(task_MBMF_fMRI.trials,1)==154
        single_run_length=77;
    else
        disp("session incomplete")
        return
    end
    
    
    
    if sum(isValidTrial_event)>0  % && sum(isValidTrial_event_win)> 0 && sum(isValidTrial_event_loss)>0
        % stimulus-planet onset stick
        
        
        
        condID = 1;
        
        
        run1_onset = task_MBMF_fMRI.trials.tStart(1:single_run_length) - task_MBMF_fMRI.tRunStart(1);
        run2_onset = task_MBMF_fMRI.trials.tStart(single_run_length+1:end) - task_MBMF_fMRI.tRunStart(2);
        
        FixOnset = [run1_onset; run2_onset+TR*num_run1_scans];
        
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).name = 'FixOnset';
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).onset = FixOnset(isValidTrial_event);
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).duration = 0;
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).tmod = 0;
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).orth = 0;
        
        
        
        condID = 2;
        
        run1_onset = task_MBMF_fMRI.trials.tStim1On(1:single_run_length) - task_MBMF_fMRI.tRunStart(1);
        run2_onset = task_MBMF_fMRI.trials.tStim1On(single_run_length+1:end) - task_MBMF_fMRI.tRunStart(2);
        
        StimulusOnset = [run1_onset; run2_onset+TR*num_run1_scans];
        
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).name = 'StimulusOnset';
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).onset = StimulusOnset(isValidTrial_event);
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).duration = 0;
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).tmod = 0;
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).orth = 0;
        
        pModID = 1;
        
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).pmod(pModID).name = 'chosen_mfUtility';
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).pmod(pModID).param = z_score(chosen_mfUtil(isValidTrial_event));
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).pmod(pModID).poly = 1;
        %
        
        pModID = 2;
        
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).pmod(pModID).name = 'rejected_mfUtility';
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).pmod(pModID).param = z_score(rejected_mfUtil(isValidTrial_event)); % orth_rejected_mfUtil;
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).pmod(pModID).poly = 1;
        
        
        
        pModID = 3;
        
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).pmod(pModID).name = 'chosen_mbUtility';
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).pmod(pModID).param = z_score(chosen_mbUtil(isValidTrial_event));
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).pmod(pModID).poly = 1;
        %
        
        pModID = 4;
        
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).pmod(pModID).name = 'rejected_mbUtility';
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).pmod(pModID).param = z_score(rejected_mbUtil(isValidTrial_event)); % orth_rejected_mfUtil;
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).pmod(pModID).poly = 1;
        
        
        
        
        %
        %
        
        condID = 3;
        
        run1_onset = task_MBMF_fMRI.trials.tResp1(1:single_run_length) - task_MBMF_fMRI.tRunStart(1);
        run2_onset = task_MBMF_fMRI.trials.tResp1(single_run_length+1:end) - task_MBMF_fMRI.tRunStart(2);
        
        Resp1On_Left = [run1_onset; run2_onset+TR*num_run1_scans];
        
        
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).name = 'Resp1On_Left';
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).onset = Resp1On_Left(isValidTrial_event_left);
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).duration = 0;
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).tmod = 0;
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).orth = 0;
        
        
        condID = 4;
        
        run1_onset = task_MBMF_fMRI.trials.tResp1(1:single_run_length) - task_MBMF_fMRI.tRunStart(1);
        run2_onset = task_MBMF_fMRI.trials.tResp1(single_run_length+1:end) - task_MBMF_fMRI.tRunStart(2);
        
        Resp1On_Right = [run1_onset; run2_onset+TR*num_run1_scans];
        
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).name = 'Resp1On_Right';
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).onset = Resp1On_Right(isValidTrial_event_right);
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).duration = 0;
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).tmod = 0;
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).orth = 0;
        
        
        
        condID =5;
        
        run1_onset = Int_events2(1:2*single_run_length) - task_MBMF_fMRI.tRunStart(1);
        run2_onset = Int_events2(2*single_run_length+1:end) - task_MBMF_fMRI.tRunStart(2);
        
        second_third_stage = [run1_onset; run2_onset+TR*num_run1_scans] ;
        
        
        
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).name = '2nd-3rd-Stage';
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).onset = second_third_stage(Int_validTrials2) ;
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).duration = 0; %Int_durations3(Int_validTrials3);
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).tmod = 0;
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).orth = 0;
        
        
        pModID =1;
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).pmod(pModID).name = 'SPE';
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).pmod(pModID).param = z_score(SPE_1st_2nd(Int_validTrials2));
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).pmod(pModID).poly = 1;
        
        
        
        
        
        
        condID =6;
        
        run1_onset = Int_events3(1:3*single_run_length) - task_MBMF_fMRI.tRunStart(1);
        run2_onset = Int_events3(3*single_run_length+1:end) - task_MBMF_fMRI.tRunStart(2);
        
        second_third_outcome_stage = [run1_onset; run2_onset+TR*num_run1_scans] ;
        
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).name = '2nd-3rd-outcome-Stage';
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).onset = second_third_outcome_stage(Int_validTrials3) ;
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).duration = 0; %Int_durations3(Int_validTrials3);
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).tmod = 0;
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).orth = 0;
        
        
        pModID =1;
        
        zscore_mfRPE_1st_2nd_3rd = z_score(mfRPE_1st_2nd_3rd(Int_validTrials3));
        
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).pmod(pModID).name = 'mfRPE';
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).pmod(pModID).param = zscore_mfRPE_1st_2nd_3rd;
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).pmod(pModID).poly = 1;
        
        %
        pModID =2;
        
        zscore_mbRPE_1st_2nd_3rd = z_score(mbRPE_1st_2nd_3rd(Int_validTrials3));
        
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).pmod(pModID).name = 'mbRPE';
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).pmod(pModID).param = zscore_mbRPE_1st_2nd_3rd;
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).pmod(pModID).poly = 1;
        
        
        
        
        condID =7;
        
        run1_onset = task_MBMF_fMRI.trials.tFBOn_Bin(1:single_run_length) - task_MBMF_fMRI.tRunStart(1);
        run2_onset = task_MBMF_fMRI.trials.tFBOn_Bin(single_run_length+1:end) - task_MBMF_fMRI.tRunStart(2);
        
        FBOnset = [run1_onset; run2_onset+TR*num_run1_scans];
        
        
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).name = 'outcome_onset';
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).onset = FBOnset(isValidTrial_event);
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).duration = 0; %outcome_duration(isValidTrial_event);
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).tmod = 0;
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).orth = 0;
        %
        %
        pModID = 1;
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).pmod(pModID).name = 'magnitude_outcome';
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).pmod(pModID).param = zscore_outcome_magnitude;
        matlabbatch{1}.spm.stats.fmri_spec.sess(rI).cond(condID).pmod(pModID).poly = 1;
        %
        %
        
        
        
    end
    
    
    
    % copy script and produce files into the subject directory
    save( fullfile(modelDir, 'modelSpec.mat'), 'matlabbatch');
    spm_jobman('run', matlabbatch);
    fprintf('\n~~~~~ Model spec done in %.2f minutes\n', toc/60);
    
    
    scans = [num_run1_scans num_run2_scans];
    spm_fmri_concatenate( fullfile(modelDir, 'SPM.mat'), scans);
    
    %%%%%%%%%%%%%%%%%
    %% Estimate
    % Classical
    clear matlabbatch;
    matlabbatch{1}.spm.stats.fmri_est.spmmat = {fullfile(modelDir, 'SPM.mat')};
    matlabbatch{1}.spm.stats.fmri_est.write_residuals = 0;
    matlabbatch{1}.spm.stats.fmri_est.method.Classical = 1;
    
    % copy script and produce files into the subject directory
    save( fullfile(modelDir, 'modelEst.mat'), 'matlabbatch');
    spm_jobman('run', matlabbatch);
    fprintf('\n~~~~~ Model estimation done in %.2f minutes\n', toc/60);
    
    
    
    
    
end



end
