

function Get-ToolComplianceEvidenceProperty {
    param([AllowNull()][object]$InputObject,[string]$Name)
    if ($null -ne $InputObject -and $InputObject.PSObject.Properties[$Name]) { return $InputObject.$Name }
    return $null
}

function Test-ToolComplianceEvidenceTime {
    param([AllowNull()][object]$Value,[DateTimeOffset]$Now=[DateTimeOffset]::UtcNow)
    $text = [string]$Value
    $time = [DateTimeOffset]::MinValue
    if ($text -notmatch '(Z|[+-]\d{2}:\d{2})$' -or
        -not [DateTimeOffset]::TryParse($text,[Globalization.CultureInfo]::InvariantCulture,
            [Globalization.DateTimeStyles]::None,[ref]$time)) { return $false }
    return ($time -le $Now.AddMinutes(5) -and $time -ge $Now.AddHours(-72))
}

function Get-ToolComplianceReportFreshness {
    param([AllowNull()][object]$Client,[AllowNull()][object]$Report,[DateTimeOffset]$Now=[DateTimeOffset]::UtcNow)
    $reason = ''
    $created = Get-ToolComplianceEvidenceProperty $Report 'CreatedAt'
    $observed = Get-ToolComplianceEvidenceProperty $Client 'InventoryObservedAtUtc'
    if ($null -eq $Report) { $reason = 'ReportUnavailable' }
    elseif ([string]::IsNullOrWhiteSpace([string](Get-ToolComplianceEvidenceProperty $Client 'ClientId'))) { $reason = 'ClientIdentityMissing' }
    elseif ([string](Get-ToolComplianceEvidenceProperty $Report 'ClientId') -ne [string](Get-ToolComplianceEvidenceProperty $Client 'ClientId')) { $reason = 'ReportClientMismatch' }
    elseif ([string](Get-ToolComplianceEvidenceProperty $Client 'SynchronizationStatus') -ne 'Current') { $reason = 'InventoryNotSynchronized' }
    elseif (-not (Test-ToolComplianceEvidenceTime (Get-ToolComplianceEvidenceProperty $Client 'LastSeenUtc') $Now)) { $reason = 'LastSeenStaleOrInvalid' }
    elseif (-not (Test-ToolComplianceEvidenceTime $created $Now)) { $reason = 'InventoryStaleOrInvalid' }
    elseif (-not (Test-ToolComplianceEvidenceTime $observed $Now)) { $reason = 'InventoryObservationStaleOrInvalid' }
    elseif ([DateTimeOffset]::Parse([string](Get-ToolComplianceEvidenceProperty $Client 'LastSeenUtc')) -lt ([DateTimeOffset]::Parse([string]$created)).AddMinutes(-5)) { $reason = 'ReportAfterLastSeen' }
    elseif ([Math]::Abs(([DateTimeOffset]::Parse([string]$created,[Globalization.CultureInfo]::InvariantCulture) -
        [DateTimeOffset]::Parse([string]$observed,[Globalization.CultureInfo]::InvariantCulture)).TotalSeconds) -gt 1) { $reason = 'InventoryObservationMismatch' }
    return [pscustomobject]@{Status=$(if($reason){'NeedsReview'}else{'Current'});Reason=$reason;MaximumAgeHours=72;FutureSkewMinutes=5;InventoryObservedAtUtc=[string]$observed}
}

