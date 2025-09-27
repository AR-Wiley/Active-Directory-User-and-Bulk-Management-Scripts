function Reset-Password {

    param (
        [string]$UID,
        [string]$password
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
            Write-Output "Failed to unlock $UID. Error: $_"
        }
    }
   
    Try {
        $securePassword = ConvertTo-SecureString -AsPlainText $password -Force
        Set-ADAccountPassword -Identity $UID -NewPassword $securePassword
        Set-ADUser -Identity $i -ChangePasswordAtLogon $true
        Write-Output "Password for $UID has been changed"
    } Catch {
        Write-Output "Failed to reset password for $UID. Error: $_"
    }
}

