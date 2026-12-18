<#
.SYNOPSIS
PowerShell runner for standalone skill repository mfg-5s-kaizen-lean-shopfloor.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/mfg-5s-kaizen-lean-shopfloor'
)

$ErrorActionPreference = 'Stop'
$SkillId = '284'
$SkillSlug = 'mfg-5s-kaizen-lean-shopfloor'
$RepoUrl = 'https://github.com/vbc-official/mfg-5s-kaizen-lean-shopfloor.git'

$RequiredInputs = @(
    @{ Field = 'Sơ đồ mặt bằng xưởng hiện tại'; Detail = 'Vị trí các chuyền, máy móc, khu vực tập kết vật tư, bán thành phẩm, lối đi và kho tạm.' },
    @{ Field = 'Hình ảnh hiện trạng các khu vực'; Detail = 'Ảnh chụp thực tế trước khi triển khai 5S tại các điểm nóng (bàn thao tác, tủ dụng cụ, góc xưởng, kho).' },
    @{ Field = 'Tiêu chí đánh giá và cơ cấu tổ chức'; Detail = 'Danh sách các tổ/chuyền sản xuất, trưởng khu vực chịu trách nhiệm và ngân sách khen thưởng Kaizen.' },
    @{ Field = 'Danh mục vật tư và dụng cụ thường dùng'; Detail = 'Danh sách công cụ, đồ gá, dụng cụ vệ sinh và mức tồn kho bán thành phẩm tối thiểu/tối đa tại từng trạm.' }
)
$Checklist = @(
    'Bản đồ phân vùng trách nhiệm 5S toàn nhà máy và quy ước màu sơn vạch kẻ sàn.',
    'Bộ Checklist chấm điểm 5S định kỳ và hướng dẫn chiến dịch Thẻ đỏ (Red Tag).',
    'Báo cáo nhận diện 7 lãng phí Lean kèm ảnh hiện trạng Before-After tại các điểm cải tiến.',
    'Quy trình và biểu mẫu đề xuất Kaizen 1 trang cùng bảng theo dõi kết quả thực hiện.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Triển khai 5S, Kaizen và loại bỏ 7 lãng phí Lean tại xưởng sản xuất'
            Category = 'Sản xuất, Chất lượng, ISO & An toàn'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
