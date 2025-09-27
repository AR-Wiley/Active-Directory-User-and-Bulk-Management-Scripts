function Bulk-Password-Reset{
    
    param(
        [array]$inputArray,
        [string]$passwd
    )

    $expiredPasswdUser =  @()
   
    foreach ($i in $inputArray) {
        $expiredPasswd = Get-ADUser -Identity $i -Properties PasswordExpired 

        if($expiredPasswd.PasswordExpired -eq $true) {
            $expiredPasswdUser += $i
        }
    }

 
    foreach($i in $expiredPasswdUser){
        Try {
            $securePassword = ConvertTo-SecureString -AsPlainText $passwd -Force
            Set-ADAccountPassword -Identity $i -NewPassword $securePassword
            Set-ADUser -Identity $i-ChangePasswordAtLogon $true
            Write-Output "Password for $i has been changed"
        } Catch {
            Write-Output "Failed to unlock account $i. Error: $_"
        }
    }
}