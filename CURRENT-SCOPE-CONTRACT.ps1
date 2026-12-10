function Assert-VlsLocales($Value){
 if($Value -isnot [array] -or $Value.Count-ne2 -or @($Value|Where-Object {$_ -is [string] -and $_ -ceq 'vi-VN'}).Count-ne1 -or @($Value|Where-Object {$_ -is [string] -and $_ -ceq 'en-US'}).Count-ne1){throw 'Expected exact VI/EN locale set'}
}
function Assert-VlsLimitedScope($Value){
 if($Value.All21Acceptance-cne'Partial'-or$Value.FullRuntimePass-isnot[bool]-or$Value.FullRuntimePass-or$Value.AtomicRestore-isnot[bool]-or$Value.AtomicRestore-or$Value.IndependentReview-cne'NotReviewed'){throw 'Overstated scoped QA'}
}
function Assert-VlsTrue($Value,[string]$Name){
 if($Value.$Name -isnot [bool] -or -not $Value.$Name){throw ('Missing true QA gate: '+$Name)}
}
function Assert-VlsFalse($Value,[string]$Name){
 if($Value.$Name -isnot [bool] -or $Value.$Name){throw ('Overstated or missing false QA field: '+$Name)}
}
function Assert-VlsExactIdentity($Value){
 if($Value.SchemaVersion-cne'1.0'-or$Value.Result-cne'ScopedRuntimeAndPrivacyQaAccepted'-or$Value.ArtifactSha256-cne'361BD31087467989A04013D082A6508EA086119F7C91B544D7919EF133CCB174'-or$Value.ArtifactSize-isnot[int]-or$Value.ArtifactSize-ne992960-or$Value.BuildId-cne'5.0-production-20261210-r6'-or$Value.SourceSnapshot-cne'5f3e5ad83ebb3e281d9b8a829a126f90b9846403'-or$Value.BundleCommit-cne'ba50b9d8991cdecf37f32db996e25b1cbfadd328'){throw 'Exact QA identity differs'}
 Assert-VlsLimitedScope $Value
 Assert-VlsLocales $Value.Locales
 Assert-VlsTrue $Value CleanRestoreBoth
 Assert-VlsFalse $Value PredecessorEvidenceTransferred
 if($Value.NativeTerminalSha256-isnot[string]-or$Value.NativeTerminalSha256-cne'F46C194C16E5D12F75CC0F4ABA22060DE17758B670BF811803880A574483C419'){throw 'Native terminal digest missing'}
}
function Assert-VlsKeys($Value,[string[]]$Keys){
 if($null-eq$Value-or@(Compare-Object $Keys @($Value.PSObject.Properties.Name) -CaseSensitive).Count){throw 'QA fields differ from fixed contract'}
}
function Assert-VlsScopedReceipt($Value){
 Assert-VlsKeys $Value @('SchemaVersion','Result','ArtifactSha256','ArtifactSize','BuildId','SourceSnapshot','BundleCommit','NativeTerminalSha256','CleanRestoreBoth','RealGuiViEnPassed','ExactPayloadPrivacyViEnPassed','SealedCasesAudited','VisualAndAllPdfPagesReviewed','LocalReportsAnonymous','PredecessorEvidenceTransferred','All21Acceptance','FullRuntimePass','AtomicRestore','IndependentReview','Locales','PrivateEvidenceIndexSha256')
 Assert-VlsExactIdentity $Value
 foreach($n in 'RealGuiViEnPassed','ExactPayloadPrivacyViEnPassed','SealedCasesAudited','VisualAndAllPdfPagesReviewed'){Assert-VlsTrue $Value $n}
 Assert-VlsFalse $Value LocalReportsAnonymous
 if($Value.PrivateEvidenceIndexSha256-isnot[string]-or$Value.PrivateEvidenceIndexSha256-cnotmatch'^[A-F0-9]{64}$'){throw 'Private evidence index digest missing'}
}
function Assert-VlsNativeSummary($Value,[int[]]$Warnings){
 Assert-VlsKeys $Value @('NativeExit','Errors','Warnings')
 if($Value.NativeExit-isnot[int]-or$Value.Errors-isnot[int]-or$Value.Warnings-isnot[int]-or$Value.NativeExit-ne0-or$Value.Errors-ne0-or$Value.Warnings -notin $Warnings){throw 'Recovered native verification evidence differs'}
}
function Assert-VlsCurrentScope($Qa,$Current){
 Assert-VlsKeys $Qa @('SchemaVersion','Result','ArtifactSha256','ArtifactSize','BuildId','SourceSnapshot','BundleCommit','ExactHashStatus','All21Acceptance','FullRuntimePass','AtomicRestore','IndependentReview','CleanRestoreBoth','Locales','RuntimeReceiptSha256','RestoreObservationStatus','PredecessorEvidenceTransferred','PrivacyScope','NativeTerminalSha256','NativePinsSha256','FullVerifier','DistributionVerifier')
 Assert-VlsExactIdentity $Qa
 if($Qa.ExactHashStatus-cne'ScopedPassed'-or$Qa.RuntimeReceiptSha256-isnot[string]-or$Qa.RuntimeReceiptSha256-cnotmatch'^[A-F0-9]{64}$'-or$Qa.NativePinsSha256-isnot[string]-or$Qa.NativePinsSha256-cnotmatch'^[A-F0-9]{64}$'-or$Qa.RestoreObservationStatus-cne'NotRunForThisArtifact'-or$Qa.PrivacyScope-cne'ExactPayloadViEnMaskedLocalNotAnonymousAndMinimizedSupport'){throw 'Invalid cleanup, privacy or product-restore scope'}
 $summary=$Current.QualityAssurance
 Assert-VlsLimitedScope $summary
 Assert-VlsLocales $summary.Locales
 Assert-VlsTrue $summary CleanRestoreBoth
 if($summary.ExactHashStatus-cne$Qa.ExactHashStatus-or$summary.PrivacyScope-cne$Qa.PrivacyScope-or$summary.RestoreObservationStatus-cne$Qa.RestoreObservationStatus-or$summary.EvidenceFile-cne'QA-EVIDENCE.json'){throw 'Current QA scope differs'}
 Assert-VlsTrue $Current EligibleForCurrentRelease
 Assert-VlsFalse $Current.IndependentSecurityReview CriticalHighClaimAllowed
 if($Current.EvidenceClass-cne'Current'-or$Current.Artifact.Sha256-cne$Qa.ArtifactSha256-or$Current.Artifact.SizeBytes-ne$Qa.ArtifactSize-or$Current.BuildId-cne$Qa.BuildId-or$Current.Source.SourceCommit-cne$Qa.SourceSnapshot-or$Current.Source.BundleCommit-cne$Qa.BundleCommit-or$Current.IndependentSecurityReview.Status-cne'NotReviewed'){throw 'Current scope/source/review differs'}
 Assert-VlsNativeSummary $Qa.FullVerifier @(3)
 Assert-VlsNativeSummary $Qa.DistributionVerifier @(0,1)
}
