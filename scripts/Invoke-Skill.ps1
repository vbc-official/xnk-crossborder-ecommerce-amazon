<#
.SYNOPSIS
PowerShell runner for standalone skill repository xnk-crossborder-ecommerce-amazon.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/xnk-crossborder-ecommerce-amazon'
)

$ErrorActionPreference = 'Stop'
$SkillId = '269'
$SkillSlug = 'xnk-crossborder-ecommerce-amazon'
$RepoUrl = 'https://github.com/vbc-official/xnk-crossborder-ecommerce-amazon.git'

$RequiredInputs = @(
    @{ Field = 'Loại hàng & Kích thước/Trọng lượng'; Detail = 'SKU sản phẩm, trọng lượng và kích thước từng đơn vị và từng thùng carton.' },
    @{ Field = 'Thị trường kho FBA đích'; Detail = 'Mỹ (US), Anh (UK), Đức/EU (DE/EU), hay Nhật Bản (JP).' },
    @{ Field = 'Trạng thái pháp nhân tại nước đích'; Detail = 'Đã có công ty tại Mỹ/EU (LLC/VAT/EORI) để đứng tên IOR hay cần thuê dịch vụ IOR/DDP.' },
    @{ Field = 'Số lượng & Phương thức vận chuyển'; Detail = 'Gửi thử nghiệm bằng Air Express (DHL/FedEx/UPS) hay gửi số lượng lớn bằng đường biển (LCL/FCL).' }
)
$Checklist = @(
    'Checklist tiêu chuẩn đóng gói, dán nhãn FNSKU và FBA Box Label.',
    'Hướng dẫn lựa chọn phương án IOR và thông quan DDP tại Mỹ/EU.',
    'Quy trình mở tờ khai xuất khẩu chính ngạch tại Việt Nam cho hàng FBA.',
    'Danh mục chứng nhận tuân thủ sản phẩm bắt buộc trước khi gửi hàng.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Tuân thủ quy trình xuất khẩu TMĐT xuyên biên giới (Amazon FBA/B2C)'
            Category = 'Xuất Nhập Khẩu, Hải quan & Logistics'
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
