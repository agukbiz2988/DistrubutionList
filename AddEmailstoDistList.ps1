# --- Configuration ---
$CsvFilePath = "C:\Scripts\DistrubutionList\list.csv" # Path to your CSV file
$DistributionListName = "allstaff@pinkstones.toyota.co.uk" # Name, alias, or email of the DL

# --- Script ---

# Import the CSV file
$Users = Import-Csv -Path $CsvFilePath

# Loop through each user in the CSV and add them to the distribution list
foreach ($User in $Users) {
    try {
        # Assuming your CSV column for user email is 'EmailAddress'
        $MemberEmail = $User.EmailAddress

        Write-Host "Attempting to add '$MemberEmail' to '$DistributionListName'..."

        Add-DistributionGroupMember -Identity $DistributionListName -Member $MemberEmail -ErrorAction Stop

        Write-Host "Successfully added '$MemberEmail' to '$DistributionListName'." -ForegroundColor Green
    }
    catch {
        Write-Warning "Failed to add '$MemberEmail' to '$DistributionListName'. Error: $($_.Exception.Message)"
    }
}

Write-Host "`nBulk add operation complete."

# Optional: Verify members after adding
Write-Host "`nVerifying members of '$DistributionListName':"
Get-DistributionGroupMember -Identity $DistributionListName | Select-Object DisplayName, PrimarySmtpAddress