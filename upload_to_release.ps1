# 上传GGUF文件到GitHub Release
# PowerShell 脚本（推荐使用）
# 
# 使用前请确保：
# 1. 已安装 GitHub CLI (https://cli.github.com/)
# 2. 已在本地登录 GitHub: gh auth login
# 3. 运行策略允许: Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser

param(
    [string]$FilePath = "D:\Gemma4\gemma-4-31b-jang-crack-Q4_K_M.gguf",
    [string]$ReleaseTag = "v1.0",
    [string]$ReleaseName = "Gemma-4 31B Model",
    [string]$ReleaseDesc = "Gemma-4 31B GGUF Model (Q4_K_M quantization)"
)

# 检查文件是否存在
if (-not (Test-Path $FilePath)) {
    Write-Error "File not found: $FilePath"
    exit 1
}

# 获取文件大小
$FileSize = (Get-Item $FilePath).Length / 1GB
Write-Host "File size: $([Math]::Round($FileSize, 2)) GB" -ForegroundColor Cyan

# 进入项目目录
$ProjectDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $ProjectDir

# 检查GitHub CLI
if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
    Write-Error "GitHub CLI (gh) is not installed or not in PATH"
    exit 1
}

Write-Host "Creating release: $ReleaseTag" -ForegroundColor Yellow

# 创建Release（忽略已存在错误）
gh release create $ReleaseTag `
    --title $ReleaseName `
    --notes $ReleaseDesc `
    --draft 2>$null

# 上传文件到Release
Write-Host "Uploading file: $FilePath" -ForegroundColor Yellow
gh release upload $ReleaseTag $FilePath --clobber

if ($LASTEXITCODE -eq 0) {
    Write-Host "Upload successful!" -ForegroundColor Green
    $DownloadUrl = "https://github.com/yigecom/gemma-4/releases/download/$ReleaseTag/$(Split-Path -Leaf $FilePath)"
    Write-Host "Download URL: $DownloadUrl" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Next steps:" -ForegroundColor Cyan
    Write-Host "1. Visit: https://github.com/yigecom/gemma-4/releases/tag/$ReleaseTag" -ForegroundColor White
    Write-Host "2. Review and publish the release (change from Draft to Published)" -ForegroundColor White
} else {
    Write-Error "Upload failed!"
    exit 1
}
