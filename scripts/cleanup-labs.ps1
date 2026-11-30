$groups = Get-AzResourceGroup -Tag @{ purpose = 'lab' }
if (-not $groups) { Write-Host 'Nothing to delete'; return }
$groups | ForEach-Object {
    Write-Host "Deleting $($_.ResourceGroupName)"
    Remove-AzResourceGroup -Name $_.ResourceGroupName -Force -AsJob | Out-Null
}