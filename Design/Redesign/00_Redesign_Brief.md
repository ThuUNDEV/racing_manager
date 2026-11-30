# Racing Manager — Brief thiết kế lại từ đầu

Ngày: 30/11/2026. Trạng thái: **bản nháp để duyệt; chưa đụng code, dữ liệu, save**.
Branch thử nghiệm: `rc_0.0.1.0` (dùng để thí nghiệm AI agent). Code và tài liệu cũ (`Design/01..36`) giữ nguyên làm tham chiếu.

## 1. Phạm vi đã chốt và giả định

- Chốt: thiết kế lại **cả gameplay, UI và hướng mỹ thuật** (không bắt buộc giữ Soft Miniature).
- Giả định (chưa được xác nhận, cần duyệt): giữ thể loại **idle/manager đua xe**, màn dọc, web/mobile qua Horus SDK, 8 ngôn ngữ, Godot 4.7.
- Đã chốt: giữ idle/manager, xe tự chạy; chỉ nâng cấp như bản cũ; giữ cơ chế nâng cấp Xe + Doanh thu (8 nâng cấp).
- Đã chốt (30/11/2026): giữ chủ đề xe; đối tượng **cả nam và nữ**; giọng điệu **vui nhộn**; trọng tâm **phát triển đội đua và sở hữu xe** (sưu tập, tuỳ biến, khoe garage), đua là phần minh hoạ kết quả.
- Giả định: không xoá code cũ; bản mới dựng song song rồi mới thay thế.
- Mọi con số dưới đây là **giá trị khởi đầu cho playtest**, không phải cân bằng đã xác nhận.

## 2. Vấn đề của bản hiện tại (rút từ CLAUDE.md và Design/)

- Nhiều lớp chồng nhau: 8 nâng cấp, 5 tab, giải, tay đua, gear, trophy, spectators, IAP pack, daily, ads. Người chơi mới khó thấy đâu là việc chính.
- Đua tự lặp không nút bấm khiến người chơi ít quyết định có ý nghĩa ngoài việc bấm nâng cấp.
- Tài liệu bị chia thành bản "Superseded" và nhiều bản đánh số trùng; mỹ thuật đã đổi hướng nhiều lần (glossy -> shop xanh trắng -> Soft Miniature), `shop_page.gd` còn skin cũ.

## 3. Trụ cột thiết kế mới

1. **Một quyết định chính mỗi phút**: người chơi luôn biết "việc đáng làm nhất bây giờ" (một gợi ý duy nhất, không cần đọc menu).
2. **Đua là phần thưởng nhìn thấy được**: cuộc đua ngắn, dễ đọc, có khoảnh khắc (vượt, về nhất) thay vì chỉ nền chạy.
3. **Tiến trình theo tầng rõ ràng**: mỗi tầng mở đúng một cơ chế mới, không mở nhiều thứ cùng lúc.
4. **Kinh tế có số lớn nhưng đọc được**: một loại tiền chính, một loại tiền hiếm, một loại tài nguyên của tầng.
5. **Mỹ thuật nhất quán một hướng** và dựng từ một bộ token (màu, bo góc, bóng, chữ) duy nhất.

## 4. Vòng chơi đề xuất

```text
Đua (tự động, ~45 s) -> Thưởng tiền + điểm -> Nâng cấp (như bản cũ)
-> Xe/đội mạnh hơn -> Đua tiếp, mở đường/giải khó hơn
```

- **Vòng ngắn (giây)**: xem đua, nhận tiền, bấm nâng cấp được gợi ý.
- **Vòng giữa (phút)**: thắng chặng để lấy điểm giải, thăng hạng, mở chặng mới.
- **Vòng dài (ngày)**: sưu tập tay đua/xe, xây đội (garage, tay đua), sự kiện mùa, quà hằng ngày.
- Offline: thu nhập tích luỹ theo trần giờ, nhận khi quay lại (giữ ý tưởng cũ).
- Quyết định của người chơi (**đã chốt 30/11/2026**): chỉ nâng cấp như bản cũ, không có thẻ chiến thuật hay lựa chọn sau chặng. Chiều sâu đến từ thứ tự đầu tư và ghép tay đua với xe.

## 5. Tầng tiến trình (mỗi tầng mở một thứ)

| Tầng | Mở khoá | Mục tiêu người chơi |
|---|---|---|
| 1. Garage | 1 xe, nâng cấp Xe + Doanh thu | hiểu "tiền -> xe mạnh hơn -> thắng" |
| 2. Giải | bảng điểm, thăng hạng | thắng để lên hạng |
| 3. Tay đua | tuyển, huấn luyện, phong cách | ghép tay đua với xe |
| 4. Nâng cấp sâu | các bậc nâng cấp cao, trophy | đầu tư dài hạn |
| 5. Đội | cơ sở (garage, pit, fan), thu nhập thụ động | tối ưu dài hạn |
| 6. Sự kiện | mùa giới hạn, bảng xếp hạng | gắn bó theo ngày/tuần |

Tab chính giảm còn **4**: Đua, Xe, Đội, Cửa hàng. Giải nằm trong tab Đua (dải chặng + bảng điểm), không thành tab riêng.

## 6. Kinh tế (khung, chưa có số)

