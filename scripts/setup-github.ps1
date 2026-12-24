param(
    [Parameter(Mandatory = $true)]
    [string]$Repository,

    [switch]$CreateIssues
)

$ErrorActionPreference = "Stop"

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
    throw "GitHub CLI (gh) chưa được cài. Cài gh rồi đăng nhập bằng: gh auth login"
}

gh repo view $Repository 1>$null
if ($LASTEXITCODE -ne 0) {
    throw "Không truy cập được repository '$Repository'. Kiểm tra tên repo và quyền gh auth."
}

if ($CreateIssues) {
    $existingIssues = gh issue list --repo $Repository --state all --limit 1 --json number | ConvertFrom-Json
    if ($LASTEXITCODE -ne 0) {
        throw "Không thể kiểm tra issue hiện có trong '$Repository'."
    }
    if (@($existingIssues).Count -gt 0) {
        throw "Không tạo issue để tránh trùng lặp: '$Repository' đã có issue. Chỉ dùng -CreateIssues trên repository chưa có issue."
    }
}

$labels = @(
    @{ name = "feature"; color = "0E8A16"; description = "FEAT - Tính năng sản phẩm" },
    @{ name = "use-case"; color = "1D76DB"; description = "UC - Ca sử dụng" },
    @{ name = "non-functional"; color = "F9D0C4"; description = "SUPL - Yêu cầu phi chức năng" },
    @{ name = "bug"; color = "D73A4A"; description = "Bug report" },
    @{ name = "change-request"; color = "B60205"; description = "CR - Yêu cầu thay đổi" },
    @{ name = "NEED-01"; color = "0B2E59"; description = "Tự động hóa đăng ký môn" },
    @{ name = "NEED-02"; color = "0B2E59"; description = "Minh bạch thông tin đào tạo" },
    @{ name = "NEED-03"; color = "0B2E59"; description = "Cảnh báo học vụ sớm" },
    @{ name = "P0-Critical"; color = "B60205"; description = "Must-have, blocker" },
    @{ name = "P1-High"; color = "D93F0B"; description = "Must-have" },
    @{ name = "P2-Medium"; color = "FBCA04"; description = "Should-have" },
    @{ name = "P3-Low"; color = "0E8A16"; description = "Could-have / Nice-to-have" },
    @{ name = "needs-analysis"; color = "5319E7"; description = "Cần BA phân tích" },
    @{ name = "ready-for-dev"; color = "006B75"; description = "Đã sẵn sàng cho dev" },
    @{ name = "in-progress"; color = "FBCA04"; description = "Đang được thực hiện" },
    @{ name = "blocked"; color = "D73A4A"; description = "Bị chặn bởi dependency" },
    @{ name = "FURPS-F"; color = "BFDADC"; description = "Functionality" },
    @{ name = "FURPS-U"; color = "BFDADC"; description = "Usability" },
    @{ name = "FURPS-R"; color = "BFDADC"; description = "Reliability" },
    @{ name = "FURPS-P"; color = "BFDADC"; description = "Performance" },
    @{ name = "FURPS-S"; color = "BFDADC"; description = "Supportability" }
)

foreach ($label in $labels) {
    gh label create $label.name `
        --repo $Repository `
        --color $label.color `
        --description $label.description `
        --force
}

$milestones = @(
    @{ title = "Phase 1 - MVP"; due = "2027-04-30"; description = "NEED-01 + FEAT-01, FEAT-02, FEAT-04" },
    @{ title = "Phase 2 - Enhanced"; due = "2027-08-31"; description = "NEED-02 + FEAT-03" },
    @{ title = "Phase 3 - Advanced"; due = "2027-12-31"; description = "NEED-03 + FEAT-05" }
)

$existingMilestones = gh api "repos/$Repository/milestones?state=all&per_page=100" --jq '.[].title'
if ($LASTEXITCODE -ne 0) {
    throw "Không thể kiểm tra milestone hiện có trong '$Repository'."
}

