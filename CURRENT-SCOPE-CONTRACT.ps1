function Assert-VlsCurrentScope($Qa,$Current){
 $hash='C2732454E84B24F0319EF06E29DB2184C82048A287C95ACEC3C92B777D884768'
 $snapshot='41ff86c3ef090cb089ca83bdf7cd4e2bf202816c';$bundle='75261f922b1d5cdf17d5838f2f7dd02f7fa54b43'
 if($Qa.ArtifactSha256-cne$hash-or$Qa.ArtifactSize-ne996544-or$Qa.SourceSnapshot-cne$snapshot-or$Qa.BundleCommit-cne$bundle-or$Qa.BuildId-cne'5.0-production-20261209-r6'-or$Qa.ExactHashStatus-cne'ScopedPassed'-or$Qa.All21Acceptance-cne'Partial'-or$Qa.FullRuntimePass-isnot[bool]-or$Qa.FullRuntimePass-or$Qa.AtomicRestore-isnot[bool]-or$Qa.AtomicRestore-or$Qa.IndependentReview-cne'NotReviewed'){throw 'CurrentQaIdentityOrScopeInvalid'}
 if($Qa.BasicQa.Platform-cne'W11 24H2'-or-not$Qa.BasicQa.Offline-or$Qa.BasicQa.Account-cne'AdminElevated'-or$Qa.BasicQa.DpiPercent-ne100-or@(Compare-Object @('vi-VN','en-US') @($Qa.BasicQa.Locales)).Count){throw 'UnacceptedBasicScope'}
 $restore=$Qa.InertMachineFolderQa
 $cases=@('Missing','Exact','Mismatch','Partial','Extra','WrongType')
 foreach($set in @('ProductCasesExecutedOnce','CompleteProcessGraphAccepted')){
  if(@($restore.$set).Count-ne6-or@(Compare-Object $cases @($restore.$set)).Count){throw 'WrongOwnSixCaseMembership'}
 }
 if(@($restore.CompleteProcessGraphIncomplete).Count-ne0-or$restore.ObservationStatus-cne'OwnArtifactAuthenticatedInertFolderMachineSixCasesScopedPassed'-or$restore.FullSixCaseProcessGraphPass-isnot[bool]-or-not$restore.FullSixCaseProcessGraphPass-or$restore.InitialAndFinalGraphCount-ne12-or-not$restore.OriginalFailuresPreserved-or-not$restore.NoProductReplay){throw 'OwnSixCaseEvidenceIncomplete'}
 if($Qa.BasicQa.UiFrames-ne18-or$Qa.BasicQa.PdfPages-ne62-or$Qa.BasicQa.TypedNodes-ne28760){throw 'WrongBasicObservationCount'}
 $finding=@($Qa.BasicQa.KnownVisualFindings|Where-Object Id -ceq 'BasicPdfViBrandBadgeAdjacency')
 if($finding.Count-ne1-or$finding[0].Severity-cne'LowCosmetic'){throw 'KnownCosmeticFindingOmitted'}
 if($Qa.FullVerifier.NativeExit-ne0-or$Qa.FullVerifier.Errors-ne0-or$Qa.FullVerifier.Warnings-ne3-or-not$Qa.FullVerifier.ActualElevatedChild){throw 'BuildVerificationNotBound'}
 if($Current.QualityAssurance.RestoreObservationStatus-cne$restore.ObservationStatus){throw 'CurrentRestoreScopeMismatch'}
 foreach($field in @('FullRuntimePass','AtomicRestore')){if($Current.QualityAssurance.$field-isnot[bool]-or$Current.QualityAssurance.$field){throw 'OverstatedCurrentScope'}}
 if($Current.EvidenceClass-cne'Current'-or$Current.EligibleForCurrentRelease-isnot[bool]-or-not$Current.EligibleForCurrentRelease-or$Current.IndependentSecurityReview.Status-cne'NotReviewed'-or$Current.IndependentSecurityReview.CriticalHighClaimAllowed-isnot[bool]-or$Current.IndependentSecurityReview.CriticalHighClaimAllowed){throw 'CurrentAuthorityOrReviewInvalid'}
 if($Qa.Online.PublishedKnowledgeVersion-cne'1.37.0'-or-not$Qa.Online.PreservePublishedKnowledge-or-not$Qa.Online.NoPredecessorOnlineUiEvidenceTransferred){throw 'WrongOnlineKnowledgeScope'}
 if($Qa.Cleanup.ManagerNativeExit-ne0-or$Qa.Cleanup.GuestProbeNativeExit-ne0-or$Qa.Cleanup.IndependentHostReadbackNativeExit-ne0-or-not$Qa.Cleanup.VmOff-or-not$Qa.Cleanup.Offline-or-not$Qa.Cleanup.VhdValidUnattached-or-not$Qa.Cleanup.TemporaryTrustUsersTasksAutologonFilesProcessesAbsent){throw 'CleanupNotClosed'}
 if($Current.BuildId-cne$Qa.BuildId-or$Current.Artifact.Sha256-cne$hash-or$Current.Artifact.SizeBytes-ne996544-or$Current.Source.SourceCommit-cne$snapshot-or$Current.Source.BundleCommit-cne$bundle-or$Current.PublicChannel-cne'Official Self-Signed'-or$Current.TechnicalTrustMode-cne'ManagedSigned'-or$Current.QualityAssurance.FullRuntimePass-or$Current.QualityAssurance.AtomicRestore-or$Current.QualityAssurance.IndependentReview-cne'NotReviewed'-or$Current.QualityAssurance.ExactHashStatus-cne'ScopedPassed'-or$Current.QualityAssurance.All21Acceptance-cne'Partial'-or$Current.QualityAssurance.DpiPercent-ne100-or$Current.QualityAssurance.AccountType-cne'AdminElevated'){throw 'CurrentReleaseScopeMismatch'}
 if($Current.QualityAssurance.PSObject.Properties['AdditionalScopedDpiPercent']-or$Current.QualityAssurance.PSObject.Properties['MixedDpiTour']){throw 'TransferredPredecessorDpiQa'}
}
