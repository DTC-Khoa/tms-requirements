# Thiết lập GitHub Project

## Tạo project
1. Mở repository trên GitHub.
2. Chọn **Projects → New Project → Board**.
3. Đặt tên `TMS — Requirement Tracker`.

## Bảy trường cần cấu hình
- Status: `Backlog`, `In Analysis`, `Specified`, `In Development`, `In Review`, `Done`
- Priority: `P0-Critical`, `P1-High`, `P2-Medium`, `P3-Low`
- NEED: `NEED-01`, `NEED-02`, `NEED-03`
- FEAT ID: `FEAT-01` đến `FEAT-08`
- UC ID: mã UC
- FURPS+: `F`, `U`, `R`, `P`, `S`
- Milestone: `Phase 1 — MVP`, `Phase 2 — Enhanced`, `Phase 3 — Advanced`

## Workflow Project
- Auto-add: issue có label `use-case`, `feature`, `non-functional` hoặc `change-request`.
- Khi issue closed: move to `Done`.
- Khi issue reopened: move to `In Analysis`.

