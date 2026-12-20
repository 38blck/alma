$ProjectsPath = "$HOME\Documents\Projects"
$ChildrenDirCount = (Get-ChildItem $ProjectsPath -Directory).Name.Count
$ChildrenDir = (Get-ChildItem $ProjectsPath -Directory).Name

if ((Get-ChildItem $HOME\Documents -Directory).Name -Contains "Projects") {
    if ($ChildrenDirCount -gt 0) {
        if ($ChildrenDirCount -eq 1) {
            Write-Host "Projects directory contains one subdirectory."
            $Response = Read-Host "Move to $([char]27)[93m$($ChildrenDir)$([char]27)[0m? [Y/n]"
            while ($true) {
                if ($Response -eq "Y" -or $Response -eq "") {
                    Set-Location $ProjectsPath\$ChildrenDir
                    break
                }
                elseif ($Response -eq "N") {
                    Set-Location $ProjectsPath
                    break
                }
                else {
                    $Response = Read-Host "Type a valid option [Y/n]"
                }
            }
        }
        else {
            $Iterator = 0
            $PrintChildrenDir = ""
            while ($Iterator -lt $ChildrenDirCount) {
                $PrintChildrenDir += "($($Iterator + 1))"
                $PrintChildrenDir += "$([char]27)[93m$($ChildrenDir[$Iterator])$([char]27)[0m "
                $Iterator++
            }
            Write-Host "Projects directory contains the following subdirectories:"
            Write-Host $PrintChildrenDir
            $Response = Read-Host "Move to a subdirectory? [$([char]27)[3mnum$([char]27)[0m/N]"
            while ($true) {
                if ($Response -eq "N" -or $Response -eq "" -or $Response -le 0) {
                    Set-Location $ProjectsPath
                    break
                }
                elseif ($Response -le $ChildrenDirCount) {
                    Set-Location $ProjectsPath\$($ChildrenDir[$Response - 1])
                    break
                }
                else {
                    $Response = Read-Host "Type a valid option [$([char]27)[3mnum$([char]27)[0m/N]"
                }
            }
        }
    }
    else {
        Set-Location $ProjectsPath
    }
}
else {
    Set-Location $ProjectsPath
}