param([string]$Root=(Split-Path -Parent (Split-Path -Parent $PSScriptRoot)))
$ErrorActionPreference='Stop';Set-StrictMode -Version 2
Add-Type -AssemblyName System.Security
function Check-Cms([string]$Path){
 $cms=[Security.Cryptography.Pkcs.SignedCms]::new([Security.Cryptography.Pkcs.ContentInfo]::new([IO.File]::ReadAllBytes($Path)),$true)
 $cms.Decode([IO.File]::ReadAllBytes($Path+'.p7s'))
 if($cms.SignerInfos.Count-ne1-or$cms.SignerInfos[0].DigestAlgorithm.Value-cne'2.16.840.1.101.3.4.2.1'){throw 'Wrong CMS count/digest'}
 $sha=[Security.Cryptography.SHA256]::Create()
 try{$pin=([BitConverter]::ToString($sha.ComputeHash($cms.SignerInfos[0].Certificate.RawData))).Replace('-','')}finally{$sha.Dispose()}
 if($pin-cne'A42B00D863D4770B47F21FFF756545249D58DD59691AD9E05C02048C104F9FC9'){throw 'Wrong pinned signer'}
 $cms.CheckSignature($true)
}
Check-Cms (Join-Path $Root 'PACKAGING-CONTEXT.json')
$context=Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $Root 'PACKAGING-CONTEXT.json')|ConvertFrom-Json
$onlinePath=Join-Path $Root 'ONLINE-KNOWLEDGE-CONTEXT.json'
$hasOnline=(Test-Path -LiteralPath $onlinePath) -or (Test-Path -LiteralPath ($onlinePath+'.p7s'))
$pairs=@('software-license-catalog-v1.0.json','tool-assistant-knowledge-v1.1.json','update-manifest-v1.json')
foreach($name in $pairs){
 foreach($member in @($name,($name+'.p7s'))){
  $rows=@((@($context.StableDistributionFiles)+@($context.PackagingFiles))|Where-Object Path -CEQ $member)
  $relative=$member
  if($hasOnline-and$name-ceq'tool-assistant-knowledge-v1.1.json'){
   $relative=if($member.EndsWith('.p7s')){'online-knowledge/baseline.json.p7s'}else{'online-knowledge/baseline.json'}
  }
  $path=Join-Path $Root $relative
  if($rows.Count-ne1-or(Get-Item -LiteralPath $path).Length-ne$rows[0].Size-or(Get-FileHash -LiteralPath $path).Hash-cne$rows[0].Sha256){throw ('Payload/signature differs from signed package: '+$member)}
 }
 $documentPath=if($hasOnline-and$name-ceq'tool-assistant-knowledge-v1.1.json'){Join-Path $Root 'online-knowledge/baseline.json'}else{Join-Path $Root $name}
 Check-Cms $documentPath
 $doc=Get-Content -Raw -Encoding UTF8 -LiteralPath $documentPath|ConvertFrom-Json
 switch($name){
  'software-license-catalog-v1.0.json'{if($doc.SchemaVersion-cne'1.0'-or$doc.Products.Count-lt1){throw 'Invalid catalog JSON contract'}}
  'tool-assistant-knowledge-v1.1.json'{if($doc.SchemaVersion-cne'1.1'-or$doc.Entries.Count-lt1){throw 'Invalid knowledge JSON contract'}}
  'update-manifest-v1.json'{foreach($locale in 'vi-VN','en-US'){if(@($doc.Changes.$locale).Count-gt20){throw 'Too many update notes'};foreach($note in $doc.Changes.$locale){if($note-isnot[string]-or[string]::IsNullOrWhiteSpace($note)-or$note.Length-gt400){throw 'Invalid update note'}}};if($doc.SchemaVersion-cne'1.0'-or$doc.DownloadSha256-cne$context.ArtifactSha256-or$doc.DownloadSize-ne$context.ArtifactBytes){throw 'Wrong update artifact contract'}}
 }
}
if($hasOnline){
 Check-Cms $onlinePath
 $online=Get-Content -Raw -Encoding UTF8 -LiteralPath $onlinePath|ConvertFrom-Json
 if($online.PackageArtifactSha256-cne$context.ArtifactSha256){throw 'Online overlay is not bound to the unchanged release artifact'}
 $knowledgePath=Join-Path $Root 'tool-assistant-knowledge-v1.1.json'
 if((Get-Item -LiteralPath $knowledgePath).Length-gt2097152-or(Get-Item -LiteralPath ($knowledgePath+'.p7s')).Length-gt65536){throw 'Online knowledge exceeds production bounds'}
 Check-Cms $knowledgePath
 & python (Join-Path $PSScriptRoot 'Verify-OnlineKnowledge.py') $Root
 if($LASTEXITCODE-ne0){throw 'Online knowledge contract failed'}
}
'RUNTIME PAIRS: PASS (3 JSON contracts, 6 exact signed-package members, pinned detached CMS; production freshness/update paths verified separately)'