function Get-ToolComplianceScopeCoverage {
    param([AllowNull()][object]$Report,[ValidateSet('Software','Windows','Office')][string]$Scope,[DateTimeOffset]$Now=[DateTimeOffset]::UtcNow)
    $metadata = if ($Scope -eq 'Software') { Get-ToolComplianceEvidenceProperty $Report 'SoftwareInventoryCoverage' }
        else { Get-ToolComplianceEvidenceProperty (Get-ToolComplianceEvidenceProperty $Report 'ProductInventoryCoverage') $Scope }
    $reason = 'CoverageMetadataMissing'
    $status = 'Partial'
    if ($null -ne $metadata) {
        $reported = [string](Get-ToolComplianceEvidenceProperty $metadata 'CoverageStatus')
        $reason = 'CollectionCoverageIncomplete'
        if ($reported -eq 'Failed') { $status='Failed' }
        elseif ($reported -eq 'Complete') {
            $complete = Get-ToolComplianceEvidenceProperty $metadata 'CompleteMachineRead'
            $collected = Get-ToolComplianceEvidenceProperty $metadata 'CollectedAtUtc'
            $created = Get-ToolComplianceEvidenceProperty $Report 'CreatedAt'
            if (-not (Test-ToolComplianceEvidenceTime $collected $Now) -or -not (Test-ToolComplianceEvidenceTime $created $Now)) { $reason='CollectionTimeStaleOrInvalid' }
            elseif ([DateTimeOffset]::Parse([string]$collected) -gt ([DateTimeOffset]::Parse([string]$created)).AddMinutes(5)) { $reason='CollectionTimeAfterReport' }
            elseif ($complete -isnot [bool] -or -not $complete) { $reason='MachineCoverageUnverified' }
            else {
                $sources = @(Get-ToolComplianceEvidenceProperty $metadata 'SourceCoverage')
                $required = if($Scope -eq 'Software'){@('Registry','Appx','Shortcut','PackageManager','VendorRegistration','PortableDiscovery')}else{@($Scope)}
                $valid = ($sources.Count -eq @($required).Count)
                foreach($name in $required) {
                    $rows = @($sources | Where-Object { [string](Get-ToolComplianceEvidenceProperty $_ 'Source') -eq $name })
                    if($rows.Count -ne 1) { $valid=$false; continue }
                    $row=$rows[0]
                    foreach($flag in @('Requested','Cancelled','LimitReached','InstrumentationComplete')){
                        $value=Get-ToolComplianceEvidenceProperty $row $flag
                        $expected=$flag -in @('Requested','InstrumentationComplete')
                        if($value -isnot [bool] -or $value -ne $expected){$valid=$false}
                    }
                    $errors=Get-ToolComplianceEvidenceProperty $row 'ErrorCount'
                    $skipped=Get-ToolComplianceEvidenceProperty $row 'SkippedCount'
                    $timedOut=Get-ToolComplianceEvidenceProperty $row 'TimedOut'
                    if([string](Get-ToolComplianceEvidenceProperty $row 'Status') -ne 'Complete' -or
                        -not (Test-ToolComplianceZeroCounter $errors) -or -not (Test-ToolComplianceZeroCounter $skipped) -or
                        $timedOut -isnot [bool] -or $timedOut) { $valid=$false }
                }
                $omitted=Get-ToolComplianceEvidenceProperty $metadata 'OmittedCount'
                if($Scope -eq 'Software' -and (-not (Test-ToolComplianceZeroCounter $omitted))) { $valid=$false }
                if($valid) { $status='Complete';$reason='' } else { $reason='SourceCoverageUnverified' }
            }
        }
    }
    return [pscustomobject]@{Status=$status;Reason=$reason}
}

function Test-ToolComplianceZeroCounter {
    param([AllowNull()][object]$Value)
    return (($Value -is [int] -or $Value -is [long] -or $Value -is [uint32] -or $Value -is [uint64]) -and $Value -eq 0)
}

function New-ToolInventorySourceTelemetry {
    param([string]$Source,[bool]$Requested)
    
    return [pscustomobject][ordered]@{
        Source=$Source; Requested=$Requested; Status=$(if($Requested){'Partial'}else{'NotRequested'})
        Reason=$(if($Requested){'BoundedCollectorCompletenessUnverified'}else{'SourceNotRequested'})
        RecordCount=0; ErrorCount=0; AccessDeniedCount=0; SkippedCount=0
        SkippedProfileCount=$null; TimedOut=$false; Cancelled=$false; LimitReached=$false
        InstrumentationComplete=$false; StartedAtUtc=[DateTime]::UtcNow.ToString('o'); CompletedAtUtc=''
        Traversal=@(); ProcessAttempts=@()
    }
}

function Add-ToolInventoryReadFailure {
    param([AllowNull()][object]$Telemetry,[AllowNull()][object]$Failure)
    if($null -eq $Telemetry){return}
    $Telemetry.ErrorCount++
    $cursor=if($Failure -is [Management.Automation.ErrorRecord]){$Failure.Exception}else{$Failure}
    while($null -ne $cursor){
        if($cursor -is [UnauthorizedAccessException]){$Telemetry.AccessDeniedCount++;break}
        $cursor=$cursor.InnerException
    }
}

function Add-ToolInventoryTraversalTelemetry {
    param([AllowNull()][object]$Telemetry,[object[]]$Observations=@())
    if($null -eq $Telemetry){return}
    $Telemetry.Traversal=@($Telemetry.Traversal)+@($Observations)
    foreach($row in $Observations){
        $Telemetry.ErrorCount += [int]$row.ErrorCount + [int]$row.AccessDeniedCount
        $Telemetry.AccessDeniedCount += [int]$row.AccessDeniedCount
        $Telemetry.SkippedCount += [int]$row.ExcludedCount + [int]$row.ReparseCount + [int]$row.DepthLimitedCount + [int]$row.ChildDirectoryLimitedCount
        if($row.Status -eq 'Skipped'){$Telemetry.SkippedCount++}
        if($row.ReasonCodes -contains 'RootTimeout' -or $row.ReasonCodes -contains 'RegexTimeout'){$Telemetry.TimedOut=$true}
        if($row.Status -eq 'Cancelled'){$Telemetry.Cancelled=$true}
        if(@($row.ReasonCodes | Where-Object {$_ -in @('DepthLimit','ChildDirectoryLimit','ResultLimit','GlobalResultLimit')}).Count){$Telemetry.LimitReached=$true}
    }
}

