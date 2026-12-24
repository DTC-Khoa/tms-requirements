# TMS - Hệ thống Quản lý Đào tạo (ICTU)

## Thông tin dự án
- **Môn học:** Phân tích và Quản lý Yêu cầu (AMS331)
- **Thời gian:** 12 tháng
- **Team:** 12 người (3 BA, 5 Dev, 2 QA, 1 PO, 1 RE Lead)
- **Mô hình:** Hybrid (upfront planning + Agile/Scrum)

## Cấu trúc quản lý yêu cầu

| Tầng | GitHub artifact | Nhãn chính |
|---|---|---|
| NEED | Epic Issue / Feature Request | `NEED-01`, `NEED-02`, `NEED-03` |
| FEAT | Epic/Feature Issue | `feature` |
| UC | User Story Issue | `use-case` |
| SUPL | Task Issue | `non-functional` |
| Thay đổi | Change Request Issue | `change-request` |

## Trạng thái yêu cầu

| Cột Project | Ý nghĩa |
|---|---|
| Backlog | Chưa được ưu tiên cho sprint hiện tại |
| In Analysis | BA đang phân tích |
| Specified | Đã có acceptance criteria |
| In Development | Developer đang code |
| In Review | QA đang test |
| Done | Đã merge và verify |

## Traceability

- Mỗi Epic FEAT chứa task list liên kết đến các UC con.
- Mỗi UC chứa mã FEAT liên quan.
- Mỗi SUPL liên kết đến FEAT/UC liên quan.
- PR phải mention ít nhất một issue bằng `Closes #<issue-number>`.

- [Bảng traceability](docs/traceability-matrix.md)
- [Issues mẫu](issues/)
- [Script thiết lập GitHub](scripts/setup-github.ps1)
- [Báo cáo bài thực hành Chương 5](reports/chapter05-reflections.md)
- [Kế hoạch case study TMS](reports/tms-case-study-plan.md)

