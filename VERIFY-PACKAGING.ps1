param([string]$DistributionDirectory=$PSScriptRoot)
$ErrorActionPreference='Stop'
function Assert-VlsUpdateNotesFields($Original,$Corrected){
 $names=@($Original.PSObject.Properties.Name|Sort-Object);$other=@($Corrected.PSObject.Properties.Name|Sort-Object)
 if(@(Compare-Object $names $other).Count){throw 'Update overlay property set changed'}
 foreach($n in $names){if($n-cne'Changes'){
  if((ConvertTo-Json -InputObject $Original.$n -Depth 30 -Compress)-cne(ConvertTo-Json -InputObject $Corrected.$n -Depth 30 -Compress)){throw ('Update overlay changed forbidden field '+$n)}
 }}
 if(@(Compare-Object @('en-US','vi-VN') @($Corrected.Changes.PSObject.Properties.Name)).Count){throw 'Wrong overlay locales'}
 foreach($locale in 'vi-VN','en-US'){
  $before=@($Original.Changes.$locale);$after=@($Corrected.Changes.$locale)
  if($before.Count-ne22-or$after.Count-ne20-or([string]::Join(' ',[string[]]$before))-cne([string]::Join(' ',[string[]]$after))){throw 'Overlay must regroup all original text, not add/drop content'}
  foreach($v in $after){if($v-isnot[string]-or[string]::IsNullOrWhiteSpace($v)-or$v.Length-gt400-or$v-match '[\r\n]'){throw 'Invalid corrected update note'}}
 }
}
function Assert-VlsSignedUpdateNotesOverlay([string]$Root,$Record){
 if($Record.UpdateManifestMode-cne'PostQaHumanReadableUpdateNotesOnly'){throw 'UnknownUpdateManifestMode'}
 $overlay=$Record.UpdateNotesOverlay
 if($overlay.OriginalManifestSha256-cne'1AB4EDBF7CA298BFDB34473FF76E518B5A8DBD7196304887A4BA01B942074EDE'-or$overlay.OriginalSignatureSha256-cne'1098150D843B7C0621C67D848E17F24B4F68F7DA5AF0C71D4455390D1138BB59'){throw 'OriginalAcceptedUpdatePinsDiffer'}
 if($overlay.Role-cne'PostQaHumanReadableUpdateNotesOnly'-or$overlay.OriginalArtifactSha256-cne$Record.ArtifactSha256){throw 'Wrong update overlay role/artifact'}
 [byte[]]$original=[Convert]::FromBase64String($overlay.OriginalManifestBase64)
 [byte[]]$sig=[Convert]::FromBase64String($overlay.OriginalSignatureBase64)
 $sha=[Security.Cryptography.SHA256]::Create()
 try{$oldHash=([BitConverter]::ToString($sha.ComputeHash($original))).Replace('-','');$sigHash=([BitConverter]::ToString($sha.ComputeHash($sig))).Replace('-','')}finally{$sha.Dispose()}
 if($oldHash-cne$overlay.OriginalManifestSha256-or$sigHash-cne$overlay.OriginalSignatureSha256){throw 'Original overlay hashes differ'}
 $cms=[Security.Cryptography.Pkcs.SignedCms]::new([Security.Cryptography.Pkcs.ContentInfo]::new($original),$true);$cms.Decode($sig)
 if($cms.SignerInfos.Count-ne1-or$cms.SignerInfos[0].DigestAlgorithm.Value-cne'2.16.840.1.101.3.4.2.1'){throw 'Original update CMS invalid'}
 $sha=[Security.Cryptography.SHA256]::Create();try{$pin=([BitConverter]::ToString($sha.ComputeHash($cms.SignerInfos[0].Certificate.RawData))).Replace('-','')}finally{$sha.Dispose()}
 if($pin-cne'A42B00D863D4770B47F21FFF756545249D58DD59691AD9E05C02048C104F9FC9'){throw 'Original update signer differs'};$cms.CheckSignature($true)
 if((Get-FileHash -LiteralPath (Join-Path $Root 'update-manifest-v1.json')).Hash-cne$overlay.CorrectedManifestSha256){throw 'Corrected overlay hash differs'}
 $a=[Text.Encoding]::UTF8.GetString($original).TrimStart([char]0xfeff)|ConvertFrom-Json
 $c=Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $Root 'update-manifest-v1.json')|ConvertFrom-Json
 Assert-VlsUpdateNotesFields $a $c
}

try {
 $root=[IO.Path]::GetFullPath($DistributionDirectory).TrimEnd('\')
 Add-Type -AssemblyName System.Security
 $path=Join-Path $root 'PACKAGING-CONTEXT.json'
 $cms=[Security.Cryptography.Pkcs.SignedCms]::new([Security.Cryptography.Pkcs.ContentInfo]::new([IO.File]::ReadAllBytes($path)),$true)
 $cms.Decode([IO.File]::ReadAllBytes(($path+'.p7s')))
 if($cms.SignerInfos.Count -ne 1){throw 'Packaging signer count invalid'}
 $sha=[Security.Cryptography.SHA256]::Create()
 try{$pin=([BitConverter]::ToString($sha.ComputeHash($cms.SignerInfos[0].Certificate.RawData))).Replace('-','')}finally{$sha.Dispose()}
 if($pin -cne 'A42B00D863D4770B47F21FFF756545249D58DD59691AD9E05C02048C104F9FC9'){throw 'Packaging signer pin mismatch'}
 if($cms.SignerInfos[0].DigestAlgorithm.Value -cne '2.16.840.1.101.3.4.2.1'){throw 'Packaging signature must use SHA256'}
 $cms.CheckSignature($true)
 $record=Get-Content -LiteralPath $path -Raw -Encoding UTF8|ConvertFrom-Json
 if($record.PackagingRevision -cne '20261209-compliance-c95c-scoped-notes-r1' -or -not $record.ExecutableUnchanged){throw 'Unexpected packaging revision'}
 $listed=New-Object 'Collections.Generic.HashSet[string]' ([StringComparer]::OrdinalIgnoreCase)
 foreach($row in @($record.StableDistributionFiles)+@($record.PackagingFiles)){
  $name=[string]$row.Path
  if([IO.Path]::GetFileName($name) -cne $name -or $name -match '[:/\\]' -or $name -in @('.','..') -or -not $listed.Add($name)){throw 'Unsafe/duplicate packaging member'}
  $file=Get-Item -LiteralPath (Join-Path $root $name) -Force
  if($file.PSIsContainer -or ($file.Attributes -band [IO.FileAttributes]::ReparsePoint) -or $file.Length -ne $row.Size -or (Get-FileHash -LiteralPath $file.FullName).Hash -cne $row.Sha256){throw ('Packaging member mismatch: '+$name)}
 }
 foreach($name in @('PACKAGING-CONTEXT.json','PACKAGING-CONTEXT.json.p7s','RELEASE-SHA256SUMS.txt')){if(-not $listed.Add($name)){throw 'Reserved packaging member duplicated'}}
 foreach($file in Get-ChildItem -LiteralPath $root -Force){if($file.PSIsContainer -or ($file.Attributes -band [IO.FileAttributes]::ReparsePoint) -or -not $listed.Contains($file.Name)){throw ('Unexpected packaging member: '+$file.Name)}}
 if(@(Get-ChildItem -LiteralPath $root -Force).Count -ne $listed.Count){throw 'Packaging member count mismatch'}
 $release=Get-Content -LiteralPath (Join-Path $root 'RELEASE-MANIFEST.json') -Raw -Encoding UTF8|ConvertFrom-Json
 $provenance=Get-Content -LiteralPath (Join-Path $root 'OFFICIAL-PROVENANCE-v1.json') -Raw -Encoding UTF8|ConvertFrom-Json
 if($release.Artifacts[0].Sha256 -cne $record.ArtifactSha256 -or $provenance.SourceSnapshotCommit -cne $record.SourceSnapshot){throw 'Packaging artifact/source identity mismatch'}
 if((Get-FileHash -LiteralPath (Join-Path $root 'VietLicenSure-v5.0.exe')).Hash -cne $record.ArtifactSha256){throw 'Executable changed'}
 if($record.UpdateManifestMode-ceq'UnchangedAcceptedBuild'){
  if($record.PSObject.Properties['UpdateNotesOverlay']){throw 'UnexpectedUpdateOverlay'}
  foreach($pair in @(@('update-manifest-v1.json','1AB4EDBF7CA298BFDB34473FF76E518B5A8DBD7196304887A4BA01B942074EDE'),@('update-manifest-v1.json.p7s','1098150D843B7C0621C67D848E17F24B4F68F7DA5AF0C71D4455390D1138BB59'))){
   $binding=@($record.StableDistributionFiles|Where-Object Path -ceq $pair[0]);if($binding.Count-ne1-or$binding[0].Sha256-cne$pair[1]-or(Get-FileHash -LiteralPath (Join-Path $root $pair[0])).Hash-cne$pair[1]){throw 'AcceptedUpdateBytesChanged'}
  }
 }else{Assert-VlsSignedUpdateNotesOverlay $root $record}
 . (Join-Path $root 'CURRENT-SCOPE-CONTRACT.ps1')
 $qa=Get-Content -LiteralPath (Join-Path $root 'QA-EVIDENCE.json') -Raw -Encoding UTF8|ConvertFrom-Json
 $current=Get-Content -LiteralPath (Join-Path $root 'CURRENT-RELEASE.json') -Raw -Encoding UTF8|ConvertFrom-Json
 Assert-VlsCurrentScope $qa $current
 if($record.QaEvidenceSha256-cne(Get-FileHash -LiteralPath (Join-Path $root 'QA-EVIDENCE.json')).Hash-or$current.QualityAssurance.EvidenceSha256-cne$record.QaEvidenceSha256){throw 'QaEvidenceBindingMismatch'}

 & powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File (Join-Path $root 'VERIFY-DISTRIBUTION.ps1') -DistributionDirectory $root
 if($LASTEXITCODE -ne 0){throw 'Distribution verification failed'}
 'PACKAGING: PASS (pinned CMS, unchanged executable/source, current closed distribution)'
 exit 0
}catch{Write-Error $_;exit 1}