function Receive-ToolInventoryOutputChunks($Capture,$State) {
    for ($chunk=0; $chunk -lt 16 -and -not $State.End -and -not $Capture.Overflow; $chunk++) {
        if ($null -eq $State.Pending) {
            $size=[int][Math]::Min($State.Buffer.Length,$MaximumOutputCharacters-$Capture.Total+1)
            $State.Pending=$State.Reader.ReadAsync($State.Buffer,0,$size)
        }
        if (-not $State.Pending.IsCompleted) { return }
        $count=$State.Pending.GetAwaiter().GetResult()
        $State.Pending=$null
        if ($count -eq 0) { $State.End=$true; return }
        $keep=[int][Math]::Min($count,$MaximumOutputCharacters-$Capture.Total)
        if ($keep -gt 0) { [void]$State.Text.Append($State.Buffer,0,$keep); $Capture.Total+=$keep }
        if ($keep -lt $count) { $Capture.Overflow=$true; return }
    }
}
function Invoke-ToolInventoryBoundedProcess {
    param([Parameter(Mandatory=$true)][string]$FilePath,[string]$Arguments='',
        [ValidateRange(1,60)][int]$CommandTimeoutSeconds=25,
        [ValidateRange(1024,1048576)][int]$MaximumOutputCharacters=262144,
        [Threading.CancellationToken]$CancellationToken=[Threading.CancellationToken]::None)

    $watch=[Diagnostics.Stopwatch]::StartNew()
    $startedAt=[DateTime]::UtcNow.ToString('o')
    $status='Error';$reason='ProcessStartFailed';$output='';$exitCode=-1
    $capture=@{Total=0;Overflow=$false};$stdout=$null;$stderr=$null;$terminationConfirmed=$false
    $startInfo = New-Object Diagnostics.ProcessStartInfo
    $startInfo.FileName = $FilePath
    $startInfo.Arguments = $Arguments
    $startInfo.StandardOutputEncoding = [Text.Encoding]::UTF8
    $startInfo.StandardErrorEncoding = [Text.Encoding]::UTF8
    $startInfo.UseShellExecute = $false
    $startInfo.CreateNoWindow = $true
    $startInfo.RedirectStandardOutput = $true
    $startInfo.RedirectStandardError = $true
    $process = New-Object Diagnostics.Process
    $process.StartInfo = $startInfo
    try {
        if ($CancellationToken.IsCancellationRequested) { $status='Cancelled';$reason='CancellationRequested';return }
        if (-not $process.Start()) { throw 'cscript.exe did not start.' }
        $stdout=@{Reader=$process.StandardOutput;Buffer=(New-Object char[] 4096);Text=[Text.StringBuilder]::new();Pending=$null;End=$false}
        $stderr=@{Reader=$process.StandardError;Buffer=(New-Object char[] 4096);Text=[Text.StringBuilder]::new();Pending=$null;End=$false}
        $status='Completed';$reason='ProcessExited'
        while ($true) {
            Receive-ToolInventoryOutputChunks $capture $stdout
            Receive-ToolInventoryOutputChunks $capture $stderr
            if ($capture.Overflow) { $status='OutputLimit';$reason='OutputCharacterLimit';break }
            if ($CancellationToken.IsCancellationRequested) { $status='Cancelled';$reason='CancellationRequested';break }
            if ($watch.ElapsedMilliseconds -ge $CommandTimeoutSeconds*1000) { $status='Timeout';$reason='CommandTimeout';break }
            if ($process.WaitForExit(20)) { break }
        }
        if ($status -ne 'Completed') {
            try { if (-not $process.HasExited) { $process.Kill() } } catch {}
            try { [void]$process.WaitForExit(3000) } catch {}
        }
        
        $drain=[Diagnostics.Stopwatch]::StartNew()
        while (-not $capture.Overflow -and (-not $stdout.End -or -not $stderr.End) -and $drain.ElapsedMilliseconds -lt 1000) {
            Receive-ToolInventoryOutputChunks $capture $stdout
            Receive-ToolInventoryOutputChunks $capture $stderr
            if ($CancellationToken.IsCancellationRequested -and $status -eq 'Completed') { $status='Cancelled';$reason='CancellationRequested';break }
            if (-not $stdout.End -or -not $stderr.End) { [Threading.Thread]::Sleep(10) }
        }
        if ($capture.Overflow -and $status -eq 'Completed') { $status='OutputLimit';$reason='OutputCharacterLimit' }
        elseif ((-not $stdout.End -or -not $stderr.End) -and $status -eq 'Completed') { $status='Error';$reason='OutputDrainIncomplete' }
        if ($process.HasExited) { $exitCode=[int]$process.ExitCode }
        if ($status -eq 'Completed' -and $exitCode -ne 0) { $status='Error';$reason='NonzeroExit' }
    } catch {
        $status='Error';$reason='ProcessReadFailed'
    } finally {
        try {
            if ($process.Id -gt 0) {
                if (-not $process.HasExited) { $process.Kill(); [void]$process.WaitForExit(3000) }
                $terminationConfirmed=$process.HasExited
            }
        } catch {}
        if ($stdout -and $stderr) {
            $output=($stdout.Text.ToString()+"`n"+$stderr.Text.ToString()).Trim()
            if ($output.Length -gt $MaximumOutputCharacters) { $output=$output.Substring(0,$MaximumOutputCharacters) }
        }
        $watch.Stop()
        foreach($streamState in @($stdout,$stderr)) { if ($streamState) { try { $streamState.Reader.Dispose() } catch {} } }
        $process.Dispose()
        
        
        [pscustomobject]@{
            Output=$output;TimedOut=($status -eq 'Timeout');Cancelled=($status -eq 'Cancelled');ExitCode=$exitCode
            Status=$status;ReasonCode=$reason;Operation='InventoryReadOnly';StartedAtUtc=$startedAt
            CompletedAtUtc=[DateTime]::UtcNow.ToString('o');DurationMs=$watch.ElapsedMilliseconds
            CapturedCharacters=$capture.Total;MaximumOutputCharacters=$MaximumOutputCharacters;OutputLimitReached=$capture.Overflow;ProcessTerminationConfirmed=$terminationConfirmed
        }
    }
}


