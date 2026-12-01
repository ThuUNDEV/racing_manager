# U4_shop — Mở phụ kiện đầu tiên

**Mục đích:** Dùng coupon mở đúng một gói và hiểu phụ kiện tăng Power cho đội.

**Bắt đầu:** Sau 3 lượt hoàn tất, hướng dẫn ở `shop`.

**Hoàn thành:** Thực hiện thao tác được hướng dẫn thành công, rồi xác nhận kết quả; không yêu cầu mua thêm lần nữa.

**Nguồn chạy thật:** [data/tutorials/features/first_gear_pack.json](../../data/tutorials/features/first_gear_pack.json).

## Kịch bản

### Chỉ tab (tối đa một dòng, bàn tay chỉ tab, người chơi bấm tab)

> Có coupon mở gói phụ kiện rồi, Sếp! Vào Shop thử nhé.

Khóa lời thoại: `data.tutorial.nav_gear_pack`.

### Stage 0

**Nhịp 1:**

> Sếp bấm nút sáng để mở gói phụ kiện bằng coupon, không tốn gem.

Khóa lời thoại: `data.tutorial.open_gear_pack`.

### Stage 1

**Nhịp 1:**

> Phụ kiện đóng góp %s Power cho đội rồi!

Khóa lời thoại: `data.tutorial.gear_pack_result`.

## Kiểm tra riêng

`godot --path . -s res://tools/preview_tutorial_story.gd -- --lesson=U4_shop`

Bản thử dùng save riêng, chuẩn bị sẵn điều kiện của tutorial này. Các số `%s`, `%d` được thay bằng trạng thái thật.

Với tutorial tính năng, thêm `--from=shop` (hoặc `bag`, `league`, `team`, `race`) để kiểm tra tự kích hoạt và dẫn đường từ tab khác.

## Sửa và đồng bộ

Sửa mục tiêu, điều kiện, stage hoặc mục tiêu chỉ dẫn trong file JSON tương ứng; sửa lời trong `i18n/vi.json` theo khóa trên. Chạy `python3 tools/export_tutorial_scripts.py` để cập nhật tài liệu.
