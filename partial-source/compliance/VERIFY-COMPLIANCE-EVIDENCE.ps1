[CmdletBinding()]
param([string]$SourceDirectory='')
$ErrorActionPreference='Stop'
Set-StrictMode -Version 2
if([string]::IsNullOrWhiteSpace($SourceDirectory)){$SourceDirectory=$PSScriptRoot}
. (Join-Path $SourceDirectory 'Tool-ComplianceEvidence.ps1')
$script:Checks=0
function Assert-Evidence {param([bool]$Condition,[string]$Message) if(-not $Condition){throw $Message};$script:Checks++}
$now=[DateTimeOffset]::UtcNow
$time=$now.ToString('o')
$id=[Guid]::NewGuid().ToString('N')
$client=[pscustomobject]@{ClientId=$id;SynchronizationStatus='Current';LastSeenUtc=$time;InventoryObservedAtUtc=$time}
$source=[pscustomobject]@{Source='Windows';Status='Complete';ErrorCount=0;SkippedCount=0;TimedOut=$false;Requested=$true;Cancelled=$false;LimitReached=$false;InstrumentationComplete=$true}
$meta=[pscustomobject]@{CoverageStatus='Complete';CompleteMachineRead=$true;CollectedAtUtc=$time;SourceCoverage=@($source)}
$report=[pscustomobject]@{ClientId=$id;CreatedAt=$time;ProductInventoryCoverage=[pscustomobject]@{Windows=$meta}}
Assert-Evidence ((Get-ToolComplianceReportFreshness $client $report $now).Status -eq 'Current') 'Fresh positive failed'
Assert-Evidence ((Get-ToolComplianceScopeCoverage $report Windows $now).Status -eq 'Complete') 'Complete positive failed'
foreach($bad in @('', 'garbage',$now.AddHours(-73).ToString('o'),$now.AddMinutes(6).ToString('o'),$now.ToString('yyyy-MM-ddTHH:mm:ss'))){
    foreach($property in @('LastSeenUtc','InventoryObservedAtUtc')){
        $saved=$client.$property;$client.$property=$bad
        Assert-Evidence ((Get-ToolComplianceReportFreshness $client $report $now).Status -ne 'Current') ('Accepted invalid '+$property)
        $client.$property=$saved
    }
    $report.CreatedAt=$bad
    Assert-Evidence ((Get-ToolComplianceReportFreshness $client $report $now).Status -ne 'Current') 'Accepted invalid report time'
    $report.CreatedAt=$time
    $meta.CollectedAtUtc=$bad
    Assert-Evidence ((Get-ToolComplianceScopeCoverage $report Windows $now).Status -ne 'Complete') 'Accepted invalid collection time'
    $meta.CollectedAtUtc=$time
}
foreach($sync in @('','PendingInventoryRefresh','Stale','Unknown')){
    $client.SynchronizationStatus=$sync
    Assert-Evidence ((Get-ToolComplianceReportFreshness $client $report $now).Status -ne 'Current') 'Accepted unsynchronized client'
}
$client.SynchronizationStatus='Current'
$report.ClientId=[Guid]::NewGuid().ToString('N')
Assert-Evidence ((Get-ToolComplianceReportFreshness $client $report $now).Status -ne 'Current') 'Wrong client accepted'
$report.ClientId=$id
$client.InventoryObservedAtUtc=$now.AddMinutes(-1).ToString('o')
Assert-Evidence ((Get-ToolComplianceReportFreshness $client $report $now).Reason -eq 'InventoryObservationMismatch') 'Report/record timestamp mismatch accepted'
$client.InventoryObservedAtUtc=$time
foreach($field in @('ErrorCount','SkippedCount')){
    foreach($bad in @($null,1,-1,'0')){
        $source.$field=$bad
        Assert-Evidence ((Get-ToolComplianceScopeCoverage $report Windows $now).Status -ne 'Complete') ('Bad counter accepted: '+$field)
    }
    $source.$field=0
}
foreach($bad in @($null,$true,'false')){
    $source.TimedOut=$bad
    Assert-Evidence ((Get-ToolComplianceScopeCoverage $report Windows $now).Status -ne 'Complete') 'Timeout/unverified timeout accepted'
}
$source.TimedOut=$false
foreach($bad in @($null,$false,'true')){
    $meta.CompleteMachineRead=$bad
    Assert-Evidence ((Get-ToolComplianceScopeCoverage $report Windows $now).Status -ne 'Complete') 'Admin-like truthy flag accepted'
}
$meta.CompleteMachineRead=$true
Assert-Evidence ((Get-ToolComplianceScopeCoverage $report Office $now).Status -eq 'Partial') 'Missing Office coverage defaulted Complete'
Assert-Evidence ((Get-ToolComplianceScopeCoverage $report Software $now).Status -eq 'Partial') 'Missing software coverage defaulted Complete'
Assert-Evidence ((Get-ToolComplianceScopeCoverage $report Windows $now).Status -eq 'Complete') 'Restored valid control failed'
foreach($bad in @($false,$true,[double]0,[decimal]0,[datetime]::MinValue)){
    $source.ErrorCount=$bad
    Assert-Evidence ((Get-ToolComplianceScopeCoverage $report Windows $now).Status -ne 'Complete') 'Boolean/float counter accepted'
}
$source.ErrorCount=0
$meta.SourceCoverage=@($source,$source)
Assert-Evidence ((Get-ToolComplianceScopeCoverage $report Windows $now).Reason -eq 'SourceCoverageUnverified') 'Duplicate source accepted'
$meta.SourceCoverage=@($source,[pscustomobject]@{Source='Unexpected';Status='Complete';ErrorCount=0;SkippedCount=0;TimedOut=$false;Requested=$true;Cancelled=$false;LimitReached=$false;InstrumentationComplete=$true})
Assert-Evidence ((Get-ToolComplianceScopeCoverage $report Windows $now).Status -ne 'Complete') 'Extra source accepted'
$meta.SourceCoverage=@($source)
$client.ClientId='';$report.ClientId=''
Assert-Evidence ((Get-ToolComplianceReportFreshness $client $report $now).Reason -eq 'ClientIdentityMissing') 'Missing matching client IDs accepted'
$client.ClientId=$id;$report.ClientId=$id
$client.LastSeenUtc=$now.AddMinutes(-6).ToString('o')
Assert-Evidence ((Get-ToolComplianceReportFreshness $client $report $now).Reason -eq 'ReportAfterLastSeen') 'Report newer than last synchronization accepted'
$client.LastSeenUtc=$time
$meta.CollectedAtUtc=$now.AddMinutes(5).ToString('o');$report.CreatedAt=$now.AddMinutes(-2).ToString('o')
Assert-Evidence ((Get-ToolComplianceScopeCoverage $report Windows $now).Reason -eq 'CollectionTimeAfterReport') 'Collection/report chronology mismatch accepted'
$meta.CollectedAtUtc=$time;$report.CreatedAt=$time
Assert-Evidence ((Get-ToolComplianceScopeCoverage $report Windows $now).Status -eq 'Complete') 'Final valid synthetic control failed'
foreach($flag in @('Requested','Cancelled','LimitReached','InstrumentationComplete')){
    $saved=$source.$flag
    foreach($bad in @($null,'false',(-not $saved))){
        $source.$flag=$bad
        Assert-Evidence ((Get-ToolComplianceScopeCoverage $report Windows $now).Status -ne 'Complete') ('Unverified/limited source flag accepted: '+$flag)
    }
    $source.$flag=$saved
}
Assert-Evidence ((Get-ToolComplianceScopeCoverage $report Windows $now).Status -eq 'Complete') 'Final explicit flag positive failed'
Write-Output ('COMPLIANCE-EVIDENCE: PASS ({0} policy assertions; synthetic, not field accuracy)' -f $script:Checks)