function Add-ToolInventoryProcessTelemetry {
    param([AllowNull()][object]$Telemetry,[Parameter(Mandatory=$true)][object]$Result)
    if($null -eq $Telemetry){return}
    $Telemetry.ProcessAttempts+=@([pscustomobject]@{
        Status=$Result.Status;ReasonCode=$Result.ReasonCode;ExitCode=$Result.ExitCode
        DurationMs=$Result.DurationMs;CapturedCharacters=$Result.CapturedCharacters
        ProcessTerminationConfirmed=$Result.ProcessTerminationConfirmed
    })
    if($Result.Status -ne 'Completed'){$Telemetry.ErrorCount++}
    if($Result.TimedOut){$Telemetry.TimedOut=$true}
    if($Result.Cancelled){$Telemetry.Cancelled=$true}
    if($Result.OutputLimitReached){$Telemetry.LimitReached=$true}
}

function Test-ToolInventoryPath {
    param([AllowNull()][string]$LiteralPath,[string]$PathType='Container',[AllowNull()][object]$Telemetry)
    if([string]::IsNullOrWhiteSpace($LiteralPath)){return $false}
    try { return [bool](Test-Path -LiteralPath $LiteralPath -PathType $PathType -ErrorAction Stop) }
    catch {Add-ToolInventoryReadFailure $Telemetry $_;return $false}
}

function Get-ToolInventoryEntries {
    param([string]$LiteralPath,[string]$Filter='*',[switch]$Directory,[switch]$File,[int]$Maximum=500,[AllowNull()][object]$Telemetry)
    $readErrors=@()
    $entries=@(Get-ChildItem -LiteralPath $LiteralPath -Filter $Filter -Directory:$Directory -File:$File -Force -ErrorAction SilentlyContinue -ErrorVariable readErrors | Select-Object -First ($Maximum+1))
    foreach($failure in $readErrors){Add-ToolInventoryReadFailure $Telemetry $failure}
    if($entries.Count -gt $Maximum -and $Telemetry){$Telemetry.LimitReached=$true;$Telemetry.SkippedCount++}
    return @($entries | Select-Object -First $Maximum)
}

function New-ToolComplianceProductScopeCoverage {
    param([ValidateSet('Windows','Office')][string]$Scope,[int]$RecordCount,[AllowNull()][object]$Telemetry)
    return [pscustomobject][ordered]@{
        SchemaVersion='1.0';CoverageStatus='Partial';CompleteMachineRead=$false
        CoverageReason='LicensingProviderOnlyInstallationCompletenessUnverified'
        CollectedAtUtc=[string](Get-ToolComplianceEvidenceProperty $Telemetry 'CompletedAtUtc')
        SourceCoverage=@([pscustomobject]@{
            Source=$Scope;Status='Partial';RecordCount=$RecordCount
            ErrorCount=(Get-ToolComplianceEvidenceProperty $Telemetry 'ErrorCount')
            SkippedCount=$null;TimedOut=$null
            Reason='PartialProductKeyLicensingProductsOnly'
        })
    }
}
