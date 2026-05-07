-- Bảo vệ quan điểm
-- Trong hệ thống có 5 triệu users, NOT EXISTS hiệu quả hơn NOT IN.
-- Cơ chế Short-circuit của EXISTS
-- EXISTS hoạt động theo kiểu dừng sớm:
-- Chỉ cần tìm thấy 1 dòng phù hợp trong bảng Payments thì nó dừng kiểm tra ngay.
-- Không cần quét hết toàn bộ dữ liệu.
-- Điều này giúp giảm rất nhiều thời gian xử lý khi dữ liệu lớn.
-- Vì sao NOT EXISTS tốt hơn NOT IN?
-- NOT IN thường phải:
-- tạo danh sách toàn bộ kết quả từ Subquery,rồi mới đem đi so sánh.Với bảng hàng triệu bản ghi sẽ rất tốn bộ nhớ và CPU.
-- Ngoài ra NOT IN còn dễ gặp lỗi logic nếu Subquery chứa NULL.
-- Trong khi đó NOT EXISTS: dùng Correlated Subquery,kiểm tra từng học viên,thấy dữ liệu khớp là dừng ngay,tối ưu hơn cho Database lớn.
-- => Vì vậy Dev B thắng về hiệu năng.

-- Câu lệnh SQL
SELECT s.emailFROM Students s
WHERE NOT EXISTS (    SELECT 1    
FROM Payments p    
WHERE p.student_id = s.student_id  
 AND YEAR(p.payment_date) = 2024);
 
-- Ý nghĩa
-- Quét từng học viên trong Students
-- Kiểm tra xem học viên đó có thanh toán trong năm 2024 không
-- Nếu không tồn tại thanh toán (NOT EXISTS) thì lấy email ra danh sách “Học viên ngủ đông”.

