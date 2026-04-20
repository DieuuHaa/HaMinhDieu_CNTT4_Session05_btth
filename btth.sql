-- 1. 
	-- việc sử dụng toán tử OR cho yêu cầu số 3 lại dễ làm hỏng toàn bộ điều kiện lọc của yêu cầu 1 và 2 vì:
		-- nếu ko có ngoặc sql sẽ hiểu là (đk1 và đk 2 và đk 3) hoặc đk 4 khi đó nếu đk 4 đúng thì sẽ bỏ qua các đk còn lại
	-- Kỹ thuật SQL nào (dấu gì) được dùng để khóa chặt bẫy này?
		-- dùng dấu ngoặc ( ) để nhóm dk
-- 2. 
	-- công thức: offset == (page -1)* 20
    -- backend: page = Math.max(1, page)
-- 3.
select order_id, user_id, total_amount, status, note,
case when total_amount > 4000000 then 'Nguy hiểm' else 'Bình thường' end as alert_level
from orders
where total_amount between 2000000 and 5000000
and status != 'CANCELLED'
and (note like '%gấp%' or user_id is null)
order by total_amount desc
limit 20 offset 40;