- Tiền chính: **Xu** (số lớn, định dạng `Balance.fmt_*`).
- Tiền hiếm: **Gem** (gói IAP, quà, mốc). Giữ ý tưởng bậc gem hiện tại làm điểm bắt đầu để kiểm.
- Tài nguyên tầng: **Điểm giải** (không mua được bằng tiền thật).
- Quảng cáo: chỉ dạng người chơi chủ động xem để nhân thưởng (x2 thưởng chặng, hồi thể lực).
- Mọi giá, thưởng nằm trong `data/*.json`, không hardcode.
- Việc cần làm trước khi chốt số: mô hình bảng tính thời gian đạt từng tầng (mục tiêu đề xuất: tầng 2 trong 10 phút đầu, tầng 4 trong ngày đầu).

## 7. Màn hình

1. **Đua**: sân đua lớn chiếm ~50% chiều cao, dải chặng + vị trí hiện tại, nút gợi ý hành động duy nhất, thẻ thưởng.
2. **Xe**: giữ cơ chế nâng cấp hiện tại với hai nhánh **Xe** (tăng sức mạnh đua) và **Doanh thu** (tăng thu nhập), 8 nâng cấp như bản cũ (`Design/11_Eight_Upgrades.md`); xem trước thay đổi chỉ số.
3. **Đội**: tay đua, cơ sở, thành tích.
4. **Cửa hàng**: gói, gem, quảng cáo thưởng; thứ tự cố định.
5. Popup: kết quả chặng, offline, quà hằng ngày, thăng hạng.

## 8. Hướng mỹ thuật (**đã chốt 30/11/2026: hướng 1 Toy Garage**)

Tiêu chí: vui nhộn, thân thiện với cả nam và nữ, nhấn mạnh **xe để sưu tập và đội đua có cá tính** (tay đua, thợ máy, linh vật). Tránh màu và biểu tượng thiên về một giới. Mỗi hướng sẽ được tạo ảnh concept (màn Đua, màn Garage/Xe, màn Đội, một popup) khi có công cụ tạo ảnh; prompt lưu cùng ảnh theo `CLAUDE.md`.

- **A. Toy Garage (xe đồ chơi)**: xe mập tròn như đồ chơi, màu kẹo, bóng mềm, garage như hộp đồ chơi. Gần Soft Miniature hiện tại nên tái dùng được nhiều asset và token. Dễ tạo cảm giác "muốn sưu tập".
- **B. Cartoon Team (hoạt hình đội đua)**: tay đua và thợ máy là nhân vật hoạt hình đa dạng giới, biểu cảm lớn, xe có mắt/mặt tuỳ chọn, linh vật đội. Nhấn mạnh "đội" nhất, tốn công nhân vật nhất.
- **C. Pop Sticker (sticker/pop art phẳng)**: hình khối phẳng, viền dày, màu tươi, nhãn dán và huy hiệu đội. Dễ làm hàng loạt xe và skin, hợp tuỳ biến (decal, màu sơn).

Khuyến nghị: **A** nếu muốn tận dụng nền hiện tại, **B** nếu muốn đội đua là điểm khác biệt, kết hợp tuỳ biến decal của C trong Garage.

### Quyết định

- **Chọn Toy Garage**: xe mập như đồ chơi, màu kẹo, panel bo tròn mềm, garage như hộp đồ chơi. Đã so với 9 phong cách khác trên cùng màn Cars (`Design/Concepts/Redesign_v2_compare/`); phân vân với Clay 3D (hướng 7) nhưng chọn hướng 1 vì dễ làm asset nhất quán và tái dùng được nền Soft Miniature.
- Ảnh tham chiếu đã duyệt: `Design/Concepts/Redesign_v2_compare/01_toy_garage.png`, bộ 4 màn `Design/Concepts/Redesign_v3_1vs7/*_1_toy.png` (Race, Upgrades, Popup). Prompt gốc lưu cạnh ảnh.
- Lưu ý: tên nâng cấp, giá, level, chỉ số trong ảnh concept là do model bịa, **không phải dữ liệu game**. Khi dựng thật phải lấy từ `data/*.json`.
- Việc cần kiểm trước khi sản xuất hàng loạt: sinh thử 6 xe cùng góc nhìn, ánh sáng, độ dày, nền trong suốt để xác nhận độ nhất quán (xem mục 9, bước 2).

## 9. Kế hoạch triển khai (sau khi duyệt)

1. Duyệt brief này (thể loại, tầng, tab, hướng mỹ thuật).
2. Sinh thử 6 xe Toy Garage (nền trong suốt, cùng góc nhìn) để kiểm tra nhất quán; làm nốt concept các màn còn lại (Đội, Cửa hàng, thăng hạng, offline). Lưu trong `Design/Concepts/` kèm prompt.
3. Viết spec chi tiết: kinh tế (bảng tính), dữ liệu JSON, cây node.
4. Dựng vertical slice trong thư mục mới (`v2/`): Đua + Xe + 1 giải, dùng lại `core/` thuần logic, i18n, Horus, `tools/`.
5. Test headless cho logic mới, rồi chụp UI ở 320/390/412.
6. Chuyển phần còn lại, loại bỏ code cũ khi vertical slice được duyệt.

## 10. Câu hỏi mở

- Xoá code cũ ngay hay giữ đến khi slice mới xong?
