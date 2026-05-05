
-- cách 1: Sử dụng liên tiếp các toán tử = kết hợp với logic OR
SELECT * FROM Orders
WHERE cause = 'KHACH_HUY'
	OR cause = 'KHACH_HUY'
    OR cause = 'QUAN_DONG_CUA'
    OR cause = 'KHONG_CO_TAI_XE'
    OR cause = 'BOM_HANG';
    
    
-- cách 2:  Sử dụng toán tử tập hợp IN (...).
SELECT * FROM Orders
WHERE cause IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');

-- Bảng so sánh tiêu chí
-- CÁCH 1: Dài, lặp lại nhiều; Khả năng mở rộng kém (vì thêm 10 lí do sẽ có thêm 10 dòng OR); Hiệu năng SQL Engine có thể bị parse dài
-- CÁCH 2: Ngắn, rõ ràng; Khả năng mở rộng cao (chỉ cần thêm vào list lí do); Hiệu năng SQL Engine thường được optimize tốt hơn (hash lookup / set lookup)
-- Nếu hệ thống mạng chập chờn gửi xuống một mảng rỗng (không có nguyên nhân nào), bạn sẽ dùng logic code Backend chặn như thế nào để câu lệnh SQL không bị lỗi Syntax?: Tôi sẽ validate mảng ở backend. Nếu mảng rỗng thì không thực thi (hoặc trả về kết quả rỗng ngay). Nếu có dữ liệu thì đảm bảo không bao giờ sinh lỗi syntax