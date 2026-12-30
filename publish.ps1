param(
    [Parameter(Mandatory = $true)]
    [string]$Message
)

$ErrorActionPreference = 'Stop'
$repoRoot = $PSScriptRoot

$remoteUrl = git -C $repoRoot remote get-url origin 2>$null
if ($LASTEXITCODE -ne 0 -or [string]::IsNullOrWhiteSpace(($remoteUrl -join ''))) {
    throw 'origin 원격 저장소가 없습니다. GitHub 레포 URL을 연결한 뒤 다시 실행하세요.'
}

$branch = git -C $repoRoot branch --show-current
if ([string]::IsNullOrWhiteSpace($branch)) {
    throw '현재 브랜치를 확인할 수 없습니다.'
}

# 이 스크립트는 이 전용 포트폴리오 저장소 안의 변경만 스테이징합니다.
git -C $repoRoot add --all
if ($LASTEXITCODE -ne 0) { throw '변경 파일 스테이징에 실패했습니다.' }

$staged = git -C $repoRoot diff --cached --name-only
if ([string]::IsNullOrWhiteSpace(($staged -join ''))) {
    Write-Host '업로드할 변경 사항이 없습니다.'
    exit 0
}

Write-Host '업로드 예정 파일'
$staged | ForEach-Object { Write-Host " - $_" }

# GitHub 일반 저장소의 100 MiB 파일 차단을 미리 점검합니다.
$largeFiles = @()
foreach ($relativePath in $staged) {
    $filePath = Join-Path $repoRoot $relativePath
    if ((Test-Path -LiteralPath $filePath -PathType Leaf) -and ((Get-Item -LiteralPath $filePath).Length -ge 100MB)) {
        $largeFiles += $relativePath
    }
}
if ($largeFiles.Count -gt 0) {
    throw "100 MiB 이상 파일이 있어 중단했습니다. Git LFS 설정 후 올리세요: $($largeFiles -join ', ')"
}

git -C $repoRoot commit -m $Message
if ($LASTEXITCODE -ne 0) { throw '커밋에 실패했습니다.' }

git -C $repoRoot push --set-upstream origin $branch
if ($LASTEXITCODE -ne 0) { throw '푸시에 실패했습니다. 인증 정보와 원격 브랜치를 확인하세요.' }

Write-Host "완료했습니다. $branch 브랜치를 origin에 업로드했습니다."
