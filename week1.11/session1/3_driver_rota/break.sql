UPDATE driver_rota SET zone_manager_phone = '01134960999' WHERE driver_id = 3 AND shift_date = '2026-12-01' ;
INSERT INTO driver_rota (driver_id, driver_name) VALUES (9, 'Leo GRANT ');

DELETE FROM driver_rota WHERE driver_id = 7;
SELECT driver_name, drier_phone, vehicle_reg FROM driver_rota; 
