-- Công cụ: Sử dụng biểu thức logic CASE WHEN ... THEN ... END.
-- Cơ chế: Cho phép kiểm tra các điều kiện rẽ nhánh (tương tự IF-ELSE) ngay trong lệnh SELECT.
-- Tạo cột ảo: Dùng từ khóa AS Xep_Hang để đặt tên cho cột kết quả mà không cần thay đổi cấu trúc bảng Users hiện có.

-- Vấn đề: Giá trị NULL là trạng thái "chưa xác định", không thể so sánh bằng các toán tử như >, < hay =.
-- Giải pháp: * Sử dụng toán tử IS NULL để kiểm tra dữ liệu trống.
-- Thứ tự ưu tiên: Đưa điều kiện WHEN total_orders IS NULL lên vị trí đầu tiên trong khối CASE để "tóm" lấy những khách hàng mới trước khi thực hiện các phép so sánh số học khác.
-- Kết quả: Gán nhãn mặc định là 'Bạc' cho trường hợp này để đảm bảo báo cáo luôn đầy đủ và chính xác.

SELECT 
    full_name AS Ten_Khach_Hang,
    CASE 
        WHEN total_orders IS NULL THEN 'Bạc'
        WHEN total_orders > 500 THEN 'Kim Cương'
        WHEN total_orders >= 100 AND total_orders <= 500 THEN 'Vàng'
        ELSE 'Bạc'
    END AS Xep_Hang
FROM Users;