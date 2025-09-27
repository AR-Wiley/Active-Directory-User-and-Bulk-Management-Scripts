function Bulk-Unlock {

    param (
        [array]$inputArray
    )

    $lockedUsers = @()

    foreach ($i in $inputArray) {
        
        $locked = Get-ADUser -Identity $i -Properties LockedOut

        if($locked.LockedOut -eq $true) {
            $lockedUsers += $i
        }
    }

    foreach($i in $lockedUsers){
        Try {
             Unlock-ADAccount -Identity $i
             Write-Output "$i is now unlocked"        
        } Catch {
            Write-Output "Failed to unlock account $i. Error: $_"
        }
    }
}

