# U3_bag — Mở khóa Túi (im lặng)

**Mục đích:** Mở tab Túi theo lượt; chỉ có chấm đỏ báo tính năng mới, không hộp thoại.

**Bắt đầu:** Sau 4 lượt hoàn tất, hướng dẫn ở `bag`.

**Hoàn thành:** Người chơi vào tab/nút của tính năng; hệ thống ghi đã xem, không hiện hộp thoại.

**Nguồn chạy thật:** [data/tutorials/features/gear_bag.json](../../data/tutorials/features/gear_bag.json).

## Kịch bản

Không có lời thoại. Tính năng mở theo lượt; chấm đỏ ở tab báo tính năng mới.

## Kiểm tra riêng

`godot --path . -s res://tools/preview_tutorial_story.gd -- --lesson=U3_bag`

Bản thử dùng save riêng, chuẩn bị sẵn điều kiện của tutorial này. Các số `%s`, `%d` được thay bằng trạng thái thật.

Với tutorial tính năng, thêm `--from=shop` (hoặc `bag`, `league`, `team`, `race`) để kiểm tra tự kích hoạt và dẫn đường từ tab khác.

## Sửa và đồng bộ

Sửa mục tiêu, điều kiện, stage hoặc mục tiêu chỉ dẫn trong file JSON tương ứng; sửa lời trong `i18n/vi.json` theo khóa trên. Chạy `python3 tools/export_tutorial_scripts.py` để cập nhật tài liệu.
