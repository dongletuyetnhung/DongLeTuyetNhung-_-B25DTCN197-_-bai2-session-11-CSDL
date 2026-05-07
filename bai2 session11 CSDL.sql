DELIMITER //
create procedure AddInventory(in p_item_id int, in p_quantity int )
begin 
update Inventory
set stock_quantity = stock_quantity + p_quantity
where item_id = p_item_id 
	and p_quantity > 0 ;
end //
DELIMITER ;
call AddInventory (10, -500);

-- khi p_quantity là số âm (-500), hệ thống sẽ thực hiện phép trừ tồn kho 
-- thay vì cộng thêm hàng, dẫn đến mất hàng trong kho.