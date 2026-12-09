[CmdletBinding()]
param([Parameter(Mandatory=$true)][string]$DatasetPath)
# Read-only measurement of supplied labels, not validation of entitlement/label quality.
$ErrorActionPreference='Stop';Set-StrictMode -Version 2
$file=Get-Item -LiteralPath $DatasetPath -ErrorAction Stop
if($file.PSIsContainer -or $file.Length -le 0 -or $file.Length -gt 16MB){throw 'Dataset size/type invalid.'}
$bytes=[IO.File]::ReadAllBytes($file.FullName)
$dataset=[Text.Encoding]::UTF8.GetString($bytes).TrimStart([char]0xFEFF)|ConvertFrom-Json
if($dataset.SchemaVersion -cne '1.0' -or [string]::IsNullOrWhiteSpace([string]$dataset.DatasetId) -or
    $dataset.DatasetKind -cnotin @('Synthetic','HeldOut') -or $dataset.Rows -isnot [array] -or $dataset.Rows.Count -gt 100000){throw 'Dataset schema invalid.'}
$trainingIds=@($dataset.TrainingCaseIds)
if(@($trainingIds|Where-Object {$_ -isnot [string] -or [string]::IsNullOrWhiteSpace($_)}).Count){throw 'Training IDs invalid.'}
$dimensions=@('Activation','Tampering','Entitlement')
$matrices=@{}
foreach($dimension in $dimensions){$matrices[$dimension]=[ordered]@{Dimension=$dimension;Rows=0;TP=0;TN=0;FP=0;FN=0;UnknownGroundTruth=0;AbstainPositive=0;AbstainNegative=0}}
$keys=New-Object 'Collections.Generic.HashSet[string]' ([StringComparer]::Ordinal)
foreach($row in $dataset.Rows){
    if($row.CaseId -isnot [string] -or [string]::IsNullOrWhiteSpace($row.CaseId) -or $row.CaseId.Length -gt 200 -or
        $row.Dimension -cnotin $dimensions -or $row.Partition -cne 'Evaluation' -or $trainingIds -ccontains $row.CaseId){throw 'Invalid/leaked evaluation identity.'}
    $key=$row.Dimension+'|'+$row.CaseId
    if(-not $keys.Add($key)){throw 'Duplicate evaluation identity.'}
    foreach($field in @('GroundTruth','Prediction')){if($null -ne $row.$field -and $row.$field -isnot [bool]){throw 'Labels must be JSON Boolean or null.'}}
    if($null -ne $row.GroundTruth -and [string]::IsNullOrWhiteSpace([string]$row.GroundTruthReference)){throw 'Known labels require a ground-truth reference.'}
    $m=$matrices[$row.Dimension];$m.Rows++
    if($null -eq $row.GroundTruth){$m.UnknownGroundTruth++;continue}
    if($null -eq $row.Prediction){if($row.GroundTruth){$m.AbstainPositive++}else{$m.AbstainNegative++};continue}
    if($row.GroundTruth){if($row.Prediction){$m.TP++}else{$m.FN++}}
    else{if($row.Prediction){$m.FP++}else{$m.TN++}}
}
function Get-Ratio([double]$Numerator,[double]$Denominator){if($Denominator -le 0){return $null};return ($Numerator/$Denominator)}
$results=@(foreach($dimension in $dimensions){
    $m=$matrices[$dimension];$decided=$m.TP+$m.TN+$m.FP+$m.FN;$known=$decided+$m.AbstainPositive+$m.AbstainNegative
    [pscustomobject][ordered]@{
        Dimension=$dimension;Rows=$m.Rows;TP=$m.TP;TN=$m.TN;FP=$m.FP;FN=$m.FN
        UnknownGroundTruth=$m.UnknownGroundTruth;AbstainPositive=$m.AbstainPositive;AbstainNegative=$m.AbstainNegative
        DecisionCoverage=(Get-Ratio $decided $known)
        Precision=(Get-Ratio $m.TP ($m.TP+$m.FP))
        RecallAmongDecided=(Get-Ratio $m.TP ($m.TP+$m.FN))
        PositiveRecallIncludingAbstention=(Get-Ratio $m.TP ($m.TP+$m.FN+$m.AbstainPositive))
        AccuracyAmongDecided=(Get-Ratio ($m.TP+$m.TN) $decided)
        FalsePositiveRateAmongDecided=(Get-Ratio $m.FP ($m.FP+$m.TN))
        FalseNegativeRateAmongDecided=(Get-Ratio $m.FN ($m.FN+$m.TP))
    }
})
$sha=[Security.Cryptography.SHA256]::Create()
try{$hash=([BitConverter]::ToString($sha.ComputeHash($bytes))).Replace('-','')}finally{$sha.Dispose()}
[pscustomobject][ordered]@{
    SchemaVersion='1.0';DatasetId=$dataset.DatasetId;DatasetKind=$dataset.DatasetKind;DatasetSha256=$hash
    Status=$(if($dataset.Rows.Count){'MeasuredForSuppliedLabelsOnly'}else{'NoEvaluationData'})
    FieldAccuracyEstablished=$false;LabelQualityIndependentlyVerified=$false;Dimensions=$results
    Scope='Only this supplied dataset; synthetic is not field accuracy. Null denominators stay null. No validation of lawful entitlement/labels, fleet representativeness, train-set completeness or independent review.'
}|ConvertTo-Json -Depth 8