foreach ($milestone in $milestones) {
    if ($existingMilestones -contains $milestone.title) {
        Write-Host "Milestone already exists: $($milestone.title)"
        continue
    }

    gh api `
        --method POST `
        "repos/$Repository/milestones" `
        -f "title=$($milestone.title)" `
        -f "description=$($milestone.description)" `
        -f "due_on=$($milestone.due)T23:59:59Z" | Out-Null
    if ($LASTEXITCODE -ne 0) {
        throw "Không thể tạo milestone '$($milestone.title)'."
    }
}

if ($CreateIssues) {
    $need1 = gh issue create --repo $Repository --title "[NEED-01] Tự động hóa đăng ký môn học" --label "NEED-01,P0-Critical,needs-analysis" --milestone "Phase 1 - MVP" --body "Giảm thời gian xử lý đăng ký từ 5 ngày xuống dưới 1 ngày và giảm sai sót dưới 0.1%."
    $need2 = gh issue create --repo $Repository --title "[NEED-02] Minh bạch thông tin đào tạo" --label "NEED-02,P1-High,needs-analysis" --milestone "Phase 2 - Enhanced" --body "Cung cấp thông tin đào tạo và tiến độ theo thời gian thực."
    $need3 = gh issue create --repo $Repository --title "[NEED-03] Cảnh báo học vụ sớm" --label "NEED-03,P1-High,needs-analysis" --milestone "Phase 3 - Advanced" --body "Phát hiện sớm nguy cơ nghỉ học, nợ môn và vi phạm tiến độ."

    gh issue create --repo $Repository --title "[FEAT-01] Đăng ký môn học trực tuyến" --label "feature,P0-Critical,NEED-01,needs-analysis" --milestone "Phase 1 - MVP" --body "Cho phép sinh viên đăng ký môn trực tuyến; tự động kiểm tra điều kiện tiên quyết, sĩ số và lịch trùng.`n`n## Các UC liên quan`n- [ ] UC-DK-01`n- [ ] UC-DK-02`n- [ ] UC-DK-03"
    gh issue create --repo $Repository --title "[FEAT-02] Xếp thời khóa biểu tự động" --label "feature,P1-High,NEED-01,needs-analysis" --milestone "Phase 1 - MVP" --body "Tự động đề xuất lịch học phù hợp cho sinh viên."
    gh issue create --repo $Repository --title "[FEAT-03] Tra cứu thông tin đào tạo" --label "feature,P1-High,NEED-02,needs-analysis" --milestone "Phase 2 - Enhanced" --body "Tra cứu chương trình đào tạo, môn học và tiến độ học tập."

    gh issue create --repo $Repository --title "[UC-DK-01] Sinh viên đăng ký môn học" --label "use-case,P0-Critical,NEED-01,needs-analysis" --milestone "Phase 1 - MVP" --body "## FEAT liên quan`n- FEAT ID: FEAT-01`n`n## Acceptance Criteria`n- [ ] Sinh viên xem được danh sách môn mở sau đăng nhập`n- [ ] Kiểm tra điều kiện tiên quyết`n- [ ] Kiểm tra sĩ số còn trống`n- [ ] Kiểm tra lịch trùng`n- [ ] Gửi email xác nhận trong 5 phút"
    gh issue create --repo $Repository --title "[UC-DK-02] Hủy đăng ký môn học" --label "use-case,P1-High,NEED-01,needs-analysis" --milestone "Phase 1 - MVP" --body "## FEAT liên quan`n- FEAT ID: FEAT-01`n`n## Acceptance Criteria`n- [ ] Hủy được trong thời hạn cho phép`n- [ ] Hoàn lại slot ngay`n- [ ] Gửi email xác nhận hủy"
    gh issue create --repo $Repository --title "[UC-DK-03] Xem lịch sử đăng ký" --label "use-case,P2-Medium,NEED-01,needs-analysis" --milestone "Phase 1 - MVP" --body "## FEAT liên quan`n- FEAT ID: FEAT-01`n`n## Acceptance Criteria`n- [ ] Hiển thị lịch sử theo học kỳ`n- [ ] Cho phép lọc theo trạng thái"
    gh issue create --repo $Repository --title "[UC-TK-01] Xem thời khóa biểu cá nhân" --label "use-case,P1-High,NEED-01,needs-analysis" --milestone "Phase 1 - MVP" --body "## FEAT liên quan`n- FEAT ID: FEAT-02"
    gh issue create --repo $Repository --title "[UC-HV-01] Sinh viên xem cảnh báo học vụ" --label "use-case,P1-High,NEED-03,needs-analysis" --milestone "Phase 3 - Advanced" --body "## FEAT liên quan`n- FEAT ID: FEAT-05"

    gh issue create --repo $Repository --title "[SUPL-P-01] Phản hồi <= 2 giây với 5.000 CCU" --label "non-functional,FURPS-P,P0-Critical,NEED-01,needs-analysis" --milestone "Phase 1 - MVP" --body "## FEAT liên quan`n- FEAT-01`n- FEAT-02`n`n## Acceptance Criteria`n- [ ] JMeter test 5.000 CCU`n- [ ] Trung bình <= 2 giây`n- [ ] P95 <= 3 giây"
    gh issue create --repo $Repository --title "[SUPL-U-01] Tra cứu trong tối đa 3 bước" --label "non-functional,FURPS-U,P2-Medium,NEED-02,needs-analysis" --milestone "Phase 2 - Enhanced" --body "## FEAT liên quan`n- FEAT-03"
    gh issue create --repo $Repository --title "[SUPL-R-01] Availability 99.9%" --label "non-functional,FURPS-R,P1-High,NEED-01,needs-analysis" --milestone "Phase 1 - MVP" --body "## FEAT liên quan`n- FEAT-01"

    Write-Host "Created NEED/FEAT/UC/SUPL sample issues."
    Write-Host "NEED issue URLs: $need1 | $need2 | $need3"
}

Write-Host "GitHub labels and milestones are configured for $Repository."
