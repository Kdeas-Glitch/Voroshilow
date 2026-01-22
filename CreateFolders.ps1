# Path to archive in script folder
$archivePath = ".\img.rar"

# Check if archive exists
if (-not (Test-Path $archivePath)) {
    Write-Host "Error: File img.rar not found in current directory!"
    exit
}

Write-Host "Starting archive copy process..."
Write-Host "Processing folders 15 to 100..."

# Process folders 15 to 100
for ($i = 15; $i -le 100; $i++) {
    # Check if main folder exists
    if (Test-Path ".\$i") {
        # Generate random subfolder number 1 to 100
        $randomSubFolder = Get-Random -Minimum 1 -Maximum 101
        
        # Path to random subfolder
        $targetPath = ".\$i\$randomSubFolder"
        
        # Check if subfolder exists
        if (Test-Path $targetPath) {
            # Copy archive
            Copy-Item -Path $archivePath -Destination $targetPath -Force
            Write-Host "Copied to folder: $i\$randomSubFolder"
        }
        else {
            Write-Host "Subfolder $i\$randomSubFolder doesn't exist, skipping"
        }
    }
    else {
        Write-Host "Folder $i doesn't exist, skipping"
    }
    
    # Show progress
    $progress = [math]::Round((($i-14)/86*100), 2)
    Write-Progress -Activity "Copying archive" -Status "Processed: $($i-14) of 86" -PercentComplete $progress
}

Write-Host ""
Write-Host "=" * 50
Write-Host "ARCHIVE COPY COMPLETE"
Write-Host "=" * 50
Write-Host ""
Write-Host "img.rar has been copied to random subfolders in folders 15-100"