# xin-rag-search 安装器：安装 SKILL.md + 示例问题.html 到 <DSH主目录>\skills\xin-rag-search\
# 并清理退役的旧技能 xin-kb-search（已被本技能替换）。
# 哈希判断：相同跳过、不同备份覆盖（可回滚）。
param(
  [string]$DshHome = "",
  [switch]$NoPause
)
$ErrorActionPreference = 'Stop'

function Invoke-Pause {
  if (-not $NoPause) { Read-Host '按回车键退出...' }
}

try {
  # ---- 主目录解析 ----
  if (-not $DshHome) { $DshHome = $env:DSH_HOME }
  if (-not $DshHome) { $DshHome = Join-Path $HOME '.dsh' }
  if (-not (Test-Path $DshHome)) { New-Item -ItemType Directory -Path $DshHome -Force | Out-Null }

  $skillsDir = Join-Path $DshHome 'skills'
  if (-not (Test-Path $skillsDir)) { New-Item -ItemType Directory -Path $skillsDir -Force | Out-Null }

  $dest = Join-Path $skillsDir 'xin-rag-search'
  if (-not (Test-Path $dest)) { New-Item -ItemType Directory -Path $dest -Force | Out-Null }

  $src = $PSScriptRoot

  # ---- 安装文件 ----
  $files = @('SKILL.md', '示例问题.html')
  foreach ($f in $files) {
    $from = Join-Path $src $f
    $to = Join-Path $dest $f
    if (-not (Test-Path $from)) { Write-Host "跳过(源缺失): $f" -ForegroundColor Yellow; continue }
    $newHash = (Get-FileHash $from -Algorithm SHA256).Hash
    if (Test-Path $to) {
      $oldHash = (Get-FileHash $to -Algorithm SHA256).Hash
      if ($oldHash -eq $newHash) { Write-Host "已最新: $f"; continue }
      Copy-Item $to "$to.bak" -Force
      Write-Host "备份旧版: $f.bak"
    }
    Copy-Item $from $to -Force
    Write-Host "安装: $f"
  }

  # ---- 清理退役的旧技能 xin-kb-search ----
  $old = Join-Path $skillsDir 'xin-kb-search'
  if (Test-Path $old) {
    Remove-Item $old -Recurse -Force
    Write-Host "已清理退役技能: xin-kb-search"
  }

  # ---- 验证 ----
  $ok = (Test-Path (Join-Path $dest 'SKILL.md'))
  Write-Host ""
  Write-Host "[技能安装位置] $dest"
  if ($ok) { Write-Host "安装完成。" -ForegroundColor Green }
  else { throw "安装后未找到 SKILL.md，可能装错位置" }
}
catch {
  Write-Host "安装失败: $($_.Exception.Message)" -ForegroundColor Red
  Invoke-Pause
  exit 1
}
Invoke-Pause
