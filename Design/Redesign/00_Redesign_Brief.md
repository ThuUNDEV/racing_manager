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

## 8b. Quyết định thiết kế đã chốt (30/11/2026)

| Chủ đề | Quyết định |
|---|---|
| Nhận xe mới | **Mở hộp** là nguồn xe chính (đã chốt 30/11/2026, thay cho các nguồn mua Xu/tiến trình/sự kiện đề xuất trước). **Cộng thêm xe sở hữu từ gói IAP.** Hộp mua bằng gì (Xu, Gem, thưởng) chưa chốt. |
| Nâng cấp | **Hai lớp cộng với nhau** (đã chốt 30/11/2026): (1) nâng cấp **chung** Xe + Doanh thu bằng Xu như bản cũ; (2) **cấp riêng từng xe** bằng mảnh, mỗi cấp tăng chỉ số gốc của xe đó. Xe vì vậy khác nhau ở chỉ số gốc theo độ hiếm **và** cấp riêng. Thay thế quyết định trước "xe chỉ khác chỉ số gốc". |
| Cuộc đua | **8 xe đua cùng lúc**. Xe của người chơi lúc đầu là **xe yếu nhất** và được nâng cấp dần để lên top. |
| Độ hiếm | **4 bậc**. Độ hiếm **quyết định chỉ số gốc** của xe (xe hiếm hơn thì chỉ số gốc cao hơn). |
| Bảo hiểm hộp (pity) | **Có, 30 lần mở**: đến lần thứ 30 mà chưa ra Sử thi trở lên thì lần đó chắc chắn ra Sử thi hoặc cao hơn; ra Sử thi trở lên thì đếm lại. Giả định từ đề xuất của tôi, bạn chỉ xác nhận con số 30. Tỉ lệ rơi phải hiển thị trong game. Tỉ lệ từng bậc: chưa chốt. |
| Tỉ lệ rơi (Hộp Thường) | **Thường 60 % / Hiếm 30 % / Sử thi 9 % / Huyền thoại 1 %** (đã đồng ý; số khởi đầu, chưa cân bằng). |
| Tỉ lệ rơi (Hộp Hiếm) | **Cao hơn Hộp Thường ở các bậc hiếm** (đã chốt hướng). Số cụ thể chưa chốt; đề xuất: Thường 20 % / Hiếm 45 % / Sử thi 28 % / Huyền thoại 7 %. |
| Loại hộp | **2 loại theo phẩm**, mua bằng **Gem**. **Hộp Thường: 10 Gem/hộp, 100 Gem cho 10 hộp.** **Hộp Hiếm: 30 Gem/hộp** (10 hộp là 300 Gem, suy ra từ giá Hộp Thường nên **cần xác nhận**). Không giảm giá khi mở 10. |
| Xe trùng và mảnh | Mở trúng xe đã có thì nhận **mảnh cùng bậc** (Thường, Hiếm, Sử thi, Huyền thoại). Mảnh dùng để **nâng cấp riêng xe**; người chơi **chọn xe đích** (theo mẫu `Team_Manager`, mục 8c). Số mảnh mỗi lần trùng, và chi phí mỗi cấp: **đề xuất tạm bên dưới, chưa duyệt**. |
| Đề xuất mảnh (tạm) | Mỗi lần trùng: **Thường 5 / Hiếm 10 / Sử thi 25 / Huyền thoại 50 mảnh** (cùng cỡ gói mảnh 5/10/25/50 của tham chiếu). Chi phí lên cấp L (1 đến 10): **Thường 100×L, Hiếm 75×L, Sử thi 35×L, Huyền thoại 10×L** (sao chép mẫu tham chiếu; bậc cao tốn ít hơn). Tổng lên cấp 10: 5.500 / 4.125 / 1.925 / 550. **Cảnh báo:** nguồn mảnh duy nhất của ta là xe trùng từ hộp, nên các con số này nhiều khả năng quá cao; phải cân bằng bằng bảng tính. |
| Chỉ số theo độ hiếm | **Bảng cố định, không dùng công thức** (tham chiếu `Team_Manager/data/garage.json`: tỉ lệ 2:5:10 giữa Hiếm, Sử thi, Huyền thoại). Giá trị tạm dùng: chỉ số gốc **Thường 10, Hiếm 20, Sử thi 50, Huyền thoại 100**; bonus % khi dùng **0 / +10 / +20 / +50 %**. Nằm trong `data/*.json`; là điểm xuất phát, phải cân bằng lại theo thang sức mạnh thật. |
| Đối thủ | 7 xe đối thủ có sức mạnh **theo giải** (tham chiếu tăng khoảng ×2 mỗi giải), không theo độ hiếm. Cần bạn xác nhận. |
| Đổi xe | Người chơi **đổi xe đua bất cứ lúc nào** trong bộ sưu tập; nâng cấp chung nên đổi xe không mất tiến trình nâng cấp. Sưu tập giúp có xe chỉ số gốc cao hơn để đua. |
| Tay đua | **Giữ** hệ thống tay đua như bản cũ (huấn luyện, phong cách, thể lực). |
| Thời lượng đua | **Giữ nguyên** bản cũ (`Design/10_Continuous_Race_Loop.md`, mặc định 60 giây/lượt, đếm ngược 3 giây). Brief trước ghi 45 giây là không còn đúng. |
| Code cũ | **Giữ nguyên** đến khi bản dựng thử mới xong. Asset UI cũ đã xoá (commit `86d796f`). |
| Bản dựng thử đầu | Chỉ **Đua + Xe + một giải**. |
| Giải đấu | **Giữ nguyên** cấu trúc giải, chặng, thăng hạng như bản cũ (`Design/22_Race_Classes.md`, tài liệu giải liên quan). |
| IAP và quảng cáo | **Giữ nguyên** gói IAP và quảng cáo như bản cũ (`Design/28_IAP_Packs.md`, `Design/26_Ads_Placements.md`), **cộng thêm** gói bán xe. |

