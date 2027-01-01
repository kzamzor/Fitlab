[CmdletBinding()]
param([string]$Build, [ValidateSet('ExtendedShops','Modmee')][string]$Mod, [switch]$Apply, [switch]$Restore)
$ErrorActionPreference='Stop'
if(!$Build){$Build=(Read-Host 'Folder containing vise_core.dll').Trim('"')}
if(!$Mod){throw 'Choose -Mod ExtendedShops or -Mod Modmee'}
if($Apply -and $Restore){throw 'Choose one operation'}
if(!(Test-Path -LiteralPath (Join-Path $Build 'vise_core.dll') -PathType Leaf)){throw 'Choose the VISE build folder'}
$es=$Mod -eq 'ExtendedShops'
if($es){$rel='plugins\ExtendedShops\ExtendedShops.ini';$key='play_as_body'}
else{$rel='plugins\modmee.ini';$key='shape'}
$file=(Get-Item -LiteralPath (Join-Path $Build $rel)).FullName
if((Get-Item -LiteralPath $file).Attributes -band [IO.FileAttributes]::ReparsePoint){throw 'Linked config unsupported'}
$backup=$file+'.fitlab-original'
$enc=[Text.Encoding]::GetEncoding(28591)
$raw=$enc.GetString([IO.File]::ReadAllBytes($file))
if($raw.Contains([char]0)){throw 'Unsupported encoding'}
$start=0
if($raw.StartsWith($enc.GetString([byte[]](239,187,191)),[StringComparison]::Ordinal)){$start=3}
$offset=$start
$end=$raw.Length
if($es){
 $sections=[regex]::Matches($raw.Substring($offset),'(?im)^[ \t]*\[([^\]\r\n]+)\][^\n]*')
 $targets=@($sections|Where-Object {$_.Groups[1].Value -eq 'ExtendedShops'})
 if($targets.Count -ne 1){throw 'Expected one ExtendedShops section'}
 $start=$offset+$targets[0].Index
 foreach($section in $sections){if($section.Index+$offset -gt $start){$end=$section.Index+$offset;break}}
}
$block=$raw.Substring($start,$end-$start)
$hits=[regex]::Matches($block,"(?im)^[ \t]*$key[ \t]*=")
$values=[regex]::Matches($block,"(?im)^[ \t]*$key[ \t]*=[ \t]*([01])[ \t]*(?:[#;][^\r\n]*)?\r?$")
if($hits.Count -ne 1 -or $values.Count -ne 1){throw "Missing, duplicate or unsupported $key. Check the mod version and generate its settings first."}
$v=$values[0].Groups[1]
$i=$start+$v.Index
$next=$raw.Remove($i,1).Insert($i,'0')
Write-Output "$file  $key=$($v.Value)"
if(!$Apply -and !$Restore){return}
if($Restore){
 $original=$enc.GetString([IO.File]::ReadAllBytes($backup))
 if($raw.Equals($original)){return}
 if($v.Value -ne '0' -or !$original.Equals($raw.Remove($i,1).Insert($i,'1'))){throw 'Other settings changed. Restore this key manually to avoid overwriting them.'}
 $next=$original
}elseif($v.Value -eq '0'){return}
elseif([IO.File]::Exists($backup) -and !$raw.Equals($enc.GetString([IO.File]::ReadAllBytes($backup)))){throw 'Existing backup differs. Keep it safe before proceeding.'}
$tmp=$file+'.'+[guid]::NewGuid()+'.tmp'
[IO.File]::WriteAllBytes($tmp,$enc.GetBytes($next))
if(!$raw.Equals($enc.GetString([IO.File]::ReadAllBytes($file)))){throw 'Config changed during edit'}
if(!(Test-Path -LiteralPath $backup)){[IO.File]::Copy($file,$backup,$false)}
[IO.File]::Replace($tmp,$file,($tmp+'.previous'))
if(!$next.Equals($enc.GetString([IO.File]::ReadAllBytes($file)))){throw 'Verification failed'}
[IO.File]::Delete($tmp+'.previous')
Write-Output "Verified $key=$($next[$i]). Original saved at $backup"
