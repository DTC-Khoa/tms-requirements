# Bộ issue mẫu TMS

## NEED

### NEED-01: Tự động hóa đăng ký môn học
Giảm thời gian xử lý đăng ký môn học từ 5 ngày xuống dưới 1 ngày và giảm sai sót dưới 0.1%.

Labels: `NEED-01`, `P0-Critical`, `needs-analysis`

### NEED-02: Minh bạch thông tin đào tạo
Cung cấp chương trình đào tạo, tiến độ và kết quả học tập theo thời gian thực.

Labels: `NEED-02`, `P1-High`, `needs-analysis`

### NEED-03: Cảnh báo học vụ sớm
Phát hiện sớm nguy cơ nghỉ học, nợ môn và vi phạm tiến độ.

Labels: `NEED-03`, `P1-High`, `needs-analysis`

## FEAT

### FEAT-01: Đăng ký môn học trực tuyến
- NEED: NEED-01
- Kano: Performance
- Priority: P0-Critical
- UC: `UC-DK-01`, `UC-DK-02`, `UC-DK-03`
- Stakeholder: Sinh viên, Phòng Đào tạo

### FEAT-02: Xếp thời khóa biểu tự động
- NEED: NEED-01
- Kano: Delighter
- Priority: P1-High
- Stakeholder: Sinh viên

### FEAT-03: Tra cứu thông tin đào tạo
- NEED: NEED-02
- Kano: Basic
- Priority: P1-High
- Stakeholder: Sinh viên, Giảng viên

## UC

### UC-DK-01: Sinh viên đăng ký môn học
**User Story:** Là sinh viên, tôi muốn chọn môn học được mở để hoàn thành đăng ký học kỳ.

FEAT: FEAT-01

Acceptance Criteria:
- [ ] Sinh viên đã đăng nhập xem được danh sách môn được mở.
- [ ] Hệ thống kiểm tra điều kiện tiên quyết.
- [ ] Hệ thống kiểm tra sĩ số còn trống.
- [ ] Hệ thống kiểm tra lịch trùng.
- [ ] Email xác nhận được gửi trong 5 phút.

### UC-DK-02: Hủy đăng ký môn học
FEAT: FEAT-01

Acceptance Criteria:
- [ ] Sinh viên hủy môn trong thời hạn cho phép.
- [ ] Hệ thống hoàn lại slot ngay sau khi hủy.
- [ ] Email xác nhận hủy được gửi trong 5 phút.

### UC-DK-03: Xem lịch sử đăng ký
FEAT: FEAT-01

### UC-TK-01: Xem thời khóa biểu cá nhân
FEAT: FEAT-02

### UC-HV-01: Sinh viên xem cảnh báo học vụ
FEAT: FEAT-05

## SUPL

### SUPL-P-01
- FURPS+: P
- FEAT: FEAT-01, FEAT-02
- UC: UC-DK-01
- Yêu cầu: Phản hồi <= 2 giây với tối đa 5.000 CCU.

### SUPL-U-01
- FURPS+: U
- FEAT: FEAT-03
- Yêu cầu: Giao diện hoàn thành thao tác tra cứu trong tối đa 3 bước.

### SUPL-R-01
- FURPS+: R
- FEAT: FEAT-01
- Yêu cầu: Dịch vụ đăng ký duy trì availability 99.9%.