### Câu hỏi còn mở sau các quyết định trên

- Số mảnh mỗi lần trùng và chi phí mỗi cấp (đề xuất tạm ở bảng trên) có hợp lý không? Xe Thường có cần nâng cấp riêng không?
- Tỉ lệ rơi Hộp Hiếm (đề xuất: Thường 20 / Hiếm 45 / Sử thi 28 / Huyền thoại 7 %) và giá 10 hộp Hộp Hiếm (300 Gem?).
- Pity 30 tính chung hay riêng từng loại hộp, và áp cho Sử thi hay Huyền thoại?
- Mỗi bậc có bao nhiêu xe? Mỗi lần mở rơi xe nào trong bậc (đều hay có trọng số)?
- Giá Gem phải khớp bậc Gem hiện tại (50/275/600/1300/3500) để tính chi phí mở hộp.

## 8c. Tham chiếu từ Team_Manager (Race Star – Team Manager 1.9.0)

Nguồn: `/home/thupv/Desktop/DataSSD/Team_Manager/data/odin/GarageConfig`, `LuckyDrawConfig`, `data/localization_en.json`. Nhãn: **Observed** = đọc trực tiếp từ dữ liệu; **Inferred** = suy ra.

- **Xe và độ hiếm (Observed):** mỗi loại xe có 4 xe, một xe cho mỗi bậc (0, 2000, 3000, 4000); 6 loại xe nên 24 xe. Mỗi xe có 10 level riêng.
- **Mảnh theo bậc (Observed):** có "Rare / Epic / Legendary Garage Shards" riêng; nhận mảnh thì **chọn xe đích** ("Pick a car for these shards"). Nâng cấp xe tốn mảnh cùng bậc.
- **Chi phí nâng cấp xe, level 1 đến 10 (Observed):** Hiếm 75, 150, 225... 750 (tổng 4.125 mảnh); Sử thi 35, 70... 350 (tổng 1.925); Huyền thoại 10, 20... 100 (tổng 550). Bậc càng cao thì tổng mảnh càng ít, vì mảnh bậc cao khó kiếm hơn.
- **Trùng xe (Inferred):** `DuplicateShardBundle` (343, 353, 363) có vẻ là **mã gói mảnh**, không phải số mảnh. Số mảnh thật: chưa biết. Với skin trùng, `LuckyDrawConfig` đổi thành gói `ShardBundle_Legendary_50` (50 mảnh Huyền thoại).
- **Bảo hiểm (Observed một phần):** có chuỗi "Guaranteed {rarity} in {N} draws" cho gói tay đua; giá trị N không có trong dữ liệu đọc được.
- **Giá quay (Observed):** vòng quay sự kiện tăng giá theo lượt (20, 60, 120... 2.400 Gem), không phải giá cố định như hộp của bạn.
- **Ý nghĩa cho game này:** chia mảnh theo bậc, chọn xe đích, và tổng mảnh giảm dần theo bậc là mẫu đã được dùng thực tế. Các con số cụ thể của ta phải tự cân bằng.

## 9. Kế hoạch triển khai (sau khi duyệt)

1. Duyệt brief này (thể loại, tầng, tab, hướng mỹ thuật).
2. Sinh thử 6 xe Toy Garage (nền trong suốt, cùng góc nhìn) để kiểm tra nhất quán; làm nốt concept các màn còn lại (Đội, Cửa hàng, thăng hạng, offline). Lưu trong `Design/Concepts/` kèm prompt.
3. Viết spec chi tiết: kinh tế (bảng tính), dữ liệu JSON, cây node.
4. Dựng vertical slice trong thư mục mới (`v2/`): Đua + Xe + 1 giải, dùng lại `core/` thuần logic, i18n, Horus, `tools/`.
5. Test headless cho logic mới, rồi chụp UI ở 320/390/412.
6. Chuyển phần còn lại, loại bỏ code cũ khi vertical slice được duyệt.

## 10. Câu hỏi mở

- (Đã trả lời mục 8b: giữ code cũ đến khi slice mới xong.)
