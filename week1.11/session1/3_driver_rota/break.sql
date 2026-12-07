SELECT * FROM driver_rota
.schema
driver_id
driver_name
driver_phone
vehicle_reg
vehicle_type
shift_date
zone
zone_manager
mgr_phone
zones_covered

-- Update
UPDATE driver_rota SET mgr_phone = '0113 496 0999' WHERE driver_id = 3 AND shift_date =
'2026-12-01';
SELECT DISTINCT mgr_phone FROM driver_rota WHERE zone_manager = 'Dan Okafor';
-- Insert
INSERT INTO driver_rota (driver_id, driver_name) VALUES (9, 'Leo Grant');
Error near line 5: NOT NULL constraint failed: driver_rota.shift_date
-- Delete
DELETE FROM driver_rota () VALUES ('Amira')