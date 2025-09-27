function Unlock-Account {

    param (
       [string]$UID
    )

    $disabled = Get-ADUser -Identity $UID -Properties Enabled
    $locked = Get-ADUser -Identity $UID -Properties LockedOut

    if ($disabled.Enabled -eq $false){
        Write-Output "Account $UID is disabled"
    }

    if ($locked.LockedOut -eq $true) {
        Try {
             Unlock-ADAccount -Identity $UID
             Write-Output "$UID is now unlocked"
        } Catch {
            Write-Output "Failed to unlock account $UID. Error: $_"
        }
    }
}