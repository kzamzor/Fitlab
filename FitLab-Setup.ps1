# Fit Lab RC3.1 offline installer. Compatible with Windows PowerShell 5.1.
[CmdletBinding()]
param([string]$BuildDirectory,[switch]$CheckOnly)
$ErrorActionPreference='Stop'
$latest='https://github.com/letilav0/VISE/releases/latest'
$payload=Join-Path $PSScriptRoot 'Files'
function Get-Digest([string]$Path) {
    $sha=[Security.Cryptography.SHA256]::Create()
    try {
        $stream=[IO.File]::OpenRead($Path)
        try {return [BitConverter]::ToString($sha.ComputeHash($stream)).Replace('-','')}
        finally {$stream.Dispose()}
    }finally {$sha.Dispose()}
}
function Read-Payload {
    $file=Join-Path $PSScriptRoot 'Manifest.sha256'
    if((Get-Digest $file) -ne '9F57C609A9465DDB2E3D70654947A2E733A25850F40222FC72CA87226E71F693'){
        throw 'Invalid release manifest. Extract a fresh copy of the complete ZIP.'
    }
    $list=[ordered]@{}
    foreach($line in [IO.File]::ReadAllLines($file)){
        if($line -notmatch '^([A-F0-9]{64})  ((?:plugins|scripts)\\[A-Za-z0-9_.\\-]+)$'){throw 'Invalid manifest entry.'}
        $rel=$Matches[2];$hash=$Matches[1]
        if($rel.Contains('..') -or (Get-Digest (Join-Path $payload $rel)) -ne $hash){throw "Missing or damaged file: $rel"}
        $list.Add($rel,$hash)
    }
    if($list.Count -ne 16){throw 'Incomplete release.'}
    return $list
}
function Find-Build([string]$Base,[switch]$Manual) {
    if([IO.File]::Exists($Base) -and $Base.EndsWith('.exe',[StringComparison]::OrdinalIgnoreCase)){
        $Base=[IO.Path]::GetDirectoryName($Base)
    }
    if(![IO.Directory]::Exists($Base)){return}
    $Base=[IO.Path]::GetFullPath($Base)
    foreach($suffix in @('','native','bin')){
        $dir=if($suffix){Join-Path $Base $suffix}else{$Base}
        if(![IO.Directory]::Exists($dir)){continue}
        $exe=@(Get-ChildItem -LiteralPath $dir -File -Filter '*.exe' -ErrorAction SilentlyContinue |
            Where-Object {$_.BaseName -notmatch 'launcher|install|setup|unins|crash|updater|reporter|helper|unrealcef|redist|^vise'} )
        if(!$exe.Count){continue}
        $core=[IO.File]::Exists((Join-Path $dir 'vise_core.dll'))
        $known=@($exe | Where-Object {$_.BaseName -match '^(tequila|larp|cnf-larp|[nr]?victory|suspect-native|vodka|darner|oceandrive|leonida larp city|americas|gta6|gtavi)'})
        if(!$known.Count -and !$Manual -and !$core){continue}
        $exeNames=($exe.Name -join ', ')
        $version='VISE missing'
        if($core){
            $v=[Diagnostics.FileVersionInfo]::GetVersionInfo((Join-Path $dir 'vise_core.dll')).FileVersion
            $version=if($v){"VISE $v"}else{'VISE version unknown'}
        }
        [pscustomobject]@{Path=$dir;Game=$exeNames;Version=$version;Programs=$exe.FullName}
    }
}
function Find-Installed {
    $roots=@()
    foreach($base in @($env:LOCALAPPDATA,$env:APPDATA)){
        if(!$base -or ![IO.Directory]::Exists($base)){continue}
        $roots+=@(Get-ChildItem -LiteralPath $base -Directory -ErrorAction SilentlyContinue |
            Where-Object {$_.Name -match '^(tequila|larp|cnf-larp|victory|revictory|americas|vodka|suspect|darner|oceandrive|app\.tequila|app\.skuza)'} |
            Select-Object -ExpandProperty FullName)
    }
    foreach($base in $roots){
        Find-Build $base
        foreach($child in @('builds','versions','runners')){
            $container=Join-Path $base $child
            if([IO.Directory]::Exists($container)){
                foreach($sub in (Get-ChildItem -LiteralPath $container -Directory -ErrorAction SilentlyContinue)){
                    Find-Build $sub.FullName
                }
            }
        }
    }
}
function Select-Folder {
    try {
        Add-Type -AssemblyName System.Windows.Forms
        $picker=New-Object Windows.Forms.FolderBrowserDialog
        $picker.Description='Choose a game build folder. Setup also checks native and bin.'
        $picker.ShowNewFolderButton=$false
        $picker.SelectedPath=$env:LOCALAPPDATA
        try{
            if($picker.ShowDialog() -eq [Windows.Forms.DialogResult]::OK){return $picker.SelectedPath}
        }finally{$picker.Dispose()}
    }catch{Write-Warning 'Folder picker unavailable. Use P to paste a folder path.'}
}
function Select-Build {
    $manual=$BuildDirectory
    while($true){
        $auto=$false
        if(!$manual){
            if($CheckOnly){throw 'Supply a build directory for the dependency check.'}
            Write-Host ''
            Write-Host '[1] Browse for build folder   [2] Detect builds   [P] Paste path   [Q] Quit' -ForegroundColor Cyan
            $answer=Read-Host 'Choose an option (Enter to browse)'
            switch($answer){
                'q' {return}
                '2' {$auto=$true}
                'p' {$manual=Read-Host 'Game folder or executable'}
                '' {$manual=Select-Folder}
                '1' {$manual=Select-Folder}
                default {$manual=$answer}
            }
        }
        if($auto){$choices=@(Find-Installed | Sort-Object Path -Unique)}
        elseif($manual){
            $manual=[Environment]::ExpandEnvironmentVariables($manual.Trim().Trim('"'))
            if(![IO.Path]::IsPathRooted($manual)){Write-Warning 'Choose a full folder path.';if($BuildDirectory){throw 'Invalid path.'};$manual=$null;continue}
            $choices=@(Find-Build $manual -Manual | Sort-Object Path -Unique)
        }else{continue}
        if(!$choices.Count){
            Write-Warning 'No game executable found. Choose the build folder, not plugins or scripts.'
            Write-Host "VISE releases: $latest"
            if($BuildDirectory){throw 'No matching build.'}
            $manual=$null
            continue
        }
        if(!$auto -and $choices.Count -gt 1){
            $installed=@($choices | Where-Object {$_.Version -ne 'VISE missing'})
            if($installed.Count -eq 1){return $installed[0]}
        }
        if($choices.Count -eq 1){return $choices[0]}
        for($i=0;$i -lt $choices.Count;$i++){
            $c=$choices[$i]
            Write-Host ("[{0}] {1}   {2}" -f ($i+1),$c.Game,$c.Version) -ForegroundColor Cyan
            Write-Host ("    "+$c.Path)
        }
        if($CheckOnly){throw 'Choose the exact build folder for a dependency check.'}
        $answer=Read-Host 'Select one build number, B to browse again or Q to quit'
        if($answer -eq 'q'){return}
        if($answer -match '^\d{1,4}$'){
            $number=[int]$answer
            if($number -ge 1 -and $number -le $choices.Count){return $choices[$number-1]}
        }
        $manual=$null
    }
}
function Test-Requirements($Build){
    $dir=$Build.Path
    $problems=@()
    $versions=@()
    foreach($relative in @('vise_core.dll','xinput1_4.dll','plugins\vise-luau.asi')){
        $path=Join-Path $dir $relative
        if(![IO.File]::Exists($path)){
            $reason=if([IO.File]::Exists("$path.disabled") -or [IO.File]::Exists("$path.off")){'Disabled'}else{'Missing'}
            $problems+="$reason - $relative"
            continue
        }
        $info=[Diagnostics.FileVersionInfo]::GetVersionInfo($path)
        if((Get-Item -LiteralPath $path).Length -eq 0){$problems+="Empty file - $relative";continue}
        if($info.FileDescription -and $info.FileDescription -notmatch 'VISE'){
            $problems+="Unexpected component - $relative ($($info.FileDescription))"
        }
        if($info.FileVersion -match '(\d+)\.(\d+)\.(\d+)'){
            $version=[version]$Matches[0]
            $versions+=$version.ToString()
            if($version -lt [version]'1.2.5'){$problems+="Older than the tested VISE baseline - $relative $version"}
            if($version -gt [version]'1.2.5'){Write-Warning "$relative $version is newer than the tested 1.2.5 build."}
        }else{Write-Warning "Cannot confirm version of $relative. Verify your VISE installation before continuing."}
    }
    if(@($versions | Sort-Object -Unique).Count -gt 1){$problems+='Mixed VISE component versions. Use one matching bundle.'}
    $ini=Join-Path $dir 'vise.ini'
    if([IO.File]::Exists($ini)){
        foreach($line in [IO.File]::ReadAllLines($ini)){
            if($line -match '^\s*(plugins_dir|scripts_dir)\s*=\s*([^;#]+)'){
                $expected=$Matches[1].Split('_')[0]
                $actual=$Matches[2].Trim().Trim('"').TrimEnd('\','/').Replace('/','\')
                if($actual -and $actual -ne $expected -and $actual -ne ".\$expected"){$problems+="Custom $expected directory - $actual. Default VISE layout required."}
            }
        }
    }
    foreach($conflict in @('plugins\modmee.asi','plugins\lucia_mandy.asi','plugins\lucia-shape.asi','plugins\LuciaAtelier.asi')){
        if([IO.File]::Exists((Join-Path $dir $conflict))){$problems+="Disable conflicting plugin before installing - $conflict"}
    }
    foreach($proc in (Get-Process -ErrorAction SilentlyContinue)){
        if($proc.Path -and $Build.Programs -contains $proc.Path){$problems+="Close the game before installing - $($proc.Name)"}
    }
    if($problems.Count){
        foreach($problem in $problems){Write-Warning $problem}
        Write-Host "VISE Windows runner bundle with Luau: $latest" -ForegroundColor Yellow
        throw 'Resolve the warnings and run Install Fit Lab.bat again. Nothing was installed.'
    }
}
function Install-FitLab($Build,$List){
    $dir=$Build.Path
    if([IO.Path]::GetPathRoot($dir) -eq $dir){throw 'Select a game folder, not a drive root.'}
    Write-Host ''
    Write-Host "Build     $($Build.Game)   $($Build.Version)" -ForegroundColor Cyan
    Write-Host "Plugins   $dir\plugins"
    Write-Host "Scripts   $dir\scripts"
    Test-Requirements $Build
    $changed=@()
    $existing=@()
    $custom=@()
    foreach($rel in $List.Keys){
        $path=Join-Path $dir $rel
        $node=$path
        while($node -ne $dir.TrimEnd('\') -and $node -ne $dir){
            if(!$node){throw 'Could not validate destination.'}
            if((Test-Path -LiteralPath $node) -and ((Get-Item -LiteralPath $node -Force).Attributes -band [IO.FileAttributes]::ReparsePoint)){
                throw "Linked destination detected. Select the physical game directory: $node"
            }
            $node=[IO.Path]::GetDirectoryName($node)
        }
        if([IO.Directory]::Exists($path)){throw "A folder blocks the destination file: $rel"}
        if([IO.File]::Exists($path)){
            if((Get-Digest $path) -eq $List[$rel]){continue}
            if($rel.EndsWith('.ini')){$custom+=$rel;continue}
            $existing+=$rel
        }
        $changed+=$rel
    }
    foreach($item in $custom){Write-Warning "Keeping existing configuration: $item. Check it against Files\$item if sliders are missing."}
    Write-Host ("{0} new, {1} updates, {2} unchanged, {3} user settings kept." -f ($changed.Count-$existing.Count),$existing.Count,($List.Count-$changed.Count-$custom.Count),$custom.Count)
    if($CheckOnly){Write-Host 'Check finished. No files written.';return}
    if(!$changed.Count){Write-Host 'Fit Lab is already installed. No files changed.' -ForegroundColor Green;return}
    $answer=Read-Host 'Install Fit Lab in this build? [Y/N]'
    if($answer -notin @('y','yes')){Write-Host 'Cancelled. No files changed.';return}
    $backup=Join-Path $env:LOCALAPPDATA ('FitLab\Backups\'+(Get-Date -Format 'yyyyMMdd-HHmmss')+'-'+[guid]::NewGuid().ToString('N').Substring(0,8))
    [IO.Directory]::CreateDirectory($backup)|Out-Null
    Write-Host "Recovery folder: $backup"
    [IO.File]::WriteAllText((Join-Path $backup 'Build.txt'),$dir)
    $added=@($changed | Where-Object {$_ -notin $existing})
    [IO.File]::WriteAllLines((Join-Path $backup 'New-files.txt'),[string[]]$added)
    foreach($rel in $existing){
        $path=Join-Path $dir $rel
        $copy=Join-Path $backup "Original\$rel"
        [IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($copy))|Out-Null
        [IO.File]::Copy($path,$copy)
        if((Get-Digest $path) -ne (Get-Digest $copy)){throw "Failed to verify backup of $rel"}
    }
    $done=@()
    $temp=$null
    try{
        foreach($rel in $changed){
            $path=Join-Path $dir $rel
            [IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($path))|Out-Null
            $temp=$path+'.'+[guid]::NewGuid().ToString('N')+'.stage'
            [IO.File]::Copy((Join-Path $payload $rel),$temp)
            if((Get-Digest $temp) -ne $List[$rel]){throw "Staging failed for $rel"}
            if($existing -contains $rel){
                if((Get-Digest $path) -ne (Get-Digest (Join-Path $backup "Original\$rel"))){throw "$rel changed during setup."}
                [IO.File]::Replace($temp,$path,(Join-Path $backup "Original\$rel.swap"))
            }else{[IO.File]::Move($temp,$path)}
            $done+=$rel
            $temp=$null
        }
        foreach($rel in $List.Keys){
            if($custom -notcontains $rel -and (Get-Digest (Join-Path $dir $rel)) -ne $List[$rel]){throw "Verification failed for $rel"}
        }
    }catch{
        $why=$_.Exception.Message
        $failed=@()
        foreach($rel in $done){
            $path=Join-Path $dir $rel
            try{
                if($existing -contains $rel){
                    $copy=Join-Path $backup "Original\$rel"
                    [IO.File]::Copy($copy,$path,$true)
                    if((Get-Digest $path) -ne (Get-Digest $copy)){throw 'Restore failed'}
                }elseif([IO.File]::Exists($path)){
                    if((Get-Digest $path) -ne $List[$rel]){throw 'File changed during rollback'}
                    [IO.File]::Delete($path)
                }
            }catch{$failed+=$rel}
        }
        if($failed.Count){throw "$why Restore these files manually using $backup - $($failed -join ', ')"}
        throw "$why File changes rolled back."
    }finally{
        if($temp -and [IO.File]::Exists($temp)){[IO.File]::Delete($temp)}
    }
    Write-Host 'Fit Lab installed and verified. Start the game and choose Fit Lab from Pause.' -ForegroundColor Green
    Write-Host 'Default keyboard shortcut: Ctrl + Shift + K'
}
try{
    Write-Host 'FIT LAB  |  1.1 RC3.1  |  Windows x64' -ForegroundColor Magenta
    Write-Host 'Close the game first. Setup never changes launcher settings or saved profiles.'
    Write-Host "Tested with VISE 1.2.5 and Luau. Latest release: $latest"
    if(![Environment]::Is64BitOperatingSystem){throw '64-bit Windows is required.'}
    $list=Read-Payload
    $build=Select-Build
    if(!$build){Write-Host 'Cancelled.';exit 0}
    Install-FitLab $build $list
    exit 0
}catch{
    Write-Host ("Setup stopped. "+$_.Exception.Message) -ForegroundColor Red
    exit 1
}
