-- Add the Internet of Things category, courses, quiz rows, and trending flags.
-- Non-destructive: does not drop users, courses, or quiz attempts.
-- Safe to run more than once.
USE course2quiz;

SET @db := DATABASE();

SET @course_trending := (
  SELECT COUNT(*)
  FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = @db
    AND TABLE_NAME = 'course'
    AND COLUMN_NAME = 'trending'
);
SET @course_sql := IF(
  @course_trending = 0,
  'ALTER TABLE course ADD COLUMN trending TINYINT(1) NOT NULL DEFAULT 0',
  'SELECT 1'
);
PREPARE course_stmt FROM @course_sql;
EXECUTE course_stmt;
DEALLOCATE PREPARE course_stmt;

SET @category_trending := (
  SELECT COUNT(*)
  FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = @db
    AND TABLE_NAME = 'category'
    AND COLUMN_NAME = 'trending'
);
SET @category_sql := IF(
  @category_trending = 0,
  'ALTER TABLE category ADD COLUMN trending TINYINT(1) NOT NULL DEFAULT 0',
  'SELECT 1'
);
PREPARE category_stmt FROM @category_sql;
EXECUTE category_stmt;
DEALLOCATE PREPARE category_stmt;

INSERT INTO category (id, category_title, category_name, parent_id, created, status, trending)
SELECT 11, 'Internet of Things', 'iot', 0, '01-01-2026', 1, 0
WHERE NOT EXISTS (SELECT 1 FROM category WHERE category_name = 'iot')
  AND NOT EXISTS (SELECT 1 FROM category WHERE id = 11);

INSERT INTO category (category_title, category_name, parent_id, created, status, trending)
SELECT 'Internet of Things', 'iot', 0, '01-01-2026', 1, 0
WHERE NOT EXISTS (SELECT 1 FROM category WHERE category_name = 'iot');

INSERT INTO course (id, course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 299, 'Arduino Basics', 'arduinobasics', c.id, 'assets/img/course/arduinobasics_thumb.png', '01-01-2026', '01-01-2026', 1, 1
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'arduinobasics')
AND NOT EXISTS (SELECT 1 FROM course WHERE id = 299);

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Arduino Basics', 'arduinobasics', c.id, 'assets/img/course/arduinobasics_thumb.png', '01-01-2026', '01-01-2026', 1, 1
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'arduinobasics');

UPDATE course
SET image_link = 'assets/img/course/arduinobasics_thumb.png', status = 1, updated = '01-01-2026', trending = 1
WHERE course_name = 'arduinobasics';

INSERT INTO course (id, course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 300, 'ESP32 Development', 'esp32development', c.id, 'assets/img/course/esp32development_thumb.png', '01-01-2026', '01-01-2026', 1, 1
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'esp32development')
AND NOT EXISTS (SELECT 1 FROM course WHERE id = 300);

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'ESP32 Development', 'esp32development', c.id, 'assets/img/course/esp32development_thumb.png', '01-01-2026', '01-01-2026', 1, 1
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'esp32development');

UPDATE course
SET image_link = 'assets/img/course/esp32development_thumb.png', status = 1, updated = '01-01-2026', trending = 1
WHERE course_name = 'esp32development';

INSERT INTO course (id, course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 301, 'Raspberry Pi for IoT', 'raspberrypiiot', c.id, 'assets/img/course/raspberrypiiot_thumb.png', '01-01-2026', '01-01-2026', 1, 1
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'raspberrypiiot')
AND NOT EXISTS (SELECT 1 FROM course WHERE id = 301);

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Raspberry Pi for IoT', 'raspberrypiiot', c.id, 'assets/img/course/raspberrypiiot_thumb.png', '01-01-2026', '01-01-2026', 1, 1
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'raspberrypiiot');

UPDATE course
SET image_link = 'assets/img/course/raspberrypiiot_thumb.png', status = 1, updated = '01-01-2026', trending = 1
WHERE course_name = 'raspberrypiiot';

INSERT INTO course (id, course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 302, 'MQTT Messaging', 'mqttmessaging', c.id, 'assets/img/course/mqttmessaging_thumb.png', '01-01-2026', '01-01-2026', 1, 1
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'mqttmessaging')
AND NOT EXISTS (SELECT 1 FROM course WHERE id = 302);

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'MQTT Messaging', 'mqttmessaging', c.id, 'assets/img/course/mqttmessaging_thumb.png', '01-01-2026', '01-01-2026', 1, 1
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'mqttmessaging');

UPDATE course
SET image_link = 'assets/img/course/mqttmessaging_thumb.png', status = 1, updated = '01-01-2026', trending = 1
WHERE course_name = 'mqttmessaging';

INSERT INTO course (id, course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 303, 'IoT Sensors and Actuators', 'iotsensors', c.id, 'assets/img/course/iotsensors_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'iotsensors')
AND NOT EXISTS (SELECT 1 FROM course WHERE id = 303);

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'IoT Sensors and Actuators', 'iotsensors', c.id, 'assets/img/course/iotsensors_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'iotsensors');

UPDATE course
SET image_link = 'assets/img/course/iotsensors_thumb.png', status = 1, updated = '01-01-2026', trending = 0
WHERE course_name = 'iotsensors';

INSERT INTO course (id, course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 304, 'Embedded C for IoT', 'embeddedciot', c.id, 'assets/img/course/embeddedciot_thumb.png', '01-01-2026', '01-01-2026', 1, 1
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'embeddedciot')
AND NOT EXISTS (SELECT 1 FROM course WHERE id = 304);

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Embedded C for IoT', 'embeddedciot', c.id, 'assets/img/course/embeddedciot_thumb.png', '01-01-2026', '01-01-2026', 1, 1
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'embeddedciot');

UPDATE course
SET image_link = 'assets/img/course/embeddedciot_thumb.png', status = 1, updated = '01-01-2026', trending = 1
WHERE course_name = 'embeddedciot';

INSERT INTO course (id, course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 305, 'Node-RED Flows', 'noderedflows', c.id, 'assets/img/course/noderedflows_thumb.png', '01-01-2026', '01-01-2026', 1, 1
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'noderedflows')
AND NOT EXISTS (SELECT 1 FROM course WHERE id = 305);

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Node-RED Flows', 'noderedflows', c.id, 'assets/img/course/noderedflows_thumb.png', '01-01-2026', '01-01-2026', 1, 1
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'noderedflows');

UPDATE course
SET image_link = 'assets/img/course/noderedflows_thumb.png', status = 1, updated = '01-01-2026', trending = 1
WHERE course_name = 'noderedflows';

INSERT INTO course (id, course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 306, 'LoRaWAN Networks', 'lorawannetworks', c.id, 'assets/img/course/lorawannetworks_thumb.png', '01-01-2026', '01-01-2026', 1, 1
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'lorawannetworks')
AND NOT EXISTS (SELECT 1 FROM course WHERE id = 306);

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'LoRaWAN Networks', 'lorawannetworks', c.id, 'assets/img/course/lorawannetworks_thumb.png', '01-01-2026', '01-01-2026', 1, 1
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'lorawannetworks');

UPDATE course
SET image_link = 'assets/img/course/lorawannetworks_thumb.png', status = 1, updated = '01-01-2026', trending = 1
WHERE course_name = 'lorawannetworks';

INSERT INTO course (id, course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 307, 'Home Automation Basics', 'homeautomation', c.id, 'assets/img/course/homeautomation_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'homeautomation')
AND NOT EXISTS (SELECT 1 FROM course WHERE id = 307);

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Home Automation Basics', 'homeautomation', c.id, 'assets/img/course/homeautomation_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'homeautomation');

UPDATE course
SET image_link = 'assets/img/course/homeautomation_thumb.png', status = 1, updated = '01-01-2026', trending = 0
WHERE course_name = 'homeautomation';

INSERT INTO course (id, course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 308, 'Industrial IoT Overview', 'industrialiot', c.id, 'assets/img/course/industrialiot_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'industrialiot')
AND NOT EXISTS (SELECT 1 FROM course WHERE id = 308);

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Industrial IoT Overview', 'industrialiot', c.id, 'assets/img/course/industrialiot_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'industrialiot');

UPDATE course
SET image_link = 'assets/img/course/industrialiot_thumb.png', status = 1, updated = '01-01-2026', trending = 0
WHERE course_name = 'industrialiot';

INSERT INTO course (id, course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 309, 'IoT Device Security', 'iotdevicesecurity', c.id, 'assets/img/course/iotdevicesecurity_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'iotdevicesecurity')
AND NOT EXISTS (SELECT 1 FROM course WHERE id = 309);

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'IoT Device Security', 'iotdevicesecurity', c.id, 'assets/img/course/iotdevicesecurity_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'iotdevicesecurity');

UPDATE course
SET image_link = 'assets/img/course/iotdevicesecurity_thumb.png', status = 1, updated = '01-01-2026', trending = 0
WHERE course_name = 'iotdevicesecurity';

INSERT INTO course (id, course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 310, 'Edge Computing for IoT', 'edgecomputingiot', c.id, 'assets/img/course/edgecomputingiot_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'edgecomputingiot')
AND NOT EXISTS (SELECT 1 FROM course WHERE id = 310);

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Edge Computing for IoT', 'edgecomputingiot', c.id, 'assets/img/course/edgecomputingiot_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'edgecomputingiot');

UPDATE course
SET image_link = 'assets/img/course/edgecomputingiot_thumb.png', status = 1, updated = '01-01-2026', trending = 0
WHERE course_name = 'edgecomputingiot';

INSERT INTO course (id, course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 311, 'Zigbee and Thread', 'zigbeethread', c.id, 'assets/img/course/zigbeethread_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'zigbeethread')
AND NOT EXISTS (SELECT 1 FROM course WHERE id = 311);

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Zigbee and Thread', 'zigbeethread', c.id, 'assets/img/course/zigbeethread_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'zigbeethread');

UPDATE course
SET image_link = 'assets/img/course/zigbeethread_thumb.png', status = 1, updated = '01-01-2026', trending = 0
WHERE course_name = 'zigbeethread';

INSERT INTO course (id, course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 312, 'BLE for IoT', 'bleiot', c.id, 'assets/img/course/bleiot_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'bleiot')
AND NOT EXISTS (SELECT 1 FROM course WHERE id = 312);

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'BLE for IoT', 'bleiot', c.id, 'assets/img/course/bleiot_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'bleiot');

UPDATE course
SET image_link = 'assets/img/course/bleiot_thumb.png', status = 1, updated = '01-01-2026', trending = 0
WHERE course_name = 'bleiot';

INSERT INTO course (id, course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 313, 'MicroPython on Boards', 'micropythonboards', c.id, 'assets/img/course/micropythonboards_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'micropythonboards')
AND NOT EXISTS (SELECT 1 FROM course WHERE id = 313);

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'MicroPython on Boards', 'micropythonboards', c.id, 'assets/img/course/micropythonboards_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'micropythonboards');

UPDATE course
SET image_link = 'assets/img/course/micropythonboards_thumb.png', status = 1, updated = '01-01-2026', trending = 0
WHERE course_name = 'micropythonboards';

INSERT INTO course (id, course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 314, 'GPIO and Serial Buses', 'gpioserialbuses', c.id, 'assets/img/course/gpioserialbuses_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'gpioserialbuses')
AND NOT EXISTS (SELECT 1 FROM course WHERE id = 314);

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'GPIO and Serial Buses', 'gpioserialbuses', c.id, 'assets/img/course/gpioserialbuses_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'gpioserialbuses');

UPDATE course
SET image_link = 'assets/img/course/gpioserialbuses_thumb.png', status = 1, updated = '01-01-2026', trending = 0
WHERE course_name = 'gpioserialbuses';

INSERT INTO course (id, course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 315, 'Sensor Calibration', 'sensorcalibration', c.id, 'assets/img/course/sensorcalibration_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'sensorcalibration')
AND NOT EXISTS (SELECT 1 FROM course WHERE id = 315);

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Sensor Calibration', 'sensorcalibration', c.id, 'assets/img/course/sensorcalibration_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'sensorcalibration');

UPDATE course
SET image_link = 'assets/img/course/sensorcalibration_thumb.png', status = 1, updated = '01-01-2026', trending = 0
WHERE course_name = 'sensorcalibration';

INSERT INTO course (id, course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 316, 'IoT Data Dashboards', 'iotdashboards', c.id, 'assets/img/course/iotdashboards_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'iotdashboards')
AND NOT EXISTS (SELECT 1 FROM course WHERE id = 316);

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'IoT Data Dashboards', 'iotdashboards', c.id, 'assets/img/course/iotdashboards_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'iotdashboards');

UPDATE course
SET image_link = 'assets/img/course/iotdashboards_thumb.png', status = 1, updated = '01-01-2026', trending = 0
WHERE course_name = 'iotdashboards';

INSERT INTO course (id, course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 317, 'Digital Twins Basics', 'digitaltwins', c.id, 'assets/img/course/digitaltwins_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'digitaltwins')
AND NOT EXISTS (SELECT 1 FROM course WHERE id = 317);

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Digital Twins Basics', 'digitaltwins', c.id, 'assets/img/course/digitaltwins_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'digitaltwins');

UPDATE course
SET image_link = 'assets/img/course/digitaltwins_thumb.png', status = 1, updated = '01-01-2026', trending = 0
WHERE course_name = 'digitaltwins';

INSERT INTO course (id, course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 318, 'CoAP and Lightweight Protocols', 'coapprotocol', c.id, 'assets/img/course/coapprotocol_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'coapprotocol')
AND NOT EXISTS (SELECT 1 FROM course WHERE id = 318);

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'CoAP and Lightweight Protocols', 'coapprotocol', c.id, 'assets/img/course/coapprotocol_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'coapprotocol');

UPDATE course
SET image_link = 'assets/img/course/coapprotocol_thumb.png', status = 1, updated = '01-01-2026', trending = 0
WHERE course_name = 'coapprotocol';

INSERT INTO course (id, course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 319, 'Firmware Updates for Devices', 'iotfirmwareota', c.id, 'assets/img/course/iotfirmwareota_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'iotfirmwareota')
AND NOT EXISTS (SELECT 1 FROM course WHERE id = 319);

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Firmware Updates for Devices', 'iotfirmwareota', c.id, 'assets/img/course/iotfirmwareota_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'iotfirmwareota');

UPDATE course
SET image_link = 'assets/img/course/iotfirmwareota_thumb.png', status = 1, updated = '01-01-2026', trending = 0
WHERE course_name = 'iotfirmwareota';

INSERT INTO course (id, course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 320, 'IoT Gateways', 'iotgateways', c.id, 'assets/img/course/iotgateways_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'iotgateways')
AND NOT EXISTS (SELECT 1 FROM course WHERE id = 320);

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'IoT Gateways', 'iotgateways', c.id, 'assets/img/course/iotgateways_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'iotgateways');

UPDATE course
SET image_link = 'assets/img/course/iotgateways_thumb.png', status = 1, updated = '01-01-2026', trending = 0
WHERE course_name = 'iotgateways';

INSERT INTO course (id, course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 321, 'Power Management for Devices', 'iotpowermgmt', c.id, 'assets/img/course/iotpowermgmt_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'iotpowermgmt')
AND NOT EXISTS (SELECT 1 FROM course WHERE id = 321);

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Power Management for Devices', 'iotpowermgmt', c.id, 'assets/img/course/iotpowermgmt_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'iotpowermgmt');

UPDATE course
SET image_link = 'assets/img/course/iotpowermgmt_thumb.png', status = 1, updated = '01-01-2026', trending = 0
WHERE course_name = 'iotpowermgmt';

INSERT INTO course (id, course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 322, 'RTOS for Embedded Devices', 'rtosembedded', c.id, 'assets/img/course/rtosembedded_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'rtosembedded')
AND NOT EXISTS (SELECT 1 FROM course WHERE id = 322);

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'RTOS for Embedded Devices', 'rtosembedded', c.id, 'assets/img/course/rtosembedded_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'rtosembedded');

UPDATE course
SET image_link = 'assets/img/course/rtosembedded_thumb.png', status = 1, updated = '01-01-2026', trending = 0
WHERE course_name = 'rtosembedded';

INSERT INTO course (id, course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 323, 'SCADA and IIoT', 'scadaiiot', c.id, 'assets/img/course/scadaiiot_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'scadaiiot')
AND NOT EXISTS (SELECT 1 FROM course WHERE id = 323);

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'SCADA and IIoT', 'scadaiiot', c.id, 'assets/img/course/scadaiiot_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'scadaiiot');

UPDATE course
SET image_link = 'assets/img/course/scadaiiot_thumb.png', status = 1, updated = '01-01-2026', trending = 0
WHERE course_name = 'scadaiiot';

INSERT INTO course (id, course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 324, 'Smart Agriculture IoT', 'smartagriculture', c.id, 'assets/img/course/smartagriculture_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'smartagriculture')
AND NOT EXISTS (SELECT 1 FROM course WHERE id = 324);

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Smart Agriculture IoT', 'smartagriculture', c.id, 'assets/img/course/smartagriculture_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'smartagriculture');

UPDATE course
SET image_link = 'assets/img/course/smartagriculture_thumb.png', status = 1, updated = '01-01-2026', trending = 0
WHERE course_name = 'smartagriculture';

INSERT INTO course (id, course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 325, 'Wearable IoT Devices', 'wearableiot', c.id, 'assets/img/course/wearableiot_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'wearableiot')
AND NOT EXISTS (SELECT 1 FROM course WHERE id = 325);

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Wearable IoT Devices', 'wearableiot', c.id, 'assets/img/course/wearableiot_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'wearableiot');

UPDATE course
SET image_link = 'assets/img/course/wearableiot_thumb.png', status = 1, updated = '01-01-2026', trending = 0
WHERE course_name = 'wearableiot';

INSERT INTO course (id, course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 326, 'IoT Cloud Platforms', 'iotcloudplatforms', c.id, 'assets/img/course/iotcloudplatforms_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'iotcloudplatforms')
AND NOT EXISTS (SELECT 1 FROM course WHERE id = 326);

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'IoT Cloud Platforms', 'iotcloudplatforms', c.id, 'assets/img/course/iotcloudplatforms_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'iotcloudplatforms');

UPDATE course
SET image_link = 'assets/img/course/iotcloudplatforms_thumb.png', status = 1, updated = '01-01-2026', trending = 0
WHERE course_name = 'iotcloudplatforms';

INSERT INTO course (id, course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 327, 'Time Series for IoT', 'iottimeseries', c.id, 'assets/img/course/iottimeseries_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'iottimeseries')
AND NOT EXISTS (SELECT 1 FROM course WHERE id = 327);

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Time Series for IoT', 'iottimeseries', c.id, 'assets/img/course/iottimeseries_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'iottimeseries');

UPDATE course
SET image_link = 'assets/img/course/iottimeseries_thumb.png', status = 1, updated = '01-01-2026', trending = 0
WHERE course_name = 'iottimeseries';

INSERT INTO course (id, course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 328, 'IoT Prototyping Labs', 'iotprototyping', c.id, 'assets/img/course/iotprototyping_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'iotprototyping')
AND NOT EXISTS (SELECT 1 FROM course WHERE id = 328);

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'IoT Prototyping Labs', 'iotprototyping', c.id, 'assets/img/course/iotprototyping_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'iot'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'iotprototyping');

UPDATE course
SET image_link = 'assets/img/course/iotprototyping_thumb.png', status = 1, updated = '01-01-2026', trending = 0
WHERE course_name = 'iotprototyping';

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does the Arduino setup() function do?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'arduinobasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does the Arduino setup() function do?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Runs once when the board starts', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'arduinobasics'
  AND q.question_title = 'What does the Arduino setup() function do?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Runs once when the board starts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Runs forever in a loop', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'arduinobasics'
  AND q.question_title = 'What does the Arduino setup() function do?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Runs forever in a loop'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compiles the sketch on the board', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'arduinobasics'
  AND q.question_title = 'What does the Arduino setup() function do?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compiles the sketch on the board'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does the Arduino setup() function do?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'arduinobasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does the Arduino setup() function do?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Runs once when the board starts', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'arduinobasics'
  AND q.question_title = 'What does the Arduino setup() function do?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Runs once when the board starts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Runs forever in a loop', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'arduinobasics'
  AND q.question_title = 'What does the Arduino setup() function do?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Runs forever in a loop'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compiles the sketch on the board', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'arduinobasics'
  AND q.question_title = 'What does the Arduino setup() function do?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compiles the sketch on the board'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'On a typical Uno, which pin type reads a changing analog voltage?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'arduinobasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'On a typical Uno, which pin type reads a changing analog voltage?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An analog input pin', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'arduinobasics'
  AND q.question_title = 'On a typical Uno, which pin type reads a changing analog voltage?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An analog input pin'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the USB port', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'arduinobasics'
  AND q.question_title = 'On a typical Uno, which pin type reads a changing analog voltage?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the USB port'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The reset button', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'arduinobasics'
  AND q.question_title = 'On a typical Uno, which pin type reads a changing analog voltage?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The reset button'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'On a typical Uno, which pin type reads a changing analog voltage?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'arduinobasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'On a typical Uno, which pin type reads a changing analog voltage?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An analog input pin', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'arduinobasics'
  AND q.question_title = 'On a typical Uno, which pin type reads a changing analog voltage?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An analog input pin'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the USB port', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'arduinobasics'
  AND q.question_title = 'On a typical Uno, which pin type reads a changing analog voltage?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the USB port'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The reset button', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'arduinobasics'
  AND q.question_title = 'On a typical Uno, which pin type reads a changing analog voltage?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The reset button'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is the Arduino Uno digital HIGH level commonly associated with?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'arduinobasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is the Arduino Uno digital HIGH level commonly associated with?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'About 5 volts', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'arduinobasics'
  AND q.question_title = 'What is the Arduino Uno digital HIGH level commonly associated with?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'About 5 volts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'About 48 volts', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'arduinobasics'
  AND q.question_title = 'What is the Arduino Uno digital HIGH level commonly associated with?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'About 48 volts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Zero volts only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'arduinobasics'
  AND q.question_title = 'What is the Arduino Uno digital HIGH level commonly associated with?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Zero volts only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is the Arduino Uno digital HIGH level commonly associated with?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'arduinobasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is the Arduino Uno digital HIGH level commonly associated with?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'About 5 volts', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'arduinobasics'
  AND q.question_title = 'What is the Arduino Uno digital HIGH level commonly associated with?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'About 5 volts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'About 48 volts', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'arduinobasics'
  AND q.question_title = 'What is the Arduino Uno digital HIGH level commonly associated with?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'About 48 volts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Zero volts only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'arduinobasics'
  AND q.question_title = 'What is the Arduino Uno digital HIGH level commonly associated with?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Zero volts only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why call pinMode() before using a GPIO pin?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'arduinobasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why call pinMode() before using a GPIO pin?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It sets whether the pin is an input or an output', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'arduinobasics'
  AND q.question_title = 'Why call pinMode() before using a GPIO pin?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It sets whether the pin is an input or an output'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It formats the flash memory', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'arduinobasics'
  AND q.question_title = 'Why call pinMode() before using a GPIO pin?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It formats the flash memory'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It assigns a Wi-Fi password', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'arduinobasics'
  AND q.question_title = 'Why call pinMode() before using a GPIO pin?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It assigns a Wi-Fi password'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why call pinMode() before using a GPIO pin?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'arduinobasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why call pinMode() before using a GPIO pin?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It sets whether the pin is an input or an output', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'arduinobasics'
  AND q.question_title = 'Why call pinMode() before using a GPIO pin?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It sets whether the pin is an input or an output'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It formats the flash memory', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'arduinobasics'
  AND q.question_title = 'Why call pinMode() before using a GPIO pin?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It formats the flash memory'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It assigns a Wi-Fi password', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'arduinobasics'
  AND q.question_title = 'Why call pinMode() before using a GPIO pin?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It assigns a Wi-Fi password'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does Serial.begin(9600) configure?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'arduinobasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does Serial.begin(9600) configure?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The serial port baud rate', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'arduinobasics'
  AND q.question_title = 'What does Serial.begin(9600) configure?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The serial port baud rate'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The CPU clock divider', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'arduinobasics'
  AND q.question_title = 'What does Serial.begin(9600) configure?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The CPU clock divider'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The analog reference voltage', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'arduinobasics'
  AND q.question_title = 'What does Serial.begin(9600) configure?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The analog reference voltage'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does Serial.begin(9600) configure?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'arduinobasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does Serial.begin(9600) configure?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The serial port baud rate', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'arduinobasics'
  AND q.question_title = 'What does Serial.begin(9600) configure?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The serial port baud rate'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The CPU clock divider', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'arduinobasics'
  AND q.question_title = 'What does Serial.begin(9600) configure?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The CPU clock divider'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The analog reference voltage', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'arduinobasics'
  AND q.question_title = 'What does Serial.begin(9600) configure?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The analog reference voltage'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which radios are commonly built into an ESP32?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'esp32development'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which radios are commonly built into an ESP32?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Wi-Fi and Bluetooth', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'esp32development'
  AND q.question_title = 'Which radios are commonly built into an ESP32?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Wi-Fi and Bluetooth'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only LoRaWAN', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'esp32development'
  AND q.question_title = 'Which radios are commonly built into an ESP32?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only LoRaWAN'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only Ethernet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'esp32development'
  AND q.question_title = 'Which radios are commonly built into an ESP32?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only Ethernet'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which radios are commonly built into an ESP32?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'esp32development'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which radios are commonly built into an ESP32?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Wi-Fi and Bluetooth', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'esp32development'
  AND q.question_title = 'Which radios are commonly built into an ESP32?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Wi-Fi and Bluetooth'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only LoRaWAN', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'esp32development'
  AND q.question_title = 'Which radios are commonly built into an ESP32?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only LoRaWAN'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only Ethernet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'esp32development'
  AND q.question_title = 'Which radios are commonly built into an ESP32?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only Ethernet'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a GPIO pin used for on an ESP32?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'esp32development'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a GPIO pin used for on an ESP32?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Reading or driving digital signals', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'esp32development'
  AND q.question_title = 'What is a GPIO pin used for on an ESP32?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Reading or driving digital signals'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Storing the compiled firmware only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'esp32development'
  AND q.question_title = 'What is a GPIO pin used for on an ESP32?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Storing the compiled firmware only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Cooling the chip', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'esp32development'
  AND q.question_title = 'What is a GPIO pin used for on an ESP32?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Cooling the chip'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a GPIO pin used for on an ESP32?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'esp32development'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a GPIO pin used for on an ESP32?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Reading or driving digital signals', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'esp32development'
  AND q.question_title = 'What is a GPIO pin used for on an ESP32?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Reading or driving digital signals'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Storing the compiled firmware only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'esp32development'
  AND q.question_title = 'What is a GPIO pin used for on an ESP32?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Storing the compiled firmware only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Cooling the chip', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'esp32development'
  AND q.question_title = 'What is a GPIO pin used for on an ESP32?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Cooling the chip'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why can ESP32 deep sleep reduce battery use?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'esp32development'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why can ESP32 deep sleep reduce battery use?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The chip turns off most clocks and radios until a wake event', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'esp32development'
  AND q.question_title = 'Why can ESP32 deep sleep reduce battery use?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The chip turns off most clocks and radios until a wake event'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deep sleep always transmits faster', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'esp32development'
  AND q.question_title = 'Why can ESP32 deep sleep reduce battery use?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deep sleep always transmits faster'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deep sleep increases the supply voltage', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'esp32development'
  AND q.question_title = 'Why can ESP32 deep sleep reduce battery use?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deep sleep increases the supply voltage'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why can ESP32 deep sleep reduce battery use?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'esp32development'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why can ESP32 deep sleep reduce battery use?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The chip turns off most clocks and radios until a wake event', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'esp32development'
  AND q.question_title = 'Why can ESP32 deep sleep reduce battery use?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The chip turns off most clocks and radios until a wake event'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deep sleep always transmits faster', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'esp32development'
  AND q.question_title = 'Why can ESP32 deep sleep reduce battery use?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deep sleep always transmits faster'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deep sleep increases the supply voltage', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'esp32development'
  AND q.question_title = 'Why can ESP32 deep sleep reduce battery use?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deep sleep increases the supply voltage'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does the Arduino-ESP32 core let developers do?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'esp32development'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does the Arduino-ESP32 core let developers do?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Write ESP32 firmware with Arduino-style APIs', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'esp32development'
  AND q.question_title = 'What does the Arduino-ESP32 core let developers do?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Write ESP32 firmware with Arduino-style APIs'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Replace the chip with a Raspberry Pi', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'esp32development'
  AND q.question_title = 'What does the Arduino-ESP32 core let developers do?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Replace the chip with a Raspberry Pi'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disable all GPIO pins permanently', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'esp32development'
  AND q.question_title = 'What does the Arduino-ESP32 core let developers do?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disable all GPIO pins permanently'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does the Arduino-ESP32 core let developers do?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'esp32development'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does the Arduino-ESP32 core let developers do?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Write ESP32 firmware with Arduino-style APIs', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'esp32development'
  AND q.question_title = 'What does the Arduino-ESP32 core let developers do?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Write ESP32 firmware with Arduino-style APIs'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Replace the chip with a Raspberry Pi', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'esp32development'
  AND q.question_title = 'What does the Arduino-ESP32 core let developers do?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Replace the chip with a Raspberry Pi'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disable all GPIO pins permanently', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'esp32development'
  AND q.question_title = 'What does the Arduino-ESP32 core let developers do?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disable all GPIO pins permanently'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A dual-core ESP32 can do what with FreeRTOS tasks?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'esp32development'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A dual-core ESP32 can do what with FreeRTOS tasks?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Run work on two cores under the scheduler', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'esp32development'
  AND q.question_title = 'A dual-core ESP32 can do what with FreeRTOS tasks?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Run work on two cores under the scheduler'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Remove the need for any flash storage', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'esp32development'
  AND q.question_title = 'A dual-core ESP32 can do what with FreeRTOS tasks?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Remove the need for any flash storage'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Power the board from a GPIO pin', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'esp32development'
  AND q.question_title = 'A dual-core ESP32 can do what with FreeRTOS tasks?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Power the board from a GPIO pin'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A dual-core ESP32 can do what with FreeRTOS tasks?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'esp32development'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A dual-core ESP32 can do what with FreeRTOS tasks?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Run work on two cores under the scheduler', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'esp32development'
  AND q.question_title = 'A dual-core ESP32 can do what with FreeRTOS tasks?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Run work on two cores under the scheduler'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Remove the need for any flash storage', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'esp32development'
  AND q.question_title = 'A dual-core ESP32 can do what with FreeRTOS tasks?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Remove the need for any flash storage'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Power the board from a GPIO pin', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'esp32development'
  AND q.question_title = 'A dual-core ESP32 can do what with FreeRTOS tasks?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Power the board from a GPIO pin'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A Raspberry Pi is best described as what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'raspberrypiiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A Raspberry Pi is best described as what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A small Linux computer', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'raspberrypiiot'
  AND q.question_title = 'A Raspberry Pi is best described as what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A small Linux computer'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A bare 8-bit microcontroller only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'raspberrypiiot'
  AND q.question_title = 'A Raspberry Pi is best described as what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A bare 8-bit microcontroller only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A LoRaWAN radio module only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'raspberrypiiot'
  AND q.question_title = 'A Raspberry Pi is best described as what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A LoRaWAN radio module only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A Raspberry Pi is best described as what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'raspberrypiiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A Raspberry Pi is best described as what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A small Linux computer', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'raspberrypiiot'
  AND q.question_title = 'A Raspberry Pi is best described as what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A small Linux computer'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A bare 8-bit microcontroller only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'raspberrypiiot'
  AND q.question_title = 'A Raspberry Pi is best described as what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A bare 8-bit microcontroller only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A LoRaWAN radio module only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'raspberrypiiot'
  AND q.question_title = 'A Raspberry Pi is best described as what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A LoRaWAN radio module only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which interface on a Pi header is commonly used for sensors?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'raspberrypiiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which interface on a Pi header is commonly used for sensors?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'GPIO pins, including I2C and SPI', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'raspberrypiiot'
  AND q.question_title = 'Which interface on a Pi header is commonly used for sensors?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'GPIO pins, including I2C and SPI'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the HDMI port', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'raspberrypiiot'
  AND q.question_title = 'Which interface on a Pi header is commonly used for sensors?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the HDMI port'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the audio jack', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'raspberrypiiot'
  AND q.question_title = 'Which interface on a Pi header is commonly used for sensors?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the audio jack'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which interface on a Pi header is commonly used for sensors?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'raspberrypiiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which interface on a Pi header is commonly used for sensors?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'GPIO pins, including I2C and SPI', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'raspberrypiiot'
  AND q.question_title = 'Which interface on a Pi header is commonly used for sensors?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'GPIO pins, including I2C and SPI'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the HDMI port', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'raspberrypiiot'
  AND q.question_title = 'Which interface on a Pi header is commonly used for sensors?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the HDMI port'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the audio jack', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'raspberrypiiot'
  AND q.question_title = 'Which interface on a Pi header is commonly used for sensors?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the audio jack'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why install Raspberry Pi OS on suitable storage?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'raspberrypiiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why install Raspberry Pi OS on suitable storage?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The Pi needs an operating system and files to boot', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'raspberrypiiot'
  AND q.question_title = 'Why install Raspberry Pi OS on suitable storage?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The Pi needs an operating system and files to boot'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Storage replaces the need for power', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'raspberrypiiot'
  AND q.question_title = 'Why install Raspberry Pi OS on suitable storage?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Storage replaces the need for power'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The OS is stored only in RAM', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'raspberrypiiot'
  AND q.question_title = 'Why install Raspberry Pi OS on suitable storage?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The OS is stored only in RAM'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why install Raspberry Pi OS on suitable storage?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'raspberrypiiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why install Raspberry Pi OS on suitable storage?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The Pi needs an operating system and files to boot', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'raspberrypiiot'
  AND q.question_title = 'Why install Raspberry Pi OS on suitable storage?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The Pi needs an operating system and files to boot'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Storage replaces the need for power', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'raspberrypiiot'
  AND q.question_title = 'Why install Raspberry Pi OS on suitable storage?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Storage replaces the need for power'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The OS is stored only in RAM', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'raspberrypiiot'
  AND q.question_title = 'Why install Raspberry Pi OS on suitable storage?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The OS is stored only in RAM'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What can a camera on a Pi IoT project typically provide?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'raspberrypiiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What can a camera on a Pi IoT project typically provide?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Image or video input for monitoring or vision tasks', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'raspberrypiiot'
  AND q.question_title = 'What can a camera on a Pi IoT project typically provide?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Image or video input for monitoring or vision tasks'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A replacement for the Ethernet MAC address', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'raspberrypiiot'
  AND q.question_title = 'What can a camera on a Pi IoT project typically provide?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A replacement for the Ethernet MAC address'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A regulated 48-volt supply', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'raspberrypiiot'
  AND q.question_title = 'What can a camera on a Pi IoT project typically provide?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A regulated 48-volt supply'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What can a camera on a Pi IoT project typically provide?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'raspberrypiiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What can a camera on a Pi IoT project typically provide?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Image or video input for monitoring or vision tasks', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'raspberrypiiot'
  AND q.question_title = 'What can a camera on a Pi IoT project typically provide?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Image or video input for monitoring or vision tasks'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A replacement for the Ethernet MAC address', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'raspberrypiiot'
  AND q.question_title = 'What can a camera on a Pi IoT project typically provide?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A replacement for the Ethernet MAC address'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A regulated 48-volt supply', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'raspberrypiiot'
  AND q.question_title = 'What can a camera on a Pi IoT project typically provide?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A regulated 48-volt supply'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why isolate a Pi IoT gateway from untrusted networks?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'raspberrypiiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why isolate a Pi IoT gateway from untrusted networks?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The gateway often holds credentials and can reach field devices', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'raspberrypiiot'
  AND q.question_title = 'Why isolate a Pi IoT gateway from untrusted networks?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The gateway often holds credentials and can reach field devices'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Isolation increases CPU temperature', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'raspberrypiiot'
  AND q.question_title = 'Why isolate a Pi IoT gateway from untrusted networks?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Isolation increases CPU temperature'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Linux cannot use a firewall', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'raspberrypiiot'
  AND q.question_title = 'Why isolate a Pi IoT gateway from untrusted networks?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Linux cannot use a firewall'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why isolate a Pi IoT gateway from untrusted networks?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'raspberrypiiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why isolate a Pi IoT gateway from untrusted networks?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The gateway often holds credentials and can reach field devices', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'raspberrypiiot'
  AND q.question_title = 'Why isolate a Pi IoT gateway from untrusted networks?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The gateway often holds credentials and can reach field devices'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Isolation increases CPU temperature', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'raspberrypiiot'
  AND q.question_title = 'Why isolate a Pi IoT gateway from untrusted networks?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Isolation increases CPU temperature'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Linux cannot use a firewall', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'raspberrypiiot'
  AND q.question_title = 'Why isolate a Pi IoT gateway from untrusted networks?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Linux cannot use a firewall'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'MQTT is designed as what kind of protocol?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'mqttmessaging'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'MQTT is designed as what kind of protocol?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A lightweight publish/subscribe messaging protocol', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mqttmessaging'
  AND q.question_title = 'MQTT is designed as what kind of protocol?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A lightweight publish/subscribe messaging protocol'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A 3D graphics API', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mqttmessaging'
  AND q.question_title = 'MQTT is designed as what kind of protocol?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A 3D graphics API'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A disk file system', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mqttmessaging'
  AND q.question_title = 'MQTT is designed as what kind of protocol?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A disk file system'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'MQTT is designed as what kind of protocol?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'mqttmessaging'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'MQTT is designed as what kind of protocol?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A lightweight publish/subscribe messaging protocol', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mqttmessaging'
  AND q.question_title = 'MQTT is designed as what kind of protocol?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A lightweight publish/subscribe messaging protocol'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A 3D graphics API', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mqttmessaging'
  AND q.question_title = 'MQTT is designed as what kind of protocol?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A 3D graphics API'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A disk file system', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mqttmessaging'
  AND q.question_title = 'MQTT is designed as what kind of protocol?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A disk file system'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'In MQTT, a publisher sends messages to what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'mqttmessaging'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'In MQTT, a publisher sends messages to what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A topic on a broker', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mqttmessaging'
  AND q.question_title = 'In MQTT, a publisher sends messages to what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A topic on a broker'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A SQL table name only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mqttmessaging'
  AND q.question_title = 'In MQTT, a publisher sends messages to what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A SQL table name only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A GPIO interrupt vector', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mqttmessaging'
  AND q.question_title = 'In MQTT, a publisher sends messages to what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A GPIO interrupt vector'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'In MQTT, a publisher sends messages to what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'mqttmessaging'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'In MQTT, a publisher sends messages to what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A topic on a broker', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mqttmessaging'
  AND q.question_title = 'In MQTT, a publisher sends messages to what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A topic on a broker'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A SQL table name only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mqttmessaging'
  AND q.question_title = 'In MQTT, a publisher sends messages to what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A SQL table name only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A GPIO interrupt vector', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mqttmessaging'
  AND q.question_title = 'In MQTT, a publisher sends messages to what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A GPIO interrupt vector'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does an MQTT broker do?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'mqttmessaging'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does an MQTT broker do?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Accepts published messages and forwards them to subscribers', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mqttmessaging'
  AND q.question_title = 'What does an MQTT broker do?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Accepts published messages and forwards them to subscribers'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compiles Arduino sketches', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mqttmessaging'
  AND q.question_title = 'What does an MQTT broker do?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compiles Arduino sketches'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Assigns I2C addresses', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mqttmessaging'
  AND q.question_title = 'What does an MQTT broker do?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Assigns I2C addresses'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does an MQTT broker do?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'mqttmessaging'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does an MQTT broker do?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Accepts published messages and forwards them to subscribers', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mqttmessaging'
  AND q.question_title = 'What does an MQTT broker do?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Accepts published messages and forwards them to subscribers'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compiles Arduino sketches', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mqttmessaging'
  AND q.question_title = 'What does an MQTT broker do?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compiles Arduino sketches'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Assigns I2C addresses', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mqttmessaging'
  AND q.question_title = 'What does an MQTT broker do?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Assigns I2C addresses'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'MQTT QoS 1 means what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'mqttmessaging'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'MQTT QoS 1 means what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The message is delivered at least once', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mqttmessaging'
  AND q.question_title = 'MQTT QoS 1 means what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The message is delivered at least once'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The message is never stored', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mqttmessaging'
  AND q.question_title = 'MQTT QoS 1 means what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The message is never stored'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The broker ignores acknowledgements', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mqttmessaging'
  AND q.question_title = 'MQTT QoS 1 means what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The broker ignores acknowledgements'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'MQTT QoS 1 means what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'mqttmessaging'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'MQTT QoS 1 means what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The message is delivered at least once', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mqttmessaging'
  AND q.question_title = 'MQTT QoS 1 means what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The message is delivered at least once'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The message is never stored', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mqttmessaging'
  AND q.question_title = 'MQTT QoS 1 means what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The message is never stored'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The broker ignores acknowledgements', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mqttmessaging'
  AND q.question_title = 'MQTT QoS 1 means what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The broker ignores acknowledgements'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why use a retained MQTT message?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'mqttmessaging'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why use a retained MQTT message?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A new subscriber can receive the last known value immediately', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mqttmessaging'
  AND q.question_title = 'Why use a retained MQTT message?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A new subscriber can receive the last known value immediately'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Retained messages encrypt the payload automatically', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mqttmessaging'
  AND q.question_title = 'Why use a retained MQTT message?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Retained messages encrypt the payload automatically'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Retention disables the broker', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mqttmessaging'
  AND q.question_title = 'Why use a retained MQTT message?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Retention disables the broker'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why use a retained MQTT message?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'mqttmessaging'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why use a retained MQTT message?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A new subscriber can receive the last known value immediately', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mqttmessaging'
  AND q.question_title = 'Why use a retained MQTT message?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A new subscriber can receive the last known value immediately'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Retained messages encrypt the payload automatically', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mqttmessaging'
  AND q.question_title = 'Why use a retained MQTT message?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Retained messages encrypt the payload automatically'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Retention disables the broker', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mqttmessaging'
  AND q.question_title = 'Why use a retained MQTT message?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Retention disables the broker'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A temperature sensor converts what into a signal?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotsensors'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A temperature sensor converts what into a signal?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Heat or thermal conditions', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotsensors'
  AND q.question_title = 'A temperature sensor converts what into a signal?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Heat or thermal conditions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only network packets', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotsensors'
  AND q.question_title = 'A temperature sensor converts what into a signal?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only network packets'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disk seek time', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotsensors'
  AND q.question_title = 'A temperature sensor converts what into a signal?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disk seek time'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A temperature sensor converts what into a signal?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotsensors'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A temperature sensor converts what into a signal?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Heat or thermal conditions', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotsensors'
  AND q.question_title = 'A temperature sensor converts what into a signal?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Heat or thermal conditions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only network packets', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotsensors'
  AND q.question_title = 'A temperature sensor converts what into a signal?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only network packets'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disk seek time', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotsensors'
  AND q.question_title = 'A temperature sensor converts what into a signal?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disk seek time'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is an actuator in an IoT system?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotsensors'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is an actuator in an IoT system?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A device that acts on the physical world, such as a motor or relay', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotsensors'
  AND q.question_title = 'What is an actuator in an IoT system?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A device that acts on the physical world, such as a motor or relay'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A dashboard color theme', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotsensors'
  AND q.question_title = 'What is an actuator in an IoT system?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A dashboard color theme'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A cloud invoice', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotsensors'
  AND q.question_title = 'What is an actuator in an IoT system?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A cloud invoice'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is an actuator in an IoT system?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotsensors'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is an actuator in an IoT system?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A device that acts on the physical world, such as a motor or relay', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotsensors'
  AND q.question_title = 'What is an actuator in an IoT system?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A device that acts on the physical world, such as a motor or relay'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A dashboard color theme', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotsensors'
  AND q.question_title = 'What is an actuator in an IoT system?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A dashboard color theme'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A cloud invoice', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotsensors'
  AND q.question_title = 'What is an actuator in an IoT system?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A cloud invoice'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why calibrate a sensor against a known reference?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotsensors'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why calibrate a sensor against a known reference?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Readings can drift or include offset error', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotsensors'
  AND q.question_title = 'Why calibrate a sensor against a known reference?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Readings can drift or include offset error'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Calibration deletes historical data', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotsensors'
  AND q.question_title = 'Why calibrate a sensor against a known reference?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Calibration deletes historical data'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Sensors cannot output numbers', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotsensors'
  AND q.question_title = 'Why calibrate a sensor against a known reference?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Sensors cannot output numbers'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why calibrate a sensor against a known reference?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotsensors'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why calibrate a sensor against a known reference?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Readings can drift or include offset error', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotsensors'
  AND q.question_title = 'Why calibrate a sensor against a known reference?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Readings can drift or include offset error'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Calibration deletes historical data', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotsensors'
  AND q.question_title = 'Why calibrate a sensor against a known reference?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Calibration deletes historical data'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Sensors cannot output numbers', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotsensors'
  AND q.question_title = 'Why calibrate a sensor against a known reference?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Sensors cannot output numbers'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An analog sensor reading often needs what before software can use it?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotsensors'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An analog sensor reading often needs what before software can use it?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Conversion to a digital value', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotsensors'
  AND q.question_title = 'An analog sensor reading often needs what before software can use it?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Conversion to a digital value'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A 3D mesh export', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotsensors'
  AND q.question_title = 'An analog sensor reading often needs what before software can use it?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A 3D mesh export'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A blockchain signature', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotsensors'
  AND q.question_title = 'An analog sensor reading often needs what before software can use it?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A blockchain signature'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An analog sensor reading often needs what before software can use it?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotsensors'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An analog sensor reading often needs what before software can use it?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Conversion to a digital value', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotsensors'
  AND q.question_title = 'An analog sensor reading often needs what before software can use it?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Conversion to a digital value'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A 3D mesh export', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotsensors'
  AND q.question_title = 'An analog sensor reading often needs what before software can use it?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A 3D mesh export'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A blockchain signature', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotsensors'
  AND q.question_title = 'An analog sensor reading often needs what before software can use it?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A blockchain signature'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'How is sensor noise often reduced in projects?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotsensors'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'How is sensor noise often reduced in projects?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'By averaging several samples', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotsensors'
  AND q.question_title = 'How is sensor noise often reduced in projects?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'By averaging several samples'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'By removing the ground connection', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotsensors'
  AND q.question_title = 'How is sensor noise often reduced in projects?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'By removing the ground connection'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'By increasing baud rate only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotsensors'
  AND q.question_title = 'How is sensor noise often reduced in projects?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'By increasing baud rate only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'How is sensor noise often reduced in projects?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotsensors'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'How is sensor noise often reduced in projects?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'By averaging several samples', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotsensors'
  AND q.question_title = 'How is sensor noise often reduced in projects?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'By averaging several samples'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'By removing the ground connection', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotsensors'
  AND q.question_title = 'How is sensor noise often reduced in projects?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'By removing the ground connection'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'By increasing baud rate only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotsensors'
  AND q.question_title = 'How is sensor noise often reduced in projects?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'By increasing baud rate only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Embedded C programs for microcontrollers often start at what function?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'embeddedciot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Embedded C programs for microcontrollers often start at what function?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'main()', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddedciot'
  AND q.question_title = 'Embedded C programs for microcontrollers often start at what function?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'main()'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'index.html', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddedciot'
  AND q.question_title = 'Embedded C programs for microcontrollers often start at what function?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'index.html'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'SELECT', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddedciot'
  AND q.question_title = 'Embedded C programs for microcontrollers often start at what function?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'SELECT'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Embedded C programs for microcontrollers often start at what function?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'embeddedciot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Embedded C programs for microcontrollers often start at what function?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'main()', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddedciot'
  AND q.question_title = 'Embedded C programs for microcontrollers often start at what function?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'main()'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'index.html', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddedciot'
  AND q.question_title = 'Embedded C programs for microcontrollers often start at what function?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'index.html'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'SELECT', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddedciot'
  AND q.question_title = 'Embedded C programs for microcontrollers often start at what function?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'SELECT'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why are volatile variables used for hardware registers?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'embeddedciot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why are volatile variables used for hardware registers?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The value can change outside normal program flow', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddedciot'
  AND q.question_title = 'Why are volatile variables used for hardware registers?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The value can change outside normal program flow'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Volatile memory is always faster', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddedciot'
  AND q.question_title = 'Why are volatile variables used for hardware registers?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Volatile memory is always faster'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The compiler ignores those variables', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddedciot'
  AND q.question_title = 'Why are volatile variables used for hardware registers?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The compiler ignores those variables'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why are volatile variables used for hardware registers?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'embeddedciot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why are volatile variables used for hardware registers?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The value can change outside normal program flow', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddedciot'
  AND q.question_title = 'Why are volatile variables used for hardware registers?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The value can change outside normal program flow'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Volatile memory is always faster', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddedciot'
  AND q.question_title = 'Why are volatile variables used for hardware registers?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Volatile memory is always faster'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The compiler ignores those variables', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddedciot'
  AND q.question_title = 'Why are volatile variables used for hardware registers?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The compiler ignores those variables'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a watchdog timer typically do?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'embeddedciot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a watchdog timer typically do?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Resets the system if software stops checking in', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddedciot'
  AND q.question_title = 'What does a watchdog timer typically do?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Resets the system if software stops checking in'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increases Wi-Fi transmit power', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddedciot'
  AND q.question_title = 'What does a watchdog timer typically do?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increases Wi-Fi transmit power'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Formats the SD card', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddedciot'
  AND q.question_title = 'What does a watchdog timer typically do?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Formats the SD card'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a watchdog timer typically do?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'embeddedciot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a watchdog timer typically do?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Resets the system if software stops checking in', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddedciot'
  AND q.question_title = 'What does a watchdog timer typically do?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Resets the system if software stops checking in'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increases Wi-Fi transmit power', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddedciot'
  AND q.question_title = 'What does a watchdog timer typically do?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increases Wi-Fi transmit power'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Formats the SD card', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddedciot'
  AND q.question_title = 'What does a watchdog timer typically do?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Formats the SD card'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Bitwise AND is useful in embedded C to do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'embeddedciot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Bitwise AND is useful in embedded C to do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mask or test individual bits', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddedciot'
  AND q.question_title = 'Bitwise AND is useful in embedded C to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mask or test individual bits'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Allocate a TCP socket', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddedciot'
  AND q.question_title = 'Bitwise AND is useful in embedded C to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Allocate a TCP socket'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Draw a user interface', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddedciot'
  AND q.question_title = 'Bitwise AND is useful in embedded C to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Draw a user interface'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Bitwise AND is useful in embedded C to do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'embeddedciot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Bitwise AND is useful in embedded C to do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mask or test individual bits', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddedciot'
  AND q.question_title = 'Bitwise AND is useful in embedded C to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mask or test individual bits'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Allocate a TCP socket', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddedciot'
  AND q.question_title = 'Bitwise AND is useful in embedded C to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Allocate a TCP socket'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Draw a user interface', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddedciot'
  AND q.question_title = 'Bitwise AND is useful in embedded C to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Draw a user interface'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why keep interrupt service routines short?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'embeddedciot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why keep interrupt service routines short?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Long ISRs delay other interrupts and main work', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddedciot'
  AND q.question_title = 'Why keep interrupt service routines short?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Long ISRs delay other interrupts and main work'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'ISRs cannot read pins', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddedciot'
  AND q.question_title = 'Why keep interrupt service routines short?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'ISRs cannot read pins'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Short ISRs disable the compiler', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddedciot'
  AND q.question_title = 'Why keep interrupt service routines short?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Short ISRs disable the compiler'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why keep interrupt service routines short?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'embeddedciot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why keep interrupt service routines short?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Long ISRs delay other interrupts and main work', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddedciot'
  AND q.question_title = 'Why keep interrupt service routines short?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Long ISRs delay other interrupts and main work'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'ISRs cannot read pins', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddedciot'
  AND q.question_title = 'Why keep interrupt service routines short?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'ISRs cannot read pins'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Short ISRs disable the compiler', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddedciot'
  AND q.question_title = 'Why keep interrupt service routines short?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Short ISRs disable the compiler'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Node-RED programs are built mainly as what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'noderedflows'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Node-RED programs are built mainly as what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Visual flows of connected nodes', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'noderedflows'
  AND q.question_title = 'Node-RED programs are built mainly as what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Visual flows of connected nodes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only handwritten assembly', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'noderedflows'
  AND q.question_title = 'Node-RED programs are built mainly as what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only handwritten assembly'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Spreadsheet macros', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'noderedflows'
  AND q.question_title = 'Node-RED programs are built mainly as what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Spreadsheet macros'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Node-RED programs are built mainly as what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'noderedflows'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Node-RED programs are built mainly as what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Visual flows of connected nodes', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'noderedflows'
  AND q.question_title = 'Node-RED programs are built mainly as what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Visual flows of connected nodes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only handwritten assembly', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'noderedflows'
  AND q.question_title = 'Node-RED programs are built mainly as what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only handwritten assembly'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Spreadsheet macros', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'noderedflows'
  AND q.question_title = 'Node-RED programs are built mainly as what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Spreadsheet macros'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A Node-RED flow connects nodes with what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'noderedflows'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A Node-RED flow connects nodes with what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Wires that pass messages', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'noderedflows'
  AND q.question_title = 'A Node-RED flow connects nodes with what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Wires that pass messages'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'HDMI cables', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'noderedflows'
  AND q.question_title = 'A Node-RED flow connects nodes with what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'HDMI cables'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'I2C pull-up resistors only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'noderedflows'
  AND q.question_title = 'A Node-RED flow connects nodes with what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'I2C pull-up resistors only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A Node-RED flow connects nodes with what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'noderedflows'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A Node-RED flow connects nodes with what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Wires that pass messages', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'noderedflows'
  AND q.question_title = 'A Node-RED flow connects nodes with what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Wires that pass messages'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'HDMI cables', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'noderedflows'
  AND q.question_title = 'A Node-RED flow connects nodes with what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'HDMI cables'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'I2C pull-up resistors only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'noderedflows'
  AND q.question_title = 'A Node-RED flow connects nodes with what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'I2C pull-up resistors only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why deploy a Node-RED flow after editing?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'noderedflows'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why deploy a Node-RED flow after editing?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The runtime must load the updated flow', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'noderedflows'
  AND q.question_title = 'Why deploy a Node-RED flow after editing?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The runtime must load the updated flow'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deploy formats the database', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'noderedflows'
  AND q.question_title = 'Why deploy a Node-RED flow after editing?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deploy formats the database'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Nodes cannot run until reboot of the PC BIOS', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'noderedflows'
  AND q.question_title = 'Why deploy a Node-RED flow after editing?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Nodes cannot run until reboot of the PC BIOS'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why deploy a Node-RED flow after editing?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'noderedflows'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why deploy a Node-RED flow after editing?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The runtime must load the updated flow', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'noderedflows'
  AND q.question_title = 'Why deploy a Node-RED flow after editing?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The runtime must load the updated flow'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deploy formats the database', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'noderedflows'
  AND q.question_title = 'Why deploy a Node-RED flow after editing?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deploy formats the database'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Nodes cannot run until reboot of the PC BIOS', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'noderedflows'
  AND q.question_title = 'Why deploy a Node-RED flow after editing?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Nodes cannot run until reboot of the PC BIOS'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'MQTT nodes in Node-RED typically talk to what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'noderedflows'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'MQTT nodes in Node-RED typically talk to what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An MQTT broker', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'noderedflows'
  AND q.question_title = 'MQTT nodes in Node-RED typically talk to what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An MQTT broker'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A GPU shader compiler', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'noderedflows'
  AND q.question_title = 'MQTT nodes in Node-RED typically talk to what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A GPU shader compiler'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A printer driver only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'noderedflows'
  AND q.question_title = 'MQTT nodes in Node-RED typically talk to what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A printer driver only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'MQTT nodes in Node-RED typically talk to what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'noderedflows'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'MQTT nodes in Node-RED typically talk to what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An MQTT broker', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'noderedflows'
  AND q.question_title = 'MQTT nodes in Node-RED typically talk to what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An MQTT broker'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A GPU shader compiler', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'noderedflows'
  AND q.question_title = 'MQTT nodes in Node-RED typically talk to what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A GPU shader compiler'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A printer driver only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'noderedflows'
  AND q.question_title = 'MQTT nodes in Node-RED typically talk to what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A printer driver only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Debug nodes are used to do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'noderedflows'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Debug nodes are used to do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Show message contents while a flow is running', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'noderedflows'
  AND q.question_title = 'Debug nodes are used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Show message contents while a flow is running'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Encrypt the entire disk', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'noderedflows'
  AND q.question_title = 'Debug nodes are used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Encrypt the entire disk'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Assign static IP addresses', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'noderedflows'
  AND q.question_title = 'Debug nodes are used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Assign static IP addresses'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Debug nodes are used to do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'noderedflows'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Debug nodes are used to do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Show message contents while a flow is running', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'noderedflows'
  AND q.question_title = 'Debug nodes are used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Show message contents while a flow is running'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Encrypt the entire disk', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'noderedflows'
  AND q.question_title = 'Debug nodes are used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Encrypt the entire disk'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Assign static IP addresses', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'noderedflows'
  AND q.question_title = 'Debug nodes are used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Assign static IP addresses'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'LoRaWAN is designed for what kind of links?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'lorawannetworks'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'LoRaWAN is designed for what kind of links?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Long-range, low-power, low-data-rate links', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lorawannetworks'
  AND q.question_title = 'LoRaWAN is designed for what kind of links?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Long-range, low-power, low-data-rate links'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Uncompressed 4K video', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lorawannetworks'
  AND q.question_title = 'LoRaWAN is designed for what kind of links?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Uncompressed 4K video'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'On-chip CPU caches', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lorawannetworks'
  AND q.question_title = 'LoRaWAN is designed for what kind of links?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'On-chip CPU caches'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'LoRaWAN is designed for what kind of links?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'lorawannetworks'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'LoRaWAN is designed for what kind of links?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Long-range, low-power, low-data-rate links', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lorawannetworks'
  AND q.question_title = 'LoRaWAN is designed for what kind of links?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Long-range, low-power, low-data-rate links'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Uncompressed 4K video', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lorawannetworks'
  AND q.question_title = 'LoRaWAN is designed for what kind of links?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Uncompressed 4K video'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'On-chip CPU caches', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lorawannetworks'
  AND q.question_title = 'LoRaWAN is designed for what kind of links?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'On-chip CPU caches'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A LoRaWAN end device usually talks to what first?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'lorawannetworks'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A LoRaWAN end device usually talks to what first?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A gateway', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lorawannetworks'
  AND q.question_title = 'A LoRaWAN end device usually talks to what first?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A gateway'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A graphics card', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lorawannetworks'
  AND q.question_title = 'A LoRaWAN end device usually talks to what first?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A graphics card'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A local printer spooler', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lorawannetworks'
  AND q.question_title = 'A LoRaWAN end device usually talks to what first?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A local printer spooler'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A LoRaWAN end device usually talks to what first?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'lorawannetworks'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A LoRaWAN end device usually talks to what first?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A gateway', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lorawannetworks'
  AND q.question_title = 'A LoRaWAN end device usually talks to what first?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A gateway'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A graphics card', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lorawannetworks'
  AND q.question_title = 'A LoRaWAN end device usually talks to what first?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A graphics card'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A local printer spooler', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lorawannetworks'
  AND q.question_title = 'A LoRaWAN end device usually talks to what first?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A local printer spooler'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why is LoRaWAN payload size kept small?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'lorawannetworks'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why is LoRaWAN payload size kept small?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Airtime and duty-cycle limits constrain how much can be sent', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lorawannetworks'
  AND q.question_title = 'Why is LoRaWAN payload size kept small?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Airtime and duty-cycle limits constrain how much can be sent'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'LoRaWAN cannot carry bytes', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lorawannetworks'
  AND q.question_title = 'Why is LoRaWAN payload size kept small?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'LoRaWAN cannot carry bytes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Gateways reject all binary data', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lorawannetworks'
  AND q.question_title = 'Why is LoRaWAN payload size kept small?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Gateways reject all binary data'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why is LoRaWAN payload size kept small?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'lorawannetworks'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why is LoRaWAN payload size kept small?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Airtime and duty-cycle limits constrain how much can be sent', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lorawannetworks'
  AND q.question_title = 'Why is LoRaWAN payload size kept small?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Airtime and duty-cycle limits constrain how much can be sent'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'LoRaWAN cannot carry bytes', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lorawannetworks'
  AND q.question_title = 'Why is LoRaWAN payload size kept small?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'LoRaWAN cannot carry bytes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Gateways reject all binary data', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lorawannetworks'
  AND q.question_title = 'Why is LoRaWAN payload size kept small?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Gateways reject all binary data'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does ADR stand for in LoRaWAN?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'lorawannetworks'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does ADR stand for in LoRaWAN?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Adaptive Data Rate', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lorawannetworks'
  AND q.question_title = 'What does ADR stand for in LoRaWAN?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Adaptive Data Rate'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Analog Digital Relay', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lorawannetworks'
  AND q.question_title = 'What does ADR stand for in LoRaWAN?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Analog Digital Relay'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Automatic Disk Repair', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lorawannetworks'
  AND q.question_title = 'What does ADR stand for in LoRaWAN?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Automatic Disk Repair'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does ADR stand for in LoRaWAN?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'lorawannetworks'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does ADR stand for in LoRaWAN?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Adaptive Data Rate', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lorawannetworks'
  AND q.question_title = 'What does ADR stand for in LoRaWAN?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Adaptive Data Rate'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Analog Digital Relay', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lorawannetworks'
  AND q.question_title = 'What does ADR stand for in LoRaWAN?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Analog Digital Relay'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Automatic Disk Repair', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lorawannetworks'
  AND q.question_title = 'What does ADR stand for in LoRaWAN?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Automatic Disk Repair'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why join a LoRaWAN network before sending application data?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'lorawannetworks'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why join a LoRaWAN network before sending application data?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Join establishes session keys and device addressing', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lorawannetworks'
  AND q.question_title = 'Why join a LoRaWAN network before sending application data?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Join establishes session keys and device addressing'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Join formats the sensor', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lorawannetworks'
  AND q.question_title = 'Why join a LoRaWAN network before sending application data?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Join formats the sensor'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Join disables encryption', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lorawannetworks'
  AND q.question_title = 'Why join a LoRaWAN network before sending application data?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Join disables encryption'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why join a LoRaWAN network before sending application data?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'lorawannetworks'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why join a LoRaWAN network before sending application data?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Join establishes session keys and device addressing', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lorawannetworks'
  AND q.question_title = 'Why join a LoRaWAN network before sending application data?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Join establishes session keys and device addressing'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Join formats the sensor', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lorawannetworks'
  AND q.question_title = 'Why join a LoRaWAN network before sending application data?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Join formats the sensor'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Join disables encryption', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lorawannetworks'
  AND q.question_title = 'Why join a LoRaWAN network before sending application data?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Join disables encryption'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A smart thermostat mainly controls what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'homeautomation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A smart thermostat mainly controls what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Heating or cooling based on temperature and schedule', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'homeautomation'
  AND q.question_title = 'A smart thermostat mainly controls what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Heating or cooling based on temperature and schedule'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The home electrical meter serial number', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'homeautomation'
  AND q.question_title = 'A smart thermostat mainly controls what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The home electrical meter serial number'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The ISP account password', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'homeautomation'
  AND q.question_title = 'A smart thermostat mainly controls what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The ISP account password'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A smart thermostat mainly controls what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'homeautomation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A smart thermostat mainly controls what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Heating or cooling based on temperature and schedule', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'homeautomation'
  AND q.question_title = 'A smart thermostat mainly controls what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Heating or cooling based on temperature and schedule'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The home electrical meter serial number', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'homeautomation'
  AND q.question_title = 'A smart thermostat mainly controls what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The home electrical meter serial number'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The ISP account password', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'homeautomation'
  AND q.question_title = 'A smart thermostat mainly controls what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The ISP account password'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why put home automation devices on a separate Wi-Fi network?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'homeautomation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why put home automation devices on a separate Wi-Fi network?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A compromised gadget is less able to reach personal computers', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'homeautomation'
  AND q.question_title = 'Why put home automation devices on a separate Wi-Fi network?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A compromised gadget is less able to reach personal computers'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Separate networks increase bulb brightness', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'homeautomation'
  AND q.question_title = 'Why put home automation devices on a separate Wi-Fi network?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Separate networks increase bulb brightness'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'IoT devices cannot use Wi-Fi', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'homeautomation'
  AND q.question_title = 'Why put home automation devices on a separate Wi-Fi network?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'IoT devices cannot use Wi-Fi'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why put home automation devices on a separate Wi-Fi network?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'homeautomation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why put home automation devices on a separate Wi-Fi network?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A compromised gadget is less able to reach personal computers', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'homeautomation'
  AND q.question_title = 'Why put home automation devices on a separate Wi-Fi network?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A compromised gadget is less able to reach personal computers'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Separate networks increase bulb brightness', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'homeautomation'
  AND q.question_title = 'Why put home automation devices on a separate Wi-Fi network?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Separate networks increase bulb brightness'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'IoT devices cannot use Wi-Fi', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'homeautomation'
  AND q.question_title = 'Why put home automation devices on a separate Wi-Fi network?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'IoT devices cannot use Wi-Fi'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a scene in home automation usually do?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'homeautomation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a scene in home automation usually do?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Applies a group of device settings together', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'homeautomation'
  AND q.question_title = 'What does a scene in home automation usually do?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Applies a group of device settings together'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Replaces the circuit breaker', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'homeautomation'
  AND q.question_title = 'What does a scene in home automation usually do?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Replaces the circuit breaker'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Formats a phone', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'homeautomation'
  AND q.question_title = 'What does a scene in home automation usually do?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Formats a phone'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a scene in home automation usually do?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'homeautomation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a scene in home automation usually do?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Applies a group of device settings together', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'homeautomation'
  AND q.question_title = 'What does a scene in home automation usually do?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Applies a group of device settings together'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Replaces the circuit breaker', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'homeautomation'
  AND q.question_title = 'What does a scene in home automation usually do?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Replaces the circuit breaker'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Formats a phone', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'homeautomation'
  AND q.question_title = 'What does a scene in home automation usually do?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Formats a phone'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Local automation can keep working when what fails?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'homeautomation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Local automation can keep working when what fails?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The internet uplink', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'homeautomation'
  AND q.question_title = 'Local automation can keep working when what fails?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The internet uplink'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'All electrical power in the house', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'homeautomation'
  AND q.question_title = 'Local automation can keep working when what fails?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'All electrical power in the house'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The laws of physics', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'homeautomation'
  AND q.question_title = 'Local automation can keep working when what fails?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The laws of physics'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Local automation can keep working when what fails?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'homeautomation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Local automation can keep working when what fails?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The internet uplink', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'homeautomation'
  AND q.question_title = 'Local automation can keep working when what fails?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The internet uplink'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'All electrical power in the house', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'homeautomation'
  AND q.question_title = 'Local automation can keep working when what fails?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'All electrical power in the house'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The laws of physics', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'homeautomation'
  AND q.question_title = 'Local automation can keep working when what fails?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The laws of physics'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A door sensor typically reports what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'homeautomation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A door sensor typically reports what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Whether the door is open or closed', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'homeautomation'
  AND q.question_title = 'A door sensor typically reports what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Whether the door is open or closed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The paint color of the door', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'homeautomation'
  AND q.question_title = 'A door sensor typically reports what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The paint color of the door'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The Wi-Fi channel of a neighbor', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'homeautomation'
  AND q.question_title = 'A door sensor typically reports what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The Wi-Fi channel of a neighbor'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A door sensor typically reports what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'homeautomation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A door sensor typically reports what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Whether the door is open or closed', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'homeautomation'
  AND q.question_title = 'A door sensor typically reports what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Whether the door is open or closed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The paint color of the door', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'homeautomation'
  AND q.question_title = 'A door sensor typically reports what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The paint color of the door'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The Wi-Fi channel of a neighbor', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'homeautomation'
  AND q.question_title = 'A door sensor typically reports what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The Wi-Fi channel of a neighbor'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'IIoT commonly connects what in a factory?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'industrialiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'IIoT commonly connects what in a factory?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Machines, sensors, and plant systems', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'industrialiot'
  AND q.question_title = 'IIoT commonly connects what in a factory?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Machines, sensors, and plant systems'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only office email clients', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'industrialiot'
  AND q.question_title = 'IIoT commonly connects what in a factory?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only office email clients'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only consumer game consoles', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'industrialiot'
  AND q.question_title = 'IIoT commonly connects what in a factory?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only consumer game consoles'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'IIoT commonly connects what in a factory?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'industrialiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'IIoT commonly connects what in a factory?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Machines, sensors, and plant systems', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'industrialiot'
  AND q.question_title = 'IIoT commonly connects what in a factory?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Machines, sensors, and plant systems'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only office email clients', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'industrialiot'
  AND q.question_title = 'IIoT commonly connects what in a factory?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only office email clients'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only consumer game consoles', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'industrialiot'
  AND q.question_title = 'IIoT commonly connects what in a factory?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only consumer game consoles'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why is deterministic timing important on a plant floor?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'industrialiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why is deterministic timing important on a plant floor?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Control loops and safety actions must happen on time', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'industrialiot'
  AND q.question_title = 'Why is deterministic timing important on a plant floor?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Control loops and safety actions must happen on time'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Factories cannot use clocks', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'industrialiot'
  AND q.question_title = 'Why is deterministic timing important on a plant floor?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Factories cannot use clocks'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Timing only affects website themes', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'industrialiot'
  AND q.question_title = 'Why is deterministic timing important on a plant floor?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Timing only affects website themes'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why is deterministic timing important on a plant floor?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'industrialiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why is deterministic timing important on a plant floor?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Control loops and safety actions must happen on time', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'industrialiot'
  AND q.question_title = 'Why is deterministic timing important on a plant floor?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Control loops and safety actions must happen on time'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Factories cannot use clocks', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'industrialiot'
  AND q.question_title = 'Why is deterministic timing important on a plant floor?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Factories cannot use clocks'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Timing only affects website themes', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'industrialiot'
  AND q.question_title = 'Why is deterministic timing important on a plant floor?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Timing only affects website themes'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An industrial gateway often translates what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'industrialiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An industrial gateway often translates what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Field protocols into IT or cloud protocols', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'industrialiot'
  AND q.question_title = 'An industrial gateway often translates what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Field protocols into IT or cloud protocols'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Operator names into passwords', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'industrialiot'
  AND q.question_title = 'An industrial gateway often translates what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Operator names into passwords'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'CAD files into music', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'industrialiot'
  AND q.question_title = 'An industrial gateway often translates what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'CAD files into music'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An industrial gateway often translates what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'industrialiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An industrial gateway often translates what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Field protocols into IT or cloud protocols', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'industrialiot'
  AND q.question_title = 'An industrial gateway often translates what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Field protocols into IT or cloud protocols'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Operator names into passwords', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'industrialiot'
  AND q.question_title = 'An industrial gateway often translates what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Operator names into passwords'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'CAD files into music', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'industrialiot'
  AND q.question_title = 'An industrial gateway often translates what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'CAD files into music'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Predictive maintenance uses sensor data to do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'industrialiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Predictive maintenance uses sensor data to do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Estimate when equipment may fail or need service', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'industrialiot'
  AND q.question_title = 'Predictive maintenance uses sensor data to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Estimate when equipment may fail or need service'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Delete machine logs', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'industrialiot'
  AND q.question_title = 'Predictive maintenance uses sensor data to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Delete machine logs'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increase scrap on purpose', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'industrialiot'
  AND q.question_title = 'Predictive maintenance uses sensor data to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increase scrap on purpose'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Predictive maintenance uses sensor data to do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'industrialiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Predictive maintenance uses sensor data to do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Estimate when equipment may fail or need service', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'industrialiot'
  AND q.question_title = 'Predictive maintenance uses sensor data to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Estimate when equipment may fail or need service'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Delete machine logs', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'industrialiot'
  AND q.question_title = 'Predictive maintenance uses sensor data to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Delete machine logs'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increase scrap on purpose', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'industrialiot'
  AND q.question_title = 'Predictive maintenance uses sensor data to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increase scrap on purpose'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why segment OT networks from office IT?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'industrialiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why segment OT networks from office IT?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Plant control systems need tighter isolation and change control', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'industrialiot'
  AND q.question_title = 'Why segment OT networks from office IT?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Plant control systems need tighter isolation and change control'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'OT networks cannot carry packets', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'industrialiot'
  AND q.question_title = 'Why segment OT networks from office IT?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'OT networks cannot carry packets'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Office PCs must program every PLC', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'industrialiot'
  AND q.question_title = 'Why segment OT networks from office IT?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Office PCs must program every PLC'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why segment OT networks from office IT?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'industrialiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why segment OT networks from office IT?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Plant control systems need tighter isolation and change control', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'industrialiot'
  AND q.question_title = 'Why segment OT networks from office IT?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Plant control systems need tighter isolation and change control'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'OT networks cannot carry packets', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'industrialiot'
  AND q.question_title = 'Why segment OT networks from office IT?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'OT networks cannot carry packets'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Office PCs must program every PLC', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'industrialiot'
  AND q.question_title = 'Why segment OT networks from office IT?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Office PCs must program every PLC'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why change default device passwords?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotdevicesecurity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why change default device passwords?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Default credentials are widely known and scanned', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdevicesecurity'
  AND q.question_title = 'Why change default device passwords?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Default credentials are widely known and scanned'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Passwords slow the CPU clock', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdevicesecurity'
  AND q.question_title = 'Why change default device passwords?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Passwords slow the CPU clock'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'IoT devices cannot store secrets', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdevicesecurity'
  AND q.question_title = 'Why change default device passwords?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'IoT devices cannot store secrets'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why change default device passwords?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotdevicesecurity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why change default device passwords?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Default credentials are widely known and scanned', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdevicesecurity'
  AND q.question_title = 'Why change default device passwords?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Default credentials are widely known and scanned'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Passwords slow the CPU clock', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdevicesecurity'
  AND q.question_title = 'Why change default device passwords?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Passwords slow the CPU clock'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'IoT devices cannot store secrets', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdevicesecurity'
  AND q.question_title = 'Why change default device passwords?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'IoT devices cannot store secrets'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Firmware signing helps ensure what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotdevicesecurity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Firmware signing helps ensure what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The update came from a trusted publisher and was not altered', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdevicesecurity'
  AND q.question_title = 'Firmware signing helps ensure what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The update came from a trusted publisher and was not altered'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The device never needs a reboot', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdevicesecurity'
  AND q.question_title = 'Firmware signing helps ensure what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The device never needs a reboot'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Sensors become analog-only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdevicesecurity'
  AND q.question_title = 'Firmware signing helps ensure what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Sensors become analog-only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Firmware signing helps ensure what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotdevicesecurity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Firmware signing helps ensure what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The update came from a trusted publisher and was not altered', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdevicesecurity'
  AND q.question_title = 'Firmware signing helps ensure what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The update came from a trusted publisher and was not altered'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The device never needs a reboot', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdevicesecurity'
  AND q.question_title = 'Firmware signing helps ensure what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The device never needs a reboot'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Sensors become analog-only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdevicesecurity'
  AND q.question_title = 'Firmware signing helps ensure what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Sensors become analog-only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why disable unused services on an IoT device?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotdevicesecurity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why disable unused services on an IoT device?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Each open service is another attack surface', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdevicesecurity'
  AND q.question_title = 'Why disable unused services on an IoT device?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Each open service is another attack surface'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unused services store extra battery charge', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdevicesecurity'
  AND q.question_title = 'Why disable unused services on an IoT device?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unused services store extra battery charge'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disabling services increases radio range', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdevicesecurity'
  AND q.question_title = 'Why disable unused services on an IoT device?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disabling services increases radio range'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why disable unused services on an IoT device?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotdevicesecurity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why disable unused services on an IoT device?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Each open service is another attack surface', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdevicesecurity'
  AND q.question_title = 'Why disable unused services on an IoT device?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Each open service is another attack surface'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unused services store extra battery charge', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdevicesecurity'
  AND q.question_title = 'Why disable unused services on an IoT device?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unused services store extra battery charge'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disabling services increases radio range', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdevicesecurity'
  AND q.question_title = 'Why disable unused services on an IoT device?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disabling services increases radio range'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Device identity certificates are used to do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotdevicesecurity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Device identity certificates are used to do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Prove which device is connecting', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdevicesecurity'
  AND q.question_title = 'Device identity certificates are used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Prove which device is connecting'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increase screen brightness', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdevicesecurity'
  AND q.question_title = 'Device identity certificates are used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increase screen brightness'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Replace all sensor readings', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdevicesecurity'
  AND q.question_title = 'Device identity certificates are used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Replace all sensor readings'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Device identity certificates are used to do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotdevicesecurity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Device identity certificates are used to do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Prove which device is connecting', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdevicesecurity'
  AND q.question_title = 'Device identity certificates are used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Prove which device is connecting'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increase screen brightness', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdevicesecurity'
  AND q.question_title = 'Device identity certificates are used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increase screen brightness'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Replace all sensor readings', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdevicesecurity'
  AND q.question_title = 'Device identity certificates are used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Replace all sensor readings'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why rotate credentials after a suspected leak?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotdevicesecurity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why rotate credentials after a suspected leak?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Exposed secrets should no longer grant access', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdevicesecurity'
  AND q.question_title = 'Why rotate credentials after a suspected leak?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Exposed secrets should no longer grant access'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Rotation deletes the hardware', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdevicesecurity'
  AND q.question_title = 'Why rotate credentials after a suspected leak?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Rotation deletes the hardware'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Leaked keys become stronger over time', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdevicesecurity'
  AND q.question_title = 'Why rotate credentials after a suspected leak?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Leaked keys become stronger over time'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why rotate credentials after a suspected leak?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotdevicesecurity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why rotate credentials after a suspected leak?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Exposed secrets should no longer grant access', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdevicesecurity'
  AND q.question_title = 'Why rotate credentials after a suspected leak?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Exposed secrets should no longer grant access'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Rotation deletes the hardware', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdevicesecurity'
  AND q.question_title = 'Why rotate credentials after a suspected leak?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Rotation deletes the hardware'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Leaked keys become stronger over time', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdevicesecurity'
  AND q.question_title = 'Why rotate credentials after a suspected leak?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Leaked keys become stronger over time'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Edge computing processes data where?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'edgecomputingiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Edge computing processes data where?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Near the devices that produce it', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'edgecomputingiot'
  AND q.question_title = 'Edge computing processes data where?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Near the devices that produce it'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only in a distant batch warehouse', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'edgecomputingiot'
  AND q.question_title = 'Edge computing processes data where?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only in a distant batch warehouse'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only inside a spreadsheet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'edgecomputingiot'
  AND q.question_title = 'Edge computing processes data where?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only inside a spreadsheet'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Edge computing processes data where?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'edgecomputingiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Edge computing processes data where?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Near the devices that produce it', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'edgecomputingiot'
  AND q.question_title = 'Edge computing processes data where?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Near the devices that produce it'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only in a distant batch warehouse', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'edgecomputingiot'
  AND q.question_title = 'Edge computing processes data where?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only in a distant batch warehouse'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only inside a spreadsheet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'edgecomputingiot'
  AND q.question_title = 'Edge computing processes data where?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only inside a spreadsheet'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why filter sensor data at the edge?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'edgecomputingiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why filter sensor data at the edge?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unneeded samples need not use uplink bandwidth', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'edgecomputingiot'
  AND q.question_title = 'Why filter sensor data at the edge?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unneeded samples need not use uplink bandwidth'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Filtering raises sensor voltage', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'edgecomputingiot'
  AND q.question_title = 'Why filter sensor data at the edge?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Filtering raises sensor voltage'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Cloud databases cannot store numbers', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'edgecomputingiot'
  AND q.question_title = 'Why filter sensor data at the edge?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Cloud databases cannot store numbers'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why filter sensor data at the edge?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'edgecomputingiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why filter sensor data at the edge?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unneeded samples need not use uplink bandwidth', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'edgecomputingiot'
  AND q.question_title = 'Why filter sensor data at the edge?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unneeded samples need not use uplink bandwidth'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Filtering raises sensor voltage', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'edgecomputingiot'
  AND q.question_title = 'Why filter sensor data at the edge?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Filtering raises sensor voltage'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Cloud databases cannot store numbers', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'edgecomputingiot'
  AND q.question_title = 'Why filter sensor data at the edge?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Cloud databases cannot store numbers'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An edge gateway can reduce what sent to the cloud?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'edgecomputingiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An edge gateway can reduce what sent to the cloud?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Raw high-rate telemetry', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'edgecomputingiot'
  AND q.question_title = 'An edge gateway can reduce what sent to the cloud?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Raw high-rate telemetry'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The physical size of the sensors', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'edgecomputingiot'
  AND q.question_title = 'An edge gateway can reduce what sent to the cloud?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The physical size of the sensors'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The number of GPIO pins on a chip', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'edgecomputingiot'
  AND q.question_title = 'An edge gateway can reduce what sent to the cloud?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The number of GPIO pins on a chip'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An edge gateway can reduce what sent to the cloud?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'edgecomputingiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An edge gateway can reduce what sent to the cloud?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Raw high-rate telemetry', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'edgecomputingiot'
  AND q.question_title = 'An edge gateway can reduce what sent to the cloud?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Raw high-rate telemetry'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The physical size of the sensors', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'edgecomputingiot'
  AND q.question_title = 'An edge gateway can reduce what sent to the cloud?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The physical size of the sensors'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The number of GPIO pins on a chip', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'edgecomputingiot'
  AND q.question_title = 'An edge gateway can reduce what sent to the cloud?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The number of GPIO pins on a chip'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Local inference on a device avoids what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'edgecomputingiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Local inference on a device avoids what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Sending every sample away just to get a decision', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'edgecomputingiot'
  AND q.question_title = 'Local inference on a device avoids what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Sending every sample away just to get a decision'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The need for any power supply', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'edgecomputingiot'
  AND q.question_title = 'Local inference on a device avoids what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The need for any power supply'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'All software updates forever', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'edgecomputingiot'
  AND q.question_title = 'Local inference on a device avoids what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'All software updates forever'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Local inference on a device avoids what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'edgecomputingiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Local inference on a device avoids what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Sending every sample away just to get a decision', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'edgecomputingiot'
  AND q.question_title = 'Local inference on a device avoids what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Sending every sample away just to get a decision'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The need for any power supply', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'edgecomputingiot'
  AND q.question_title = 'Local inference on a device avoids what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The need for any power supply'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'All software updates forever', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'edgecomputingiot'
  AND q.question_title = 'Local inference on a device avoids what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'All software updates forever'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why keep a local buffer when the uplink is down?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'edgecomputingiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why keep a local buffer when the uplink is down?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Readings can be forwarded after connectivity returns', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'edgecomputingiot'
  AND q.question_title = 'Why keep a local buffer when the uplink is down?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Readings can be forwarded after connectivity returns'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Buffers replace sensors', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'edgecomputingiot'
  AND q.question_title = 'Why keep a local buffer when the uplink is down?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Buffers replace sensors'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Uplink failures erase flash automatically', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'edgecomputingiot'
  AND q.question_title = 'Why keep a local buffer when the uplink is down?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Uplink failures erase flash automatically'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why keep a local buffer when the uplink is down?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'edgecomputingiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why keep a local buffer when the uplink is down?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Readings can be forwarded after connectivity returns', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'edgecomputingiot'
  AND q.question_title = 'Why keep a local buffer when the uplink is down?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Readings can be forwarded after connectivity returns'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Buffers replace sensors', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'edgecomputingiot'
  AND q.question_title = 'Why keep a local buffer when the uplink is down?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Buffers replace sensors'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Uplink failures erase flash automatically', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'edgecomputingiot'
  AND q.question_title = 'Why keep a local buffer when the uplink is down?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Uplink failures erase flash automatically'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Zigbee is typically used for what kind of networks?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'zigbeethread'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Zigbee is typically used for what kind of networks?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Low-power wireless mesh networks', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'zigbeethread'
  AND q.question_title = 'Zigbee is typically used for what kind of networks?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Low-power wireless mesh networks'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Long-haul fiber backbones', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'zigbeethread'
  AND q.question_title = 'Zigbee is typically used for what kind of networks?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Long-haul fiber backbones'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'CPU interconnects', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'zigbeethread'
  AND q.question_title = 'Zigbee is typically used for what kind of networks?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'CPU interconnects'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Zigbee is typically used for what kind of networks?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'zigbeethread'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Zigbee is typically used for what kind of networks?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Low-power wireless mesh networks', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'zigbeethread'
  AND q.question_title = 'Zigbee is typically used for what kind of networks?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Low-power wireless mesh networks'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Long-haul fiber backbones', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'zigbeethread'
  AND q.question_title = 'Zigbee is typically used for what kind of networks?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Long-haul fiber backbones'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'CPU interconnects', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'zigbeethread'
  AND q.question_title = 'Zigbee is typically used for what kind of networks?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'CPU interconnects'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A Zigbee coordinator does what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'zigbeethread'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A Zigbee coordinator does what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Starts the network and often manages joins', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'zigbeethread'
  AND q.question_title = 'A Zigbee coordinator does what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Starts the network and often manages joins'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Cools the radio chip', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'zigbeethread'
  AND q.question_title = 'A Zigbee coordinator does what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Cools the radio chip'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Prints invoices', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'zigbeethread'
  AND q.question_title = 'A Zigbee coordinator does what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Prints invoices'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A Zigbee coordinator does what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'zigbeethread'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A Zigbee coordinator does what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Starts the network and often manages joins', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'zigbeethread'
  AND q.question_title = 'A Zigbee coordinator does what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Starts the network and often manages joins'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Cools the radio chip', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'zigbeethread'
  AND q.question_title = 'A Zigbee coordinator does what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Cools the radio chip'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Prints invoices', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'zigbeethread'
  AND q.question_title = 'A Zigbee coordinator does what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Prints invoices'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Thread is an IP-based mesh designed for what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'zigbeethread'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Thread is an IP-based mesh designed for what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Low-power home and building devices', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'zigbeethread'
  AND q.question_title = 'Thread is an IP-based mesh designed for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Low-power home and building devices'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Satellite television encoding', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'zigbeethread'
  AND q.question_title = 'Thread is an IP-based mesh designed for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Satellite television encoding'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'GPU rendering', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'zigbeethread'
  AND q.question_title = 'Thread is an IP-based mesh designed for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'GPU rendering'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Thread is an IP-based mesh designed for what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'zigbeethread'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Thread is an IP-based mesh designed for what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Low-power home and building devices', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'zigbeethread'
  AND q.question_title = 'Thread is an IP-based mesh designed for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Low-power home and building devices'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Satellite television encoding', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'zigbeethread'
  AND q.question_title = 'Thread is an IP-based mesh designed for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Satellite television encoding'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'GPU rendering', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'zigbeethread'
  AND q.question_title = 'Thread is an IP-based mesh designed for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'GPU rendering'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Mesh routing helps devices do what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'zigbeethread'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Mesh routing helps devices do what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Reach the coordinator through neighboring nodes', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'zigbeethread'
  AND q.question_title = 'Mesh routing helps devices do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Reach the coordinator through neighboring nodes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Share a single battery with the whole house', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'zigbeethread'
  AND q.question_title = 'Mesh routing helps devices do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Share a single battery with the whole house'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Skip all addressing', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'zigbeethread'
  AND q.question_title = 'Mesh routing helps devices do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Skip all addressing'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Mesh routing helps devices do what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'zigbeethread'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Mesh routing helps devices do what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Reach the coordinator through neighboring nodes', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'zigbeethread'
  AND q.question_title = 'Mesh routing helps devices do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Reach the coordinator through neighboring nodes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Share a single battery with the whole house', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'zigbeethread'
  AND q.question_title = 'Mesh routing helps devices do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Share a single battery with the whole house'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Skip all addressing', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'zigbeethread'
  AND q.question_title = 'Mesh routing helps devices do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Skip all addressing'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why commission devices onto a home mesh securely?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'zigbeethread'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why commission devices onto a home mesh securely?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unauthorized devices should not join the network', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'zigbeethread'
  AND q.question_title = 'Why commission devices onto a home mesh securely?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unauthorized devices should not join the network'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Commissioning increases lamp wattage', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'zigbeethread'
  AND q.question_title = 'Why commission devices onto a home mesh securely?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Commissioning increases lamp wattage'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mesh networks cannot use keys', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'zigbeethread'
  AND q.question_title = 'Why commission devices onto a home mesh securely?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mesh networks cannot use keys'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why commission devices onto a home mesh securely?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'zigbeethread'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why commission devices onto a home mesh securely?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unauthorized devices should not join the network', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'zigbeethread'
  AND q.question_title = 'Why commission devices onto a home mesh securely?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unauthorized devices should not join the network'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Commissioning increases lamp wattage', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'zigbeethread'
  AND q.question_title = 'Why commission devices onto a home mesh securely?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Commissioning increases lamp wattage'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mesh networks cannot use keys', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'zigbeethread'
  AND q.question_title = 'Why commission devices onto a home mesh securely?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mesh networks cannot use keys'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'BLE stands for what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'bleiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'BLE stands for what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Bluetooth Low Energy', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bleiot'
  AND q.question_title = 'BLE stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Bluetooth Low Energy'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Binary Link Ethernet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bleiot'
  AND q.question_title = 'BLE stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Binary Link Ethernet'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Basic Logic Engine', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bleiot'
  AND q.question_title = 'BLE stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Basic Logic Engine'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'BLE stands for what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'bleiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'BLE stands for what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Bluetooth Low Energy', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bleiot'
  AND q.question_title = 'BLE stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Bluetooth Low Energy'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Binary Link Ethernet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bleiot'
  AND q.question_title = 'BLE stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Binary Link Ethernet'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Basic Logic Engine', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bleiot'
  AND q.question_title = 'BLE stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Basic Logic Engine'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A BLE peripheral typically does what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'bleiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A BLE peripheral typically does what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Advertises and offers data to a central device', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bleiot'
  AND q.question_title = 'A BLE peripheral typically does what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Advertises and offers data to a central device'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Routes internet traffic for a city', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bleiot'
  AND q.question_title = 'A BLE peripheral typically does what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Routes internet traffic for a city'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compiles Linux kernels', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bleiot'
  AND q.question_title = 'A BLE peripheral typically does what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compiles Linux kernels'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A BLE peripheral typically does what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'bleiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A BLE peripheral typically does what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Advertises and offers data to a central device', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bleiot'
  AND q.question_title = 'A BLE peripheral typically does what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Advertises and offers data to a central device'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Routes internet traffic for a city', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bleiot'
  AND q.question_title = 'A BLE peripheral typically does what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Routes internet traffic for a city'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compiles Linux kernels', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bleiot'
  AND q.question_title = 'A BLE peripheral typically does what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compiles Linux kernels'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'GATT services organize what on a BLE device?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'bleiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'GATT services organize what on a BLE device?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Characteristics that a client can read, write, or subscribe to', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bleiot'
  AND q.question_title = 'GATT services organize what on a BLE device?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Characteristics that a client can read, write, or subscribe to'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The physical battery chemistry', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bleiot'
  AND q.question_title = 'GATT services organize what on a BLE device?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The physical battery chemistry'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The PCB solder mask color', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bleiot'
  AND q.question_title = 'GATT services organize what on a BLE device?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The PCB solder mask color'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'GATT services organize what on a BLE device?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'bleiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'GATT services organize what on a BLE device?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Characteristics that a client can read, write, or subscribe to', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bleiot'
  AND q.question_title = 'GATT services organize what on a BLE device?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Characteristics that a client can read, write, or subscribe to'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The physical battery chemistry', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bleiot'
  AND q.question_title = 'GATT services organize what on a BLE device?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The physical battery chemistry'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The PCB solder mask color', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bleiot'
  AND q.question_title = 'GATT services organize what on a BLE device?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The PCB solder mask color'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why is BLE suited to battery sensors?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'bleiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why is BLE suited to battery sensors?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It is designed for low-power, short-range links', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bleiot'
  AND q.question_title = 'Why is BLE suited to battery sensors?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It is designed for low-power, short-range links'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'BLE always uses more power than Wi-Fi video', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bleiot'
  AND q.question_title = 'Why is BLE suited to battery sensors?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'BLE always uses more power than Wi-Fi video'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'BLE requires mains voltage', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bleiot'
  AND q.question_title = 'Why is BLE suited to battery sensors?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'BLE requires mains voltage'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why is BLE suited to battery sensors?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'bleiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why is BLE suited to battery sensors?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It is designed for low-power, short-range links', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bleiot'
  AND q.question_title = 'Why is BLE suited to battery sensors?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It is designed for low-power, short-range links'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'BLE always uses more power than Wi-Fi video', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bleiot'
  AND q.question_title = 'Why is BLE suited to battery sensors?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'BLE always uses more power than Wi-Fi video'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'BLE requires mains voltage', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bleiot'
  AND q.question_title = 'Why is BLE suited to battery sensors?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'BLE requires mains voltage'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Advertising packets let a scanner do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'bleiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Advertising packets let a scanner do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Discover nearby BLE devices', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bleiot'
  AND q.question_title = 'Advertising packets let a scanner do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Discover nearby BLE devices'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Format the scanner storage', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bleiot'
  AND q.question_title = 'Advertising packets let a scanner do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Format the scanner storage'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increase the sensor''s ADC resolution', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bleiot'
  AND q.question_title = 'Advertising packets let a scanner do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increase the sensor''s ADC resolution'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Advertising packets let a scanner do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'bleiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Advertising packets let a scanner do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Discover nearby BLE devices', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bleiot'
  AND q.question_title = 'Advertising packets let a scanner do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Discover nearby BLE devices'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Format the scanner storage', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bleiot'
  AND q.question_title = 'Advertising packets let a scanner do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Format the scanner storage'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increase the sensor''s ADC resolution', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'bleiot'
  AND q.question_title = 'Advertising packets let a scanner do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increase the sensor''s ADC resolution'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'MicroPython is a version of what language for microcontrollers?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'micropythonboards'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'MicroPython is a version of what language for microcontrollers?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Python', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'micropythonboards'
  AND q.question_title = 'MicroPython is a version of what language for microcontrollers?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Python'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'SQL', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'micropythonboards'
  AND q.question_title = 'MicroPython is a version of what language for microcontrollers?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'SQL'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'HTML', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'micropythonboards'
  AND q.question_title = 'MicroPython is a version of what language for microcontrollers?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'HTML'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'MicroPython is a version of what language for microcontrollers?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'micropythonboards'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'MicroPython is a version of what language for microcontrollers?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Python', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'micropythonboards'
  AND q.question_title = 'MicroPython is a version of what language for microcontrollers?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Python'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'SQL', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'micropythonboards'
  AND q.question_title = 'MicroPython is a version of what language for microcontrollers?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'SQL'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'HTML', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'micropythonboards'
  AND q.question_title = 'MicroPython is a version of what language for microcontrollers?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'HTML'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'The REPL lets a developer do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'micropythonboards'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'The REPL lets a developer do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Type commands and see results interactively', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'micropythonboards'
  AND q.question_title = 'The REPL lets a developer do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Type commands and see results interactively'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Solder components automatically', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'micropythonboards'
  AND q.question_title = 'The REPL lets a developer do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Solder components automatically'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Replace the bootloader with a spreadsheet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'micropythonboards'
  AND q.question_title = 'The REPL lets a developer do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Replace the bootloader with a spreadsheet'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'The REPL lets a developer do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'micropythonboards'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'The REPL lets a developer do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Type commands and see results interactively', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'micropythonboards'
  AND q.question_title = 'The REPL lets a developer do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Type commands and see results interactively'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Solder components automatically', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'micropythonboards'
  AND q.question_title = 'The REPL lets a developer do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Solder components automatically'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Replace the bootloader with a spreadsheet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'micropythonboards'
  AND q.question_title = 'The REPL lets a developer do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Replace the bootloader with a spreadsheet'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why is machine.Pin used?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'micropythonboards'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why is machine.Pin used?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It controls a GPIO pin from MicroPython', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'micropythonboards'
  AND q.question_title = 'Why is machine.Pin used?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It controls a GPIO pin from MicroPython'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It formats the board flash', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'micropythonboards'
  AND q.question_title = 'Why is machine.Pin used?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It formats the board flash'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It assigns a public IP address', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'micropythonboards'
  AND q.question_title = 'Why is machine.Pin used?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It assigns a public IP address'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why is machine.Pin used?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'micropythonboards'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why is machine.Pin used?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It controls a GPIO pin from MicroPython', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'micropythonboards'
  AND q.question_title = 'Why is machine.Pin used?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It controls a GPIO pin from MicroPython'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It formats the board flash', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'micropythonboards'
  AND q.question_title = 'Why is machine.Pin used?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It formats the board flash'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It assigns a public IP address', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'micropythonboards'
  AND q.question_title = 'Why is machine.Pin used?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It assigns a public IP address'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A main.py file on a board often does what at boot?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'micropythonboards'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A main.py file on a board often does what at boot?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Runs the application after boot.py', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'micropythonboards'
  AND q.question_title = 'A main.py file on a board often does what at boot?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Runs the application after boot.py'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deletes the interpreter', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'micropythonboards'
  AND q.question_title = 'A main.py file on a board often does what at boot?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deletes the interpreter'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disables all pins forever', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'micropythonboards'
  AND q.question_title = 'A main.py file on a board often does what at boot?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disables all pins forever'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A main.py file on a board often does what at boot?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'micropythonboards'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A main.py file on a board often does what at boot?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Runs the application after boot.py', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'micropythonboards'
  AND q.question_title = 'A main.py file on a board often does what at boot?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Runs the application after boot.py'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deletes the interpreter', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'micropythonboards'
  AND q.question_title = 'A main.py file on a board often does what at boot?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deletes the interpreter'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disables all pins forever', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'micropythonboards'
  AND q.question_title = 'A main.py file on a board often does what at boot?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disables all pins forever'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why catch exceptions in a long-running device loop?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'micropythonboards'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why catch exceptions in a long-running device loop?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A single error should not silently stop the device', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'micropythonboards'
  AND q.question_title = 'Why catch exceptions in a long-running device loop?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A single error should not silently stop the device'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Exceptions increase radio range', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'micropythonboards'
  AND q.question_title = 'Why catch exceptions in a long-running device loop?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Exceptions increase radio range'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'MicroPython cannot raise errors', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'micropythonboards'
  AND q.question_title = 'Why catch exceptions in a long-running device loop?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'MicroPython cannot raise errors'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why catch exceptions in a long-running device loop?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'micropythonboards'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why catch exceptions in a long-running device loop?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A single error should not silently stop the device', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'micropythonboards'
  AND q.question_title = 'Why catch exceptions in a long-running device loop?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A single error should not silently stop the device'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Exceptions increase radio range', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'micropythonboards'
  AND q.question_title = 'Why catch exceptions in a long-running device loop?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Exceptions increase radio range'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'MicroPython cannot raise errors', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'micropythonboards'
  AND q.question_title = 'Why catch exceptions in a long-running device loop?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'MicroPython cannot raise errors'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'GPIO stands for what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'gpioserialbuses'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'GPIO stands for what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'General-Purpose Input/Output', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gpioserialbuses'
  AND q.question_title = 'GPIO stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'General-Purpose Input/Output'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Global Packet Internet Overlay', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gpioserialbuses'
  AND q.question_title = 'GPIO stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Global Packet Internet Overlay'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Graphics Processor Internal Oscillator', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gpioserialbuses'
  AND q.question_title = 'GPIO stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Graphics Processor Internal Oscillator'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'GPIO stands for what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'gpioserialbuses'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'GPIO stands for what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'General-Purpose Input/Output', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gpioserialbuses'
  AND q.question_title = 'GPIO stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'General-Purpose Input/Output'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Global Packet Internet Overlay', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gpioserialbuses'
  AND q.question_title = 'GPIO stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Global Packet Internet Overlay'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Graphics Processor Internal Oscillator', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gpioserialbuses'
  AND q.question_title = 'GPIO stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Graphics Processor Internal Oscillator'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'I2C typically uses which two signal lines?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'gpioserialbuses'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'I2C typically uses which two signal lines?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'SDA and SCL', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gpioserialbuses'
  AND q.question_title = 'I2C typically uses which two signal lines?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'SDA and SCL'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'TX and RX only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gpioserialbuses'
  AND q.question_title = 'I2C typically uses which two signal lines?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'TX and RX only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'MOSI and HDMI', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gpioserialbuses'
  AND q.question_title = 'I2C typically uses which two signal lines?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'MOSI and HDMI'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'I2C typically uses which two signal lines?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'gpioserialbuses'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'I2C typically uses which two signal lines?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'SDA and SCL', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gpioserialbuses'
  AND q.question_title = 'I2C typically uses which two signal lines?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'SDA and SCL'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'TX and RX only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gpioserialbuses'
  AND q.question_title = 'I2C typically uses which two signal lines?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'TX and RX only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'MOSI and HDMI', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gpioserialbuses'
  AND q.question_title = 'I2C typically uses which two signal lines?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'MOSI and HDMI'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'SPI usually needs which extra line compared with a simple two-wire bus?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'gpioserialbuses'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'SPI usually needs which extra line compared with a simple two-wire bus?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A chip-select line for each device', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gpioserialbuses'
  AND q.question_title = 'SPI usually needs which extra line compared with a simple two-wire bus?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A chip-select line for each device'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A fiber optic pair', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gpioserialbuses'
  AND q.question_title = 'SPI usually needs which extra line compared with a simple two-wire bus?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A fiber optic pair'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A mains earth wire only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gpioserialbuses'
  AND q.question_title = 'SPI usually needs which extra line compared with a simple two-wire bus?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A mains earth wire only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'SPI usually needs which extra line compared with a simple two-wire bus?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'gpioserialbuses'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'SPI usually needs which extra line compared with a simple two-wire bus?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A chip-select line for each device', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gpioserialbuses'
  AND q.question_title = 'SPI usually needs which extra line compared with a simple two-wire bus?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A chip-select line for each device'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A fiber optic pair', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gpioserialbuses'
  AND q.question_title = 'SPI usually needs which extra line compared with a simple two-wire bus?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A fiber optic pair'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A mains earth wire only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gpioserialbuses'
  AND q.question_title = 'SPI usually needs which extra line compared with a simple two-wire bus?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A mains earth wire only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'UART serial communication is commonly used for what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'gpioserialbuses'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'UART serial communication is commonly used for what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Simple point-to-point byte streams, including debug logs', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gpioserialbuses'
  AND q.question_title = 'UART serial communication is commonly used for what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Simple point-to-point byte streams, including debug logs'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '3D scene graphs', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gpioserialbuses'
  AND q.question_title = 'UART serial communication is commonly used for what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '3D scene graphs'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'DNS zone transfers only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gpioserialbuses'
  AND q.question_title = 'UART serial communication is commonly used for what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'DNS zone transfers only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'UART serial communication is commonly used for what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'gpioserialbuses'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'UART serial communication is commonly used for what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Simple point-to-point byte streams, including debug logs', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gpioserialbuses'
  AND q.question_title = 'UART serial communication is commonly used for what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Simple point-to-point byte streams, including debug logs'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '3D scene graphs', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gpioserialbuses'
  AND q.question_title = 'UART serial communication is commonly used for what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '3D scene graphs'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'DNS zone transfers only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gpioserialbuses'
  AND q.question_title = 'UART serial communication is commonly used for what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'DNS zone transfers only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why share a common ground between boards?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'gpioserialbuses'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why share a common ground between boards?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Signal voltages need a common reference', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gpioserialbuses'
  AND q.question_title = 'Why share a common ground between boards?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Signal voltages need a common reference'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Ground wires carry the firmware image', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gpioserialbuses'
  AND q.question_title = 'Why share a common ground between boards?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Ground wires carry the firmware image'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A shared ground disables I2C', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gpioserialbuses'
  AND q.question_title = 'Why share a common ground between boards?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A shared ground disables I2C'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why share a common ground between boards?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'gpioserialbuses'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why share a common ground between boards?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Signal voltages need a common reference', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gpioserialbuses'
  AND q.question_title = 'Why share a common ground between boards?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Signal voltages need a common reference'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Ground wires carry the firmware image', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gpioserialbuses'
  AND q.question_title = 'Why share a common ground between boards?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Ground wires carry the firmware image'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A shared ground disables I2C', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gpioserialbuses'
  AND q.question_title = 'Why share a common ground between boards?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A shared ground disables I2C'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Offset error means a sensor reading is what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'sensorcalibration'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Offset error means a sensor reading is what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Shifted by a roughly constant amount', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sensorcalibration'
  AND q.question_title = 'Offset error means a sensor reading is what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Shifted by a roughly constant amount'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Always exactly correct', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sensorcalibration'
  AND q.question_title = 'Offset error means a sensor reading is what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Always exactly correct'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unrelated to the measured quantity', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sensorcalibration'
  AND q.question_title = 'Offset error means a sensor reading is what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unrelated to the measured quantity'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Offset error means a sensor reading is what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'sensorcalibration'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Offset error means a sensor reading is what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Shifted by a roughly constant amount', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sensorcalibration'
  AND q.question_title = 'Offset error means a sensor reading is what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Shifted by a roughly constant amount'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Always exactly correct', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sensorcalibration'
  AND q.question_title = 'Offset error means a sensor reading is what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Always exactly correct'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unrelated to the measured quantity', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sensorcalibration'
  AND q.question_title = 'Offset error means a sensor reading is what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unrelated to the measured quantity'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A two-point calibration uses what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'sensorcalibration'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A two-point calibration uses what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Two known reference values', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sensorcalibration'
  AND q.question_title = 'A two-point calibration uses what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Two known reference values'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only a random guess', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sensorcalibration'
  AND q.question_title = 'A two-point calibration uses what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only a random guess'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The device serial number', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sensorcalibration'
  AND q.question_title = 'A two-point calibration uses what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The device serial number'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A two-point calibration uses what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'sensorcalibration'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A two-point calibration uses what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Two known reference values', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sensorcalibration'
  AND q.question_title = 'A two-point calibration uses what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Two known reference values'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only a random guess', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sensorcalibration'
  AND q.question_title = 'A two-point calibration uses what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only a random guess'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The device serial number', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sensorcalibration'
  AND q.question_title = 'A two-point calibration uses what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The device serial number'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why recalibrate after replacing a sensor?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'sensorcalibration'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why recalibrate after replacing a sensor?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The new part can have a different offset or scale', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sensorcalibration'
  AND q.question_title = 'Why recalibrate after replacing a sensor?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The new part can have a different offset or scale'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Replacement always improves accuracy without checks', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sensorcalibration'
  AND q.question_title = 'Why recalibrate after replacing a sensor?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Replacement always improves accuracy without checks'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Calibration is stored only in the cloud theme', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sensorcalibration'
  AND q.question_title = 'Why recalibrate after replacing a sensor?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Calibration is stored only in the cloud theme'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why recalibrate after replacing a sensor?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'sensorcalibration'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why recalibrate after replacing a sensor?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The new part can have a different offset or scale', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sensorcalibration'
  AND q.question_title = 'Why recalibrate after replacing a sensor?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The new part can have a different offset or scale'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Replacement always improves accuracy without checks', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sensorcalibration'
  AND q.question_title = 'Why recalibrate after replacing a sensor?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Replacement always improves accuracy without checks'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Calibration is stored only in the cloud theme', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sensorcalibration'
  AND q.question_title = 'Why recalibrate after replacing a sensor?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Calibration is stored only in the cloud theme'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Units must be converted when what happens?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'sensorcalibration'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Units must be converted when what happens?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The sensor reports a different unit than the application expects', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sensorcalibration'
  AND q.question_title = 'Units must be converted when what happens?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The sensor reports a different unit than the application expects'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The cable is a different color', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sensorcalibration'
  AND q.question_title = 'Units must be converted when what happens?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The cable is a different color'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The dashboard uses a dark theme', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sensorcalibration'
  AND q.question_title = 'Units must be converted when what happens?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The dashboard uses a dark theme'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Units must be converted when what happens?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'sensorcalibration'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Units must be converted when what happens?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The sensor reports a different unit than the application expects', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sensorcalibration'
  AND q.question_title = 'Units must be converted when what happens?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The sensor reports a different unit than the application expects'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The cable is a different color', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sensorcalibration'
  AND q.question_title = 'Units must be converted when what happens?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The cable is a different color'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The dashboard uses a dark theme', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sensorcalibration'
  AND q.question_title = 'Units must be converted when what happens?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The dashboard uses a dark theme'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Averaging several samples helps when readings are what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'sensorcalibration'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Averaging several samples helps when readings are what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Noisy', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sensorcalibration'
  AND q.question_title = 'Averaging several samples helps when readings are what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Noisy'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Already infinite precision', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sensorcalibration'
  AND q.question_title = 'Averaging several samples helps when readings are what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Already infinite precision'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Stored as images only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sensorcalibration'
  AND q.question_title = 'Averaging several samples helps when readings are what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Stored as images only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Averaging several samples helps when readings are what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'sensorcalibration'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Averaging several samples helps when readings are what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Noisy', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sensorcalibration'
  AND q.question_title = 'Averaging several samples helps when readings are what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Noisy'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Already infinite precision', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sensorcalibration'
  AND q.question_title = 'Averaging several samples helps when readings are what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Already infinite precision'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Stored as images only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sensorcalibration'
  AND q.question_title = 'Averaging several samples helps when readings are what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Stored as images only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An IoT dashboard mainly shows what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotdashboards'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An IoT dashboard mainly shows what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Live or recent device data and status', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdashboards'
  AND q.question_title = 'An IoT dashboard mainly shows what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Live or recent device data and status'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the PCB layout', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdashboards'
  AND q.question_title = 'An IoT dashboard mainly shows what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the PCB layout'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The compiler license text', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdashboards'
  AND q.question_title = 'An IoT dashboard mainly shows what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The compiler license text'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An IoT dashboard mainly shows what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotdashboards'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An IoT dashboard mainly shows what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Live or recent device data and status', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdashboards'
  AND q.question_title = 'An IoT dashboard mainly shows what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Live or recent device data and status'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the PCB layout', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdashboards'
  AND q.question_title = 'An IoT dashboard mainly shows what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the PCB layout'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The compiler license text', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdashboards'
  AND q.question_title = 'An IoT dashboard mainly shows what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The compiler license text'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Time-series charts are useful for what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotdashboards'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Time-series charts are useful for what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Seeing how a value changes over time', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdashboards'
  AND q.question_title = 'Time-series charts are useful for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Seeing how a value changes over time'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Editing firmware source', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdashboards'
  AND q.question_title = 'Time-series charts are useful for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Editing firmware source'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Assigning I2C addresses', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdashboards'
  AND q.question_title = 'Time-series charts are useful for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Assigning I2C addresses'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Time-series charts are useful for what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotdashboards'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Time-series charts are useful for what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Seeing how a value changes over time', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdashboards'
  AND q.question_title = 'Time-series charts are useful for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Seeing how a value changes over time'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Editing firmware source', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdashboards'
  AND q.question_title = 'Time-series charts are useful for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Editing firmware source'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Assigning I2C addresses', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdashboards'
  AND q.question_title = 'Time-series charts are useful for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Assigning I2C addresses'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why authenticate dashboard users?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotdashboards'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why authenticate dashboard users?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Telemetry and controls should not be public by default', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdashboards'
  AND q.question_title = 'Why authenticate dashboard users?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Telemetry and controls should not be public by default'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Authentication increases sensor accuracy', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdashboards'
  AND q.question_title = 'Why authenticate dashboard users?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Authentication increases sensor accuracy'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Dashboards cannot show numbers otherwise', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdashboards'
  AND q.question_title = 'Why authenticate dashboard users?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Dashboards cannot show numbers otherwise'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why authenticate dashboard users?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotdashboards'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why authenticate dashboard users?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Telemetry and controls should not be public by default', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdashboards'
  AND q.question_title = 'Why authenticate dashboard users?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Telemetry and controls should not be public by default'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Authentication increases sensor accuracy', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdashboards'
  AND q.question_title = 'Why authenticate dashboard users?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Authentication increases sensor accuracy'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Dashboards cannot show numbers otherwise', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdashboards'
  AND q.question_title = 'Why authenticate dashboard users?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Dashboards cannot show numbers otherwise'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Alert thresholds fire when a value does what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotdashboards'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Alert thresholds fire when a value does what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Crosses a configured limit', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdashboards'
  AND q.question_title = 'Alert thresholds fire when a value does what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Crosses a configured limit'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Is displayed in blue', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdashboards'
  AND q.question_title = 'Alert thresholds fire when a value does what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Is displayed in blue'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Is stored in UTC', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdashboards'
  AND q.question_title = 'Alert thresholds fire when a value does what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Is stored in UTC'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Alert thresholds fire when a value does what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotdashboards'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Alert thresholds fire when a value does what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Crosses a configured limit', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdashboards'
  AND q.question_title = 'Alert thresholds fire when a value does what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Crosses a configured limit'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Is displayed in blue', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdashboards'
  AND q.question_title = 'Alert thresholds fire when a value does what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Is displayed in blue'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Is stored in UTC', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdashboards'
  AND q.question_title = 'Alert thresholds fire when a value does what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Is stored in UTC'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why label units on dashboard widgets?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotdashboards'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why label units on dashboard widgets?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Readers need to know whether a number is Celsius, volts, or another unit', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdashboards'
  AND q.question_title = 'Why label units on dashboard widgets?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Readers need to know whether a number is Celsius, volts, or another unit'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Units disable charts', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdashboards'
  AND q.question_title = 'Why label units on dashboard widgets?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Units disable charts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Widgets cannot show titles', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdashboards'
  AND q.question_title = 'Why label units on dashboard widgets?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Widgets cannot show titles'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why label units on dashboard widgets?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotdashboards'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why label units on dashboard widgets?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Readers need to know whether a number is Celsius, volts, or another unit', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdashboards'
  AND q.question_title = 'Why label units on dashboard widgets?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Readers need to know whether a number is Celsius, volts, or another unit'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Units disable charts', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdashboards'
  AND q.question_title = 'Why label units on dashboard widgets?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Units disable charts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Widgets cannot show titles', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotdashboards'
  AND q.question_title = 'Why label units on dashboard widgets?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Widgets cannot show titles'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A digital twin is what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'digitaltwins'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A digital twin is what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A software model kept in step with a physical asset', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'digitaltwins'
  AND q.question_title = 'A digital twin is what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A software model kept in step with a physical asset'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A spare circuit board in a drawer', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'digitaltwins'
  AND q.question_title = 'A digital twin is what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A spare circuit board in a drawer'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A type of battery chemistry', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'digitaltwins'
  AND q.question_title = 'A digital twin is what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A type of battery chemistry'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A digital twin is what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'digitaltwins'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A digital twin is what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A software model kept in step with a physical asset', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'digitaltwins'
  AND q.question_title = 'A digital twin is what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A software model kept in step with a physical asset'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A spare circuit board in a drawer', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'digitaltwins'
  AND q.question_title = 'A digital twin is what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A spare circuit board in a drawer'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A type of battery chemistry', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'digitaltwins'
  AND q.question_title = 'A digital twin is what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A type of battery chemistry'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why keep the twin synchronized with the physical asset?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'digitaltwins'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why keep the twin synchronized with the physical asset?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Decisions should use the current state, not a stale copy', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'digitaltwins'
  AND q.question_title = 'Why keep the twin synchronized with the physical asset?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Decisions should use the current state, not a stale copy'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Synchronization increases motor RPM', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'digitaltwins'
  AND q.question_title = 'Why keep the twin synchronized with the physical asset?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Synchronization increases motor RPM'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Twins cannot store telemetry', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'digitaltwins'
  AND q.question_title = 'Why keep the twin synchronized with the physical asset?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Twins cannot store telemetry'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why keep the twin synchronized with the physical asset?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'digitaltwins'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why keep the twin synchronized with the physical asset?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Decisions should use the current state, not a stale copy', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'digitaltwins'
  AND q.question_title = 'Why keep the twin synchronized with the physical asset?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Decisions should use the current state, not a stale copy'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Synchronization increases motor RPM', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'digitaltwins'
  AND q.question_title = 'Why keep the twin synchronized with the physical asset?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Synchronization increases motor RPM'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Twins cannot store telemetry', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'digitaltwins'
  AND q.question_title = 'Why keep the twin synchronized with the physical asset?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Twins cannot store telemetry'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Simulation on a twin can help operators do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'digitaltwins'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Simulation on a twin can help operators do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Try a change before applying it to the real machine', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'digitaltwins'
  AND q.question_title = 'Simulation on a twin can help operators do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Try a change before applying it to the real machine'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Remove the need for sensors', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'digitaltwins'
  AND q.question_title = 'Simulation on a twin can help operators do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Remove the need for sensors'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Print a replacement enclosure automatically', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'digitaltwins'
  AND q.question_title = 'Simulation on a twin can help operators do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Print a replacement enclosure automatically'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Simulation on a twin can help operators do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'digitaltwins'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Simulation on a twin can help operators do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Try a change before applying it to the real machine', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'digitaltwins'
  AND q.question_title = 'Simulation on a twin can help operators do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Try a change before applying it to the real machine'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Remove the need for sensors', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'digitaltwins'
  AND q.question_title = 'Simulation on a twin can help operators do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Remove the need for sensors'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Print a replacement enclosure automatically', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'digitaltwins'
  AND q.question_title = 'Simulation on a twin can help operators do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Print a replacement enclosure automatically'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A twin model typically includes what besides live telemetry?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'digitaltwins'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A twin model typically includes what besides live telemetry?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Asset identity, structure, and relevant properties', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'digitaltwins'
  AND q.question_title = 'A twin model typically includes what besides live telemetry?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Asset identity, structure, and relevant properties'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only a random color', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'digitaltwins'
  AND q.question_title = 'A twin model typically includes what besides live telemetry?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only a random color'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The office Wi-Fi password', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'digitaltwins'
  AND q.question_title = 'A twin model typically includes what besides live telemetry?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The office Wi-Fi password'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A twin model typically includes what besides live telemetry?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'digitaltwins'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A twin model typically includes what besides live telemetry?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Asset identity, structure, and relevant properties', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'digitaltwins'
  AND q.question_title = 'A twin model typically includes what besides live telemetry?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Asset identity, structure, and relevant properties'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only a random color', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'digitaltwins'
  AND q.question_title = 'A twin model typically includes what besides live telemetry?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only a random color'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The office Wi-Fi password', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'digitaltwins'
  AND q.question_title = 'A twin model typically includes what besides live telemetry?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The office Wi-Fi password'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why version a twin model after a hardware change?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'digitaltwins'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why version a twin model after a hardware change?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The model should match the installed equipment', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'digitaltwins'
  AND q.question_title = 'Why version a twin model after a hardware change?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The model should match the installed equipment'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Versioning deletes historical data', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'digitaltwins'
  AND q.question_title = 'Why version a twin model after a hardware change?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Versioning deletes historical data'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Hardware changes cannot be described', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'digitaltwins'
  AND q.question_title = 'Why version a twin model after a hardware change?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Hardware changes cannot be described'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why version a twin model after a hardware change?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'digitaltwins'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why version a twin model after a hardware change?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The model should match the installed equipment', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'digitaltwins'
  AND q.question_title = 'Why version a twin model after a hardware change?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The model should match the installed equipment'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Versioning deletes historical data', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'digitaltwins'
  AND q.question_title = 'Why version a twin model after a hardware change?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Versioning deletes historical data'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Hardware changes cannot be described', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'digitaltwins'
  AND q.question_title = 'Why version a twin model after a hardware change?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Hardware changes cannot be described'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'CoAP is designed for what kind of devices?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'coapprotocol'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'CoAP is designed for what kind of devices?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Constrained devices with limited power and bandwidth', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'coapprotocol'
  AND q.question_title = 'CoAP is designed for what kind of devices?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Constrained devices with limited power and bandwidth'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Desktop video editors', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'coapprotocol'
  AND q.question_title = 'CoAP is designed for what kind of devices?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Desktop video editors'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mainframe tape libraries only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'coapprotocol'
  AND q.question_title = 'CoAP is designed for what kind of devices?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mainframe tape libraries only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'CoAP is designed for what kind of devices?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'coapprotocol'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'CoAP is designed for what kind of devices?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Constrained devices with limited power and bandwidth', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'coapprotocol'
  AND q.question_title = 'CoAP is designed for what kind of devices?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Constrained devices with limited power and bandwidth'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Desktop video editors', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'coapprotocol'
  AND q.question_title = 'CoAP is designed for what kind of devices?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Desktop video editors'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mainframe tape libraries only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'coapprotocol'
  AND q.question_title = 'CoAP is designed for what kind of devices?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mainframe tape libraries only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'CoAP often runs over which transport?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'coapprotocol'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'CoAP often runs over which transport?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'UDP', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'coapprotocol'
  AND q.question_title = 'CoAP often runs over which transport?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'UDP'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'HDMI', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'coapprotocol'
  AND q.question_title = 'CoAP often runs over which transport?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'HDMI'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'I2C', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'coapprotocol'
  AND q.question_title = 'CoAP often runs over which transport?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'I2C'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'CoAP often runs over which transport?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'coapprotocol'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'CoAP often runs over which transport?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'UDP', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'coapprotocol'
  AND q.question_title = 'CoAP often runs over which transport?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'UDP'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'HDMI', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'coapprotocol'
  AND q.question_title = 'CoAP often runs over which transport?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'HDMI'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'I2C', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'coapprotocol'
  AND q.question_title = 'CoAP often runs over which transport?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'I2C'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a CoAP GET request retrieve?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'coapprotocol'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a CoAP GET request retrieve?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A representation of a resource', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'coapprotocol'
  AND q.question_title = 'What does a CoAP GET request retrieve?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A representation of a resource'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A new MAC address', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'coapprotocol'
  AND q.question_title = 'What does a CoAP GET request retrieve?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A new MAC address'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The device enclosure color', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'coapprotocol'
  AND q.question_title = 'What does a CoAP GET request retrieve?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The device enclosure color'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a CoAP GET request retrieve?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'coapprotocol'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a CoAP GET request retrieve?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A representation of a resource', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'coapprotocol'
  AND q.question_title = 'What does a CoAP GET request retrieve?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A representation of a resource'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A new MAC address', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'coapprotocol'
  AND q.question_title = 'What does a CoAP GET request retrieve?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A new MAC address'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The device enclosure color', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'coapprotocol'
  AND q.question_title = 'What does a CoAP GET request retrieve?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The device enclosure color'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Observe in CoAP lets a client do what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'coapprotocol'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Observe in CoAP lets a client do what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Receive updates when a resource changes', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'coapprotocol'
  AND q.question_title = 'Observe in CoAP lets a client do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Receive updates when a resource changes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increase flash size', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'coapprotocol'
  AND q.question_title = 'Observe in CoAP lets a client do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increase flash size'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disable acknowledgements forever', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'coapprotocol'
  AND q.question_title = 'Observe in CoAP lets a client do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disable acknowledgements forever'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Observe in CoAP lets a client do what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'coapprotocol'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Observe in CoAP lets a client do what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Receive updates when a resource changes', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'coapprotocol'
  AND q.question_title = 'Observe in CoAP lets a client do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Receive updates when a resource changes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increase flash size', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'coapprotocol'
  AND q.question_title = 'Observe in CoAP lets a client do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increase flash size'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disable acknowledgements forever', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'coapprotocol'
  AND q.question_title = 'Observe in CoAP lets a client do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disable acknowledgements forever'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why is CoAP smaller than many HTTP stacks?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'coapprotocol'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why is CoAP smaller than many HTTP stacks?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It uses a compact binary header aimed at constrained nodes', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'coapprotocol'
  AND q.question_title = 'Why is CoAP smaller than many HTTP stacks?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It uses a compact binary header aimed at constrained nodes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It cannot carry payloads', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'coapprotocol'
  AND q.question_title = 'Why is CoAP smaller than many HTTP stacks?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It cannot carry payloads'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It runs only on GPUs', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'coapprotocol'
  AND q.question_title = 'Why is CoAP smaller than many HTTP stacks?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It runs only on GPUs'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why is CoAP smaller than many HTTP stacks?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'coapprotocol'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why is CoAP smaller than many HTTP stacks?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It uses a compact binary header aimed at constrained nodes', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'coapprotocol'
  AND q.question_title = 'Why is CoAP smaller than many HTTP stacks?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It uses a compact binary header aimed at constrained nodes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It cannot carry payloads', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'coapprotocol'
  AND q.question_title = 'Why is CoAP smaller than many HTTP stacks?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It cannot carry payloads'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It runs only on GPUs', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'coapprotocol'
  AND q.question_title = 'Why is CoAP smaller than many HTTP stacks?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It runs only on GPUs'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'OTA firmware update means the device is updated how?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotfirmwareota'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'OTA firmware update means the device is updated how?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Over a network or radio link, without a local cable session', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotfirmwareota'
  AND q.question_title = 'OTA firmware update means the device is updated how?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Over a network or radio link, without a local cable session'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'By replacing the microcontroller chip', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotfirmwareota'
  AND q.question_title = 'OTA firmware update means the device is updated how?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'By replacing the microcontroller chip'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'By changing the dashboard theme', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotfirmwareota'
  AND q.question_title = 'OTA firmware update means the device is updated how?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'By changing the dashboard theme'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'OTA firmware update means the device is updated how?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotfirmwareota'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'OTA firmware update means the device is updated how?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Over a network or radio link, without a local cable session', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotfirmwareota'
  AND q.question_title = 'OTA firmware update means the device is updated how?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Over a network or radio link, without a local cable session'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'By replacing the microcontroller chip', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotfirmwareota'
  AND q.question_title = 'OTA firmware update means the device is updated how?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'By replacing the microcontroller chip'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'By changing the dashboard theme', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotfirmwareota'
  AND q.question_title = 'OTA firmware update means the device is updated how?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'By changing the dashboard theme'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why verify a firmware image before swapping to it?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotfirmwareota'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why verify a firmware image before swapping to it?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A corrupt or unsigned image can brick the device', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotfirmwareota'
  AND q.question_title = 'Why verify a firmware image before swapping to it?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A corrupt or unsigned image can brick the device'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Verification increases antenna gain', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotfirmwareota'
  AND q.question_title = 'Why verify a firmware image before swapping to it?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Verification increases antenna gain'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Images cannot be checked', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotfirmwareota'
  AND q.question_title = 'Why verify a firmware image before swapping to it?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Images cannot be checked'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why verify a firmware image before swapping to it?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotfirmwareota'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why verify a firmware image before swapping to it?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A corrupt or unsigned image can brick the device', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotfirmwareota'
  AND q.question_title = 'Why verify a firmware image before swapping to it?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A corrupt or unsigned image can brick the device'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Verification increases antenna gain', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotfirmwareota'
  AND q.question_title = 'Why verify a firmware image before swapping to it?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Verification increases antenna gain'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Images cannot be checked', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotfirmwareota'
  AND q.question_title = 'Why verify a firmware image before swapping to it?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Images cannot be checked'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A dual-bank flash layout helps recover when what happens?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotfirmwareota'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A dual-bank flash layout helps recover when what happens?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The new image fails to boot', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotfirmwareota'
  AND q.question_title = 'A dual-bank flash layout helps recover when what happens?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The new image fails to boot'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The LED color is wrong', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotfirmwareota'
  AND q.question_title = 'A dual-bank flash layout helps recover when what happens?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The LED color is wrong'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The dashboard chart is empty', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotfirmwareota'
  AND q.question_title = 'A dual-bank flash layout helps recover when what happens?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The dashboard chart is empty'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A dual-bank flash layout helps recover when what happens?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotfirmwareota'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A dual-bank flash layout helps recover when what happens?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The new image fails to boot', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotfirmwareota'
  AND q.question_title = 'A dual-bank flash layout helps recover when what happens?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The new image fails to boot'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The LED color is wrong', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotfirmwareota'
  AND q.question_title = 'A dual-bank flash layout helps recover when what happens?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The LED color is wrong'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The dashboard chart is empty', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotfirmwareota'
  AND q.question_title = 'A dual-bank flash layout helps recover when what happens?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The dashboard chart is empty'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why report the running firmware version?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotfirmwareota'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why report the running firmware version?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Operators need to know which build is installed', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotfirmwareota'
  AND q.question_title = 'Why report the running firmware version?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Operators need to know which build is installed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Version strings increase battery capacity', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotfirmwareota'
  AND q.question_title = 'Why report the running firmware version?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Version strings increase battery capacity'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Devices cannot store a version', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotfirmwareota'
  AND q.question_title = 'Why report the running firmware version?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Devices cannot store a version'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why report the running firmware version?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotfirmwareota'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why report the running firmware version?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Operators need to know which build is installed', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotfirmwareota'
  AND q.question_title = 'Why report the running firmware version?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Operators need to know which build is installed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Version strings increase battery capacity', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotfirmwareota'
  AND q.question_title = 'Why report the running firmware version?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Version strings increase battery capacity'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Devices cannot store a version', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotfirmwareota'
  AND q.question_title = 'Why report the running firmware version?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Devices cannot store a version'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Roll back a failed update to do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotfirmwareota'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Roll back a failed update to do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Return to a previously working image', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotfirmwareota'
  AND q.question_title = 'Roll back a failed update to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Return to a previously working image'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Erase the device identity permanently', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotfirmwareota'
  AND q.question_title = 'Roll back a failed update to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Erase the device identity permanently'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disable all sensors', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotfirmwareota'
  AND q.question_title = 'Roll back a failed update to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disable all sensors'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Roll back a failed update to do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotfirmwareota'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Roll back a failed update to do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Return to a previously working image', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotfirmwareota'
  AND q.question_title = 'Roll back a failed update to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Return to a previously working image'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Erase the device identity permanently', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotfirmwareota'
  AND q.question_title = 'Roll back a failed update to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Erase the device identity permanently'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disable all sensors', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotfirmwareota'
  AND q.question_title = 'Roll back a failed update to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disable all sensors'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An IoT gateway typically sits between what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotgateways'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An IoT gateway typically sits between what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Field devices and a wider IP network or cloud', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotgateways'
  AND q.question_title = 'An IoT gateway typically sits between what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Field devices and a wider IP network or cloud'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Two HDMI monitors', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotgateways'
  AND q.question_title = 'An IoT gateway typically sits between what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Two HDMI monitors'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A keyboard and a mouse only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotgateways'
  AND q.question_title = 'An IoT gateway typically sits between what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A keyboard and a mouse only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An IoT gateway typically sits between what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotgateways'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An IoT gateway typically sits between what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Field devices and a wider IP network or cloud', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotgateways'
  AND q.question_title = 'An IoT gateway typically sits between what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Field devices and a wider IP network or cloud'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Two HDMI monitors', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotgateways'
  AND q.question_title = 'An IoT gateway typically sits between what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Two HDMI monitors'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A keyboard and a mouse only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotgateways'
  AND q.question_title = 'An IoT gateway typically sits between what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A keyboard and a mouse only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Protocol translation on a gateway converts what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotgateways'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Protocol translation on a gateway converts what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A device protocol into another protocol the backend understands', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotgateways'
  AND q.question_title = 'Protocol translation on a gateway converts what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A device protocol into another protocol the backend understands'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Battery chemistry into voltage by itself', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotgateways'
  AND q.question_title = 'Protocol translation on a gateway converts what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Battery chemistry into voltage by itself'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'User names into sensor values', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotgateways'
  AND q.question_title = 'Protocol translation on a gateway converts what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'User names into sensor values'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Protocol translation on a gateway converts what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotgateways'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Protocol translation on a gateway converts what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A device protocol into another protocol the backend understands', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotgateways'
  AND q.question_title = 'Protocol translation on a gateway converts what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A device protocol into another protocol the backend understands'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Battery chemistry into voltage by itself', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotgateways'
  AND q.question_title = 'Protocol translation on a gateway converts what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Battery chemistry into voltage by itself'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'User names into sensor values', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotgateways'
  AND q.question_title = 'Protocol translation on a gateway converts what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'User names into sensor values'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why buffer messages on a gateway?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotgateways'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why buffer messages on a gateway?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The uplink may be slower or temporarily unavailable', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotgateways'
  AND q.question_title = 'Why buffer messages on a gateway?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The uplink may be slower or temporarily unavailable'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Buffers replace authentication', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotgateways'
  AND q.question_title = 'Why buffer messages on a gateway?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Buffers replace authentication'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Gateways cannot store data', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotgateways'
  AND q.question_title = 'Why buffer messages on a gateway?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Gateways cannot store data'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why buffer messages on a gateway?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotgateways'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why buffer messages on a gateway?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The uplink may be slower or temporarily unavailable', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotgateways'
  AND q.question_title = 'Why buffer messages on a gateway?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The uplink may be slower or temporarily unavailable'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Buffers replace authentication', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotgateways'
  AND q.question_title = 'Why buffer messages on a gateway?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Buffers replace authentication'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Gateways cannot store data', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotgateways'
  AND q.question_title = 'Why buffer messages on a gateway?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Gateways cannot store data'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Local rules on a gateway can act when what is unavailable?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotgateways'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Local rules on a gateway can act when what is unavailable?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The cloud service', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotgateways'
  AND q.question_title = 'Local rules on a gateway can act when what is unavailable?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The cloud service'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'All electrical power', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotgateways'
  AND q.question_title = 'Local rules on a gateway can act when what is unavailable?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'All electrical power'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The laws of physics', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotgateways'
  AND q.question_title = 'Local rules on a gateway can act when what is unavailable?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The laws of physics'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Local rules on a gateway can act when what is unavailable?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotgateways'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Local rules on a gateway can act when what is unavailable?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The cloud service', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotgateways'
  AND q.question_title = 'Local rules on a gateway can act when what is unavailable?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The cloud service'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'All electrical power', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotgateways'
  AND q.question_title = 'Local rules on a gateway can act when what is unavailable?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'All electrical power'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The laws of physics', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotgateways'
  AND q.question_title = 'Local rules on a gateway can act when what is unavailable?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The laws of physics'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why harden a gateway that bridges field devices to the internet?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotgateways'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why harden a gateway that bridges field devices to the internet?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It is a high-value path into the device network', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotgateways'
  AND q.question_title = 'Why harden a gateway that bridges field devices to the internet?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It is a high-value path into the device network'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Hardening increases radio duty cycle', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotgateways'
  AND q.question_title = 'Why harden a gateway that bridges field devices to the internet?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Hardening increases radio duty cycle'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Gateways cannot run firewalls', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotgateways'
  AND q.question_title = 'Why harden a gateway that bridges field devices to the internet?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Gateways cannot run firewalls'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why harden a gateway that bridges field devices to the internet?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotgateways'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why harden a gateway that bridges field devices to the internet?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It is a high-value path into the device network', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotgateways'
  AND q.question_title = 'Why harden a gateway that bridges field devices to the internet?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It is a high-value path into the device network'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Hardening increases radio duty cycle', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotgateways'
  AND q.question_title = 'Why harden a gateway that bridges field devices to the internet?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Hardening increases radio duty cycle'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Gateways cannot run firewalls', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotgateways'
  AND q.question_title = 'Why harden a gateway that bridges field devices to the internet?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Gateways cannot run firewalls'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Deep sleep reduces power by doing what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotpowermgmt'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Deep sleep reduces power by doing what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Shutting down most of the chip until a wake source fires', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotpowermgmt'
  AND q.question_title = 'Deep sleep reduces power by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Shutting down most of the chip until a wake source fires'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increasing the CPU clock', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotpowermgmt'
  AND q.question_title = 'Deep sleep reduces power by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increasing the CPU clock'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Keeping the radio transmitting continuously', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotpowermgmt'
  AND q.question_title = 'Deep sleep reduces power by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Keeping the radio transmitting continuously'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Deep sleep reduces power by doing what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotpowermgmt'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Deep sleep reduces power by doing what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Shutting down most of the chip until a wake source fires', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotpowermgmt'
  AND q.question_title = 'Deep sleep reduces power by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Shutting down most of the chip until a wake source fires'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increasing the CPU clock', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotpowermgmt'
  AND q.question_title = 'Deep sleep reduces power by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increasing the CPU clock'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Keeping the radio transmitting continuously', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotpowermgmt'
  AND q.question_title = 'Deep sleep reduces power by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Keeping the radio transmitting continuously'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why duty-cycle a radio?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotpowermgmt'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why duty-cycle a radio?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The radio uses significant current while transmitting or listening', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotpowermgmt'
  AND q.question_title = 'Why duty-cycle a radio?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The radio uses significant current while transmitting or listening'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Radios cannot be turned off', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotpowermgmt'
  AND q.question_title = 'Why duty-cycle a radio?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Radios cannot be turned off'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Duty cycling increases payload size', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotpowermgmt'
  AND q.question_title = 'Why duty-cycle a radio?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Duty cycling increases payload size'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why duty-cycle a radio?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotpowermgmt'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why duty-cycle a radio?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The radio uses significant current while transmitting or listening', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotpowermgmt'
  AND q.question_title = 'Why duty-cycle a radio?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The radio uses significant current while transmitting or listening'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Radios cannot be turned off', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotpowermgmt'
  AND q.question_title = 'Why duty-cycle a radio?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Radios cannot be turned off'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Duty cycling increases payload size', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotpowermgmt'
  AND q.question_title = 'Why duty-cycle a radio?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Duty cycling increases payload size'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A brownout detector helps when voltage does what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotpowermgmt'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A brownout detector helps when voltage does what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Falls below a safe operating level', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotpowermgmt'
  AND q.question_title = 'A brownout detector helps when voltage does what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Falls below a safe operating level'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Stays perfectly regulated forever', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotpowermgmt'
  AND q.question_title = 'A brownout detector helps when voltage does what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Stays perfectly regulated forever'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Is measured in lumens', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotpowermgmt'
  AND q.question_title = 'A brownout detector helps when voltage does what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Is measured in lumens'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A brownout detector helps when voltage does what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotpowermgmt'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A brownout detector helps when voltage does what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Falls below a safe operating level', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotpowermgmt'
  AND q.question_title = 'A brownout detector helps when voltage does what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Falls below a safe operating level'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Stays perfectly regulated forever', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotpowermgmt'
  AND q.question_title = 'A brownout detector helps when voltage does what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Stays perfectly regulated forever'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Is measured in lumens', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotpowermgmt'
  AND q.question_title = 'A brownout detector helps when voltage does what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Is measured in lumens'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why measure sleep current during prototyping?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotpowermgmt'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why measure sleep current during prototyping?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The battery life estimate depends on real sleep consumption', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotpowermgmt'
  AND q.question_title = 'Why measure sleep current during prototyping?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The battery life estimate depends on real sleep consumption'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Sleep current is unrelated to battery life', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotpowermgmt'
  AND q.question_title = 'Why measure sleep current during prototyping?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Sleep current is unrelated to battery life'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Prototypes cannot use batteries', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotpowermgmt'
  AND q.question_title = 'Why measure sleep current during prototyping?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Prototypes cannot use batteries'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why measure sleep current during prototyping?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotpowermgmt'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why measure sleep current during prototyping?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The battery life estimate depends on real sleep consumption', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotpowermgmt'
  AND q.question_title = 'Why measure sleep current during prototyping?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The battery life estimate depends on real sleep consumption'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Sleep current is unrelated to battery life', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotpowermgmt'
  AND q.question_title = 'Why measure sleep current during prototyping?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Sleep current is unrelated to battery life'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Prototypes cannot use batteries', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotpowermgmt'
  AND q.question_title = 'Why measure sleep current during prototyping?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Prototypes cannot use batteries'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Harvesting energy from light or vibration is useful when what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotpowermgmt'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Harvesting energy from light or vibration is useful when what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Replacing batteries is difficult or costly', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotpowermgmt'
  AND q.question_title = 'Harvesting energy from light or vibration is useful when what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Replacing batteries is difficult or costly'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The device needs a GPU', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotpowermgmt'
  AND q.question_title = 'Harvesting energy from light or vibration is useful when what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The device needs a GPU'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The sensor has no enclosure', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotpowermgmt'
  AND q.question_title = 'Harvesting energy from light or vibration is useful when what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The sensor has no enclosure'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Harvesting energy from light or vibration is useful when what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotpowermgmt'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Harvesting energy from light or vibration is useful when what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Replacing batteries is difficult or costly', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotpowermgmt'
  AND q.question_title = 'Harvesting energy from light or vibration is useful when what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Replacing batteries is difficult or costly'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The device needs a GPU', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotpowermgmt'
  AND q.question_title = 'Harvesting energy from light or vibration is useful when what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The device needs a GPU'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The sensor has no enclosure', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotpowermgmt'
  AND q.question_title = 'Harvesting energy from light or vibration is useful when what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The sensor has no enclosure'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An RTOS schedules what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'rtosembedded'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An RTOS schedules what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Tasks so time-critical work can run when needed', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'rtosembedded'
  AND q.question_title = 'An RTOS schedules what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Tasks so time-critical work can run when needed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only website CSS files', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'rtosembedded'
  AND q.question_title = 'An RTOS schedules what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only website CSS files'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The color of status LEDs only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'rtosembedded'
  AND q.question_title = 'An RTOS schedules what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The color of status LEDs only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An RTOS schedules what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'rtosembedded'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An RTOS schedules what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Tasks so time-critical work can run when needed', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'rtosembedded'
  AND q.question_title = 'An RTOS schedules what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Tasks so time-critical work can run when needed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only website CSS files', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'rtosembedded'
  AND q.question_title = 'An RTOS schedules what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only website CSS files'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The color of status LEDs only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'rtosembedded'
  AND q.question_title = 'An RTOS schedules what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The color of status LEDs only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A mutex is used to protect what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'rtosembedded'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A mutex is used to protect what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A shared resource from concurrent access', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'rtosembedded'
  AND q.question_title = 'A mutex is used to protect what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A shared resource from concurrent access'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The antenna from rain', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'rtosembedded'
  AND q.question_title = 'A mutex is used to protect what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The antenna from rain'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The dashboard title', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'rtosembedded'
  AND q.question_title = 'A mutex is used to protect what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The dashboard title'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A mutex is used to protect what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'rtosembedded'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A mutex is used to protect what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A shared resource from concurrent access', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'rtosembedded'
  AND q.question_title = 'A mutex is used to protect what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A shared resource from concurrent access'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The antenna from rain', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'rtosembedded'
  AND q.question_title = 'A mutex is used to protect what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The antenna from rain'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The dashboard title', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'rtosembedded'
  AND q.question_title = 'A mutex is used to protect what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The dashboard title'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why assign task priorities carefully?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'rtosembedded'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why assign task priorities carefully?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A low-priority task can miss deadlines if it never runs', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'rtosembedded'
  AND q.question_title = 'Why assign task priorities carefully?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A low-priority task can miss deadlines if it never runs'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Priorities change the supply voltage', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'rtosembedded'
  AND q.question_title = 'Why assign task priorities carefully?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Priorities change the supply voltage'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'RTOS tasks cannot be ordered', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'rtosembedded'
  AND q.question_title = 'Why assign task priorities carefully?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'RTOS tasks cannot be ordered'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why assign task priorities carefully?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'rtosembedded'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why assign task priorities carefully?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A low-priority task can miss deadlines if it never runs', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'rtosembedded'
  AND q.question_title = 'Why assign task priorities carefully?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A low-priority task can miss deadlines if it never runs'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Priorities change the supply voltage', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'rtosembedded'
  AND q.question_title = 'Why assign task priorities carefully?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Priorities change the supply voltage'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'RTOS tasks cannot be ordered', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'rtosembedded'
  AND q.question_title = 'Why assign task priorities carefully?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'RTOS tasks cannot be ordered'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A queue lets tasks do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'rtosembedded'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A queue lets tasks do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Pass data safely between tasks', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'rtosembedded'
  AND q.question_title = 'A queue lets tasks do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Pass data safely between tasks'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increase flash endurance', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'rtosembedded'
  AND q.question_title = 'A queue lets tasks do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increase flash endurance'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Replace the need for a clock', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'rtosembedded'
  AND q.question_title = 'A queue lets tasks do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Replace the need for a clock'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A queue lets tasks do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'rtosembedded'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A queue lets tasks do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Pass data safely between tasks', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'rtosembedded'
  AND q.question_title = 'A queue lets tasks do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Pass data safely between tasks'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increase flash endurance', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'rtosembedded'
  AND q.question_title = 'A queue lets tasks do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increase flash endurance'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Replace the need for a clock', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'rtosembedded'
  AND q.question_title = 'A queue lets tasks do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Replace the need for a clock'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Starvation happens when a task does what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'rtosembedded'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Starvation happens when a task does what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Waits indefinitely because other work always runs first', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'rtosembedded'
  AND q.question_title = 'Starvation happens when a task does what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Waits indefinitely because other work always runs first'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Finishes too quickly', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'rtosembedded'
  AND q.question_title = 'Starvation happens when a task does what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Finishes too quickly'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Uses too little RAM', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'rtosembedded'
  AND q.question_title = 'Starvation happens when a task does what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Uses too little RAM'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Starvation happens when a task does what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'rtosembedded'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Starvation happens when a task does what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Waits indefinitely because other work always runs first', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'rtosembedded'
  AND q.question_title = 'Starvation happens when a task does what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Waits indefinitely because other work always runs first'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Finishes too quickly', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'rtosembedded'
  AND q.question_title = 'Starvation happens when a task does what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Finishes too quickly'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Uses too little RAM', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'rtosembedded'
  AND q.question_title = 'Starvation happens when a task does what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Uses too little RAM'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'SCADA systems are used to do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'scadaiiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'SCADA systems are used to do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Supervise and control industrial processes', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'scadaiiot'
  AND q.question_title = 'SCADA systems are used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Supervise and control industrial processes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Edit consumer photos', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'scadaiiot'
  AND q.question_title = 'SCADA systems are used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Edit consumer photos'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Host multiplayer games', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'scadaiiot'
  AND q.question_title = 'SCADA systems are used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Host multiplayer games'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'SCADA systems are used to do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'scadaiiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'SCADA systems are used to do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Supervise and control industrial processes', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'scadaiiot'
  AND q.question_title = 'SCADA systems are used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Supervise and control industrial processes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Edit consumer photos', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'scadaiiot'
  AND q.question_title = 'SCADA systems are used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Edit consumer photos'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Host multiplayer games', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'scadaiiot'
  AND q.question_title = 'SCADA systems are used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Host multiplayer games'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An HMI presents what to operators?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'scadaiiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An HMI presents what to operators?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Process status, alarms, and controls', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'scadaiiot'
  AND q.question_title = 'An HMI presents what to operators?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Process status, alarms, and controls'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only compiler errors', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'scadaiiot'
  AND q.question_title = 'An HMI presents what to operators?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only compiler errors'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The PCB netlist', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'scadaiiot'
  AND q.question_title = 'An HMI presents what to operators?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The PCB netlist'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An HMI presents what to operators?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'scadaiiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An HMI presents what to operators?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Process status, alarms, and controls', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'scadaiiot'
  AND q.question_title = 'An HMI presents what to operators?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Process status, alarms, and controls'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only compiler errors', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'scadaiiot'
  AND q.question_title = 'An HMI presents what to operators?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only compiler errors'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The PCB netlist', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'scadaiiot'
  AND q.question_title = 'An HMI presents what to operators?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The PCB netlist'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why timestamp industrial telemetry?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'scadaiiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why timestamp industrial telemetry?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Events and trends must be ordered and correlated', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'scadaiiot'
  AND q.question_title = 'Why timestamp industrial telemetry?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Events and trends must be ordered and correlated'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Timestamps increase motor torque', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'scadaiiot'
  AND q.question_title = 'Why timestamp industrial telemetry?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Timestamps increase motor torque'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'SCADA cannot store times', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'scadaiiot'
  AND q.question_title = 'Why timestamp industrial telemetry?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'SCADA cannot store times'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why timestamp industrial telemetry?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'scadaiiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why timestamp industrial telemetry?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Events and trends must be ordered and correlated', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'scadaiiot'
  AND q.question_title = 'Why timestamp industrial telemetry?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Events and trends must be ordered and correlated'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Timestamps increase motor torque', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'scadaiiot'
  AND q.question_title = 'Why timestamp industrial telemetry?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Timestamps increase motor torque'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'SCADA cannot store times', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'scadaiiot'
  AND q.question_title = 'Why timestamp industrial telemetry?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'SCADA cannot store times'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Alarms in SCADA notify operators of what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'scadaiiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Alarms in SCADA notify operators of what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Conditions that need attention', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'scadaiiot'
  AND q.question_title = 'Alarms in SCADA notify operators of what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Conditions that need attention'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Successful screensaver activation', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'scadaiiot'
  AND q.question_title = 'Alarms in SCADA notify operators of what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Successful screensaver activation'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A change in office wallpaper', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'scadaiiot'
  AND q.question_title = 'Alarms in SCADA notify operators of what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A change in office wallpaper'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Alarms in SCADA notify operators of what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'scadaiiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Alarms in SCADA notify operators of what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Conditions that need attention', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'scadaiiot'
  AND q.question_title = 'Alarms in SCADA notify operators of what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Conditions that need attention'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Successful screensaver activation', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'scadaiiot'
  AND q.question_title = 'Alarms in SCADA notify operators of what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Successful screensaver activation'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A change in office wallpaper', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'scadaiiot'
  AND q.question_title = 'Alarms in SCADA notify operators of what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A change in office wallpaper'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why restrict who can send control commands?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'scadaiiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why restrict who can send control commands?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unauthorized writes can disrupt a physical process', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'scadaiiot'
  AND q.question_title = 'Why restrict who can send control commands?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unauthorized writes can disrupt a physical process'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Controls work only without authentication', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'scadaiiot'
  AND q.question_title = 'Why restrict who can send control commands?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Controls work only without authentication'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'SCADA cannot log users', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'scadaiiot'
  AND q.question_title = 'Why restrict who can send control commands?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'SCADA cannot log users'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why restrict who can send control commands?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'scadaiiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why restrict who can send control commands?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unauthorized writes can disrupt a physical process', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'scadaiiot'
  AND q.question_title = 'Why restrict who can send control commands?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unauthorized writes can disrupt a physical process'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Controls work only without authentication', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'scadaiiot'
  AND q.question_title = 'Why restrict who can send control commands?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Controls work only without authentication'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'SCADA cannot log users', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'scadaiiot'
  AND q.question_title = 'Why restrict who can send control commands?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'SCADA cannot log users'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A soil moisture sensor helps decide what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'smartagriculture'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A soil moisture sensor helps decide what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'When and how much to irrigate', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'smartagriculture'
  AND q.question_title = 'A soil moisture sensor helps decide what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'When and how much to irrigate'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The tractor paint color', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'smartagriculture'
  AND q.question_title = 'A soil moisture sensor helps decide what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The tractor paint color'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The farm''s tax rate', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'smartagriculture'
  AND q.question_title = 'A soil moisture sensor helps decide what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The farm''s tax rate'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A soil moisture sensor helps decide what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'smartagriculture'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A soil moisture sensor helps decide what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'When and how much to irrigate', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'smartagriculture'
  AND q.question_title = 'A soil moisture sensor helps decide what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'When and how much to irrigate'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The tractor paint color', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'smartagriculture'
  AND q.question_title = 'A soil moisture sensor helps decide what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The tractor paint color'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The farm''s tax rate', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'smartagriculture'
  AND q.question_title = 'A soil moisture sensor helps decide what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The farm''s tax rate'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why log weather data with irrigation events?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'smartagriculture'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why log weather data with irrigation events?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Rain and temperature change how much water the crop needs', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'smartagriculture'
  AND q.question_title = 'Why log weather data with irrigation events?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Rain and temperature change how much water the crop needs'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Weather logs replace soil sensors', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'smartagriculture'
  AND q.question_title = 'Why log weather data with irrigation events?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Weather logs replace soil sensors'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Irrigation cannot be scheduled', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'smartagriculture'
  AND q.question_title = 'Why log weather data with irrigation events?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Irrigation cannot be scheduled'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why log weather data with irrigation events?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'smartagriculture'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why log weather data with irrigation events?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Rain and temperature change how much water the crop needs', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'smartagriculture'
  AND q.question_title = 'Why log weather data with irrigation events?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Rain and temperature change how much water the crop needs'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Weather logs replace soil sensors', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'smartagriculture'
  AND q.question_title = 'Why log weather data with irrigation events?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Weather logs replace soil sensors'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Irrigation cannot be scheduled', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'smartagriculture'
  AND q.question_title = 'Why log weather data with irrigation events?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Irrigation cannot be scheduled'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'LoRa or similar radios help farm sensors because fields are often what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'smartagriculture'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'LoRa or similar radios help farm sensors because fields are often what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Large, with limited Wi-Fi coverage', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'smartagriculture'
  AND q.question_title = 'LoRa or similar radios help farm sensors because fields are often what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Large, with limited Wi-Fi coverage'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Inside a single equipment rack', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'smartagriculture'
  AND q.question_title = 'LoRa or similar radios help farm sensors because fields are often what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Inside a single equipment rack'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Already fully wired with Ethernet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'smartagriculture'
  AND q.question_title = 'LoRa or similar radios help farm sensors because fields are often what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Already fully wired with Ethernet'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'LoRa or similar radios help farm sensors because fields are often what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'smartagriculture'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'LoRa or similar radios help farm sensors because fields are often what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Large, with limited Wi-Fi coverage', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'smartagriculture'
  AND q.question_title = 'LoRa or similar radios help farm sensors because fields are often what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Large, with limited Wi-Fi coverage'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Inside a single equipment rack', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'smartagriculture'
  AND q.question_title = 'LoRa or similar radios help farm sensors because fields are often what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Inside a single equipment rack'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Already fully wired with Ethernet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'smartagriculture'
  AND q.question_title = 'LoRa or similar radios help farm sensors because fields are often what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Already fully wired with Ethernet'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A greenhouse controller may adjust what automatically?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'smartagriculture'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A greenhouse controller may adjust what automatically?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Ventilation, irrigation, or lighting', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'smartagriculture'
  AND q.question_title = 'A greenhouse controller may adjust what automatically?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Ventilation, irrigation, or lighting'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The seed catalog ISBN', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'smartagriculture'
  AND q.question_title = 'A greenhouse controller may adjust what automatically?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The seed catalog ISBN'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The farm''s public website theme', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'smartagriculture'
  AND q.question_title = 'A greenhouse controller may adjust what automatically?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The farm''s public website theme'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A greenhouse controller may adjust what automatically?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'smartagriculture'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A greenhouse controller may adjust what automatically?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Ventilation, irrigation, or lighting', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'smartagriculture'
  AND q.question_title = 'A greenhouse controller may adjust what automatically?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Ventilation, irrigation, or lighting'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The seed catalog ISBN', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'smartagriculture'
  AND q.question_title = 'A greenhouse controller may adjust what automatically?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The seed catalog ISBN'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The farm''s public website theme', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'smartagriculture'
  AND q.question_title = 'A greenhouse controller may adjust what automatically?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The farm''s public website theme'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why protect outdoor sensor nodes from water and dust?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'smartagriculture'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why protect outdoor sensor nodes from water and dust?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Weather exposure can short or foul the electronics', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'smartagriculture'
  AND q.question_title = 'Why protect outdoor sensor nodes from water and dust?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Weather exposure can short or foul the electronics'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Dust increases radio range', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'smartagriculture'
  AND q.question_title = 'Why protect outdoor sensor nodes from water and dust?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Dust increases radio range'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Outdoor nodes cannot use batteries', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'smartagriculture'
  AND q.question_title = 'Why protect outdoor sensor nodes from water and dust?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Outdoor nodes cannot use batteries'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why protect outdoor sensor nodes from water and dust?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'smartagriculture'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why protect outdoor sensor nodes from water and dust?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Weather exposure can short or foul the electronics', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'smartagriculture'
  AND q.question_title = 'Why protect outdoor sensor nodes from water and dust?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Weather exposure can short or foul the electronics'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Dust increases radio range', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'smartagriculture'
  AND q.question_title = 'Why protect outdoor sensor nodes from water and dust?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Dust increases radio range'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Outdoor nodes cannot use batteries', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'smartagriculture'
  AND q.question_title = 'Why protect outdoor sensor nodes from water and dust?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Outdoor nodes cannot use batteries'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A wearable heart-rate sensor typically measures what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'wearableiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A wearable heart-rate sensor typically measures what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Pulse-related optical or electrical signals', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'wearableiot'
  AND q.question_title = 'A wearable heart-rate sensor typically measures what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Pulse-related optical or electrical signals'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The wearer''s shoe size', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'wearableiot'
  AND q.question_title = 'A wearable heart-rate sensor typically measures what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The wearer''s shoe size'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Nearby Wi-Fi passwords', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'wearableiot'
  AND q.question_title = 'A wearable heart-rate sensor typically measures what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Nearby Wi-Fi passwords'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A wearable heart-rate sensor typically measures what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'wearableiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A wearable heart-rate sensor typically measures what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Pulse-related optical or electrical signals', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'wearableiot'
  AND q.question_title = 'A wearable heart-rate sensor typically measures what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Pulse-related optical or electrical signals'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The wearer''s shoe size', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'wearableiot'
  AND q.question_title = 'A wearable heart-rate sensor typically measures what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The wearer''s shoe size'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Nearby Wi-Fi passwords', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'wearableiot'
  AND q.question_title = 'A wearable heart-rate sensor typically measures what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Nearby Wi-Fi passwords'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why is low power critical on wearables?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'wearableiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why is low power critical on wearables?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The battery is small and users expect days of use', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'wearableiot'
  AND q.question_title = 'Why is low power critical on wearables?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The battery is small and users expect days of use'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Wearables cannot use batteries', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'wearableiot'
  AND q.question_title = 'Why is low power critical on wearables?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Wearables cannot use batteries'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Low power increases radio transmit power', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'wearableiot'
  AND q.question_title = 'Why is low power critical on wearables?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Low power increases radio transmit power'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why is low power critical on wearables?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'wearableiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why is low power critical on wearables?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The battery is small and users expect days of use', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'wearableiot'
  AND q.question_title = 'Why is low power critical on wearables?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The battery is small and users expect days of use'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Wearables cannot use batteries', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'wearableiot'
  AND q.question_title = 'Why is low power critical on wearables?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Wearables cannot use batteries'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Low power increases radio transmit power', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'wearableiot'
  AND q.question_title = 'Why is low power critical on wearables?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Low power increases radio transmit power'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'BLE is common on wearables because phones can do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'wearableiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'BLE is common on wearables because phones can do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Connect as a central device and sync data', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'wearableiot'
  AND q.question_title = 'BLE is common on wearables because phones can do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Connect as a central device and sync data'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Replace the wearable battery', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'wearableiot'
  AND q.question_title = 'BLE is common on wearables because phones can do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Replace the wearable battery'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Solder the sensor', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'wearableiot'
  AND q.question_title = 'BLE is common on wearables because phones can do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Solder the sensor'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'BLE is common on wearables because phones can do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'wearableiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'BLE is common on wearables because phones can do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Connect as a central device and sync data', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'wearableiot'
  AND q.question_title = 'BLE is common on wearables because phones can do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Connect as a central device and sync data'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Replace the wearable battery', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'wearableiot'
  AND q.question_title = 'BLE is common on wearables because phones can do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Replace the wearable battery'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Solder the sensor', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'wearableiot'
  AND q.question_title = 'BLE is common on wearables because phones can do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Solder the sensor'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why encrypt health telemetry in transit?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'wearableiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why encrypt health telemetry in transit?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Health data is sensitive personal information', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'wearableiot'
  AND q.question_title = 'Why encrypt health telemetry in transit?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Health data is sensitive personal information'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Encryption increases step-count accuracy', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'wearableiot'
  AND q.question_title = 'Why encrypt health telemetry in transit?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Encryption increases step-count accuracy'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'BLE cannot carry encrypted payloads', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'wearableiot'
  AND q.question_title = 'Why encrypt health telemetry in transit?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'BLE cannot carry encrypted payloads'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why encrypt health telemetry in transit?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'wearableiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why encrypt health telemetry in transit?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Health data is sensitive personal information', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'wearableiot'
  AND q.question_title = 'Why encrypt health telemetry in transit?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Health data is sensitive personal information'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Encryption increases step-count accuracy', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'wearableiot'
  AND q.question_title = 'Why encrypt health telemetry in transit?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Encryption increases step-count accuracy'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'BLE cannot carry encrypted payloads', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'wearableiot'
  AND q.question_title = 'Why encrypt health telemetry in transit?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'BLE cannot carry encrypted payloads'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Motion sensors on a wearable can detect what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'wearableiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Motion sensors on a wearable can detect what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Steps, gestures, or falls, depending on the design', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'wearableiot'
  AND q.question_title = 'Motion sensors on a wearable can detect what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Steps, gestures, or falls, depending on the design'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The phone''s IMEI', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'wearableiot'
  AND q.question_title = 'Motion sensors on a wearable can detect what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The phone''s IMEI'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The fabric dye lot only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'wearableiot'
  AND q.question_title = 'Motion sensors on a wearable can detect what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The fabric dye lot only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Motion sensors on a wearable can detect what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'wearableiot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Motion sensors on a wearable can detect what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Steps, gestures, or falls, depending on the design', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'wearableiot'
  AND q.question_title = 'Motion sensors on a wearable can detect what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Steps, gestures, or falls, depending on the design'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The phone''s IMEI', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'wearableiot'
  AND q.question_title = 'Motion sensors on a wearable can detect what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The phone''s IMEI'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The fabric dye lot only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'wearableiot'
  AND q.question_title = 'Motion sensors on a wearable can detect what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The fabric dye lot only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An IoT cloud platform typically stores what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotcloudplatforms'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An IoT cloud platform typically stores what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Device telemetry, metadata, and sometimes commands', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotcloudplatforms'
  AND q.question_title = 'An IoT cloud platform typically stores what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Device telemetry, metadata, and sometimes commands'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the PCB artwork', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotcloudplatforms'
  AND q.question_title = 'An IoT cloud platform typically stores what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the PCB artwork'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The microcontroller datasheet PDF only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotcloudplatforms'
  AND q.question_title = 'An IoT cloud platform typically stores what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The microcontroller datasheet PDF only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An IoT cloud platform typically stores what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotcloudplatforms'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An IoT cloud platform typically stores what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Device telemetry, metadata, and sometimes commands', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotcloudplatforms'
  AND q.question_title = 'An IoT cloud platform typically stores what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Device telemetry, metadata, and sometimes commands'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the PCB artwork', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotcloudplatforms'
  AND q.question_title = 'An IoT cloud platform typically stores what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the PCB artwork'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The microcontroller datasheet PDF only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotcloudplatforms'
  AND q.question_title = 'An IoT cloud platform typically stores what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The microcontroller datasheet PDF only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Device shadows or twins in the cloud hold what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotcloudplatforms'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Device shadows or twins in the cloud hold what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The last reported and desired device state', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotcloudplatforms'
  AND q.question_title = 'Device shadows or twins in the cloud hold what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The last reported and desired device state'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The physical enclosure screws', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotcloudplatforms'
  AND q.question_title = 'Device shadows or twins in the cloud hold what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The physical enclosure screws'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The radio antenna length', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotcloudplatforms'
  AND q.question_title = 'Device shadows or twins in the cloud hold what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The radio antenna length'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Device shadows or twins in the cloud hold what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotcloudplatforms'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Device shadows or twins in the cloud hold what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The last reported and desired device state', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotcloudplatforms'
  AND q.question_title = 'Device shadows or twins in the cloud hold what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The last reported and desired device state'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The physical enclosure screws', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotcloudplatforms'
  AND q.question_title = 'Device shadows or twins in the cloud hold what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The physical enclosure screws'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The radio antenna length', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotcloudplatforms'
  AND q.question_title = 'Device shadows or twins in the cloud hold what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The radio antenna length'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why use device certificates when connecting to a cloud IoT hub?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotcloudplatforms'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why use device certificates when connecting to a cloud IoT hub?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The hub can authenticate each device', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotcloudplatforms'
  AND q.question_title = 'Why use device certificates when connecting to a cloud IoT hub?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The hub can authenticate each device'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Certificates increase sensor sample rate', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotcloudplatforms'
  AND q.question_title = 'Why use device certificates when connecting to a cloud IoT hub?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Certificates increase sensor sample rate'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Hubs cannot use TLS', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotcloudplatforms'
  AND q.question_title = 'Why use device certificates when connecting to a cloud IoT hub?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Hubs cannot use TLS'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why use device certificates when connecting to a cloud IoT hub?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotcloudplatforms'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why use device certificates when connecting to a cloud IoT hub?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The hub can authenticate each device', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotcloudplatforms'
  AND q.question_title = 'Why use device certificates when connecting to a cloud IoT hub?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The hub can authenticate each device'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Certificates increase sensor sample rate', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotcloudplatforms'
  AND q.question_title = 'Why use device certificates when connecting to a cloud IoT hub?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Certificates increase sensor sample rate'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Hubs cannot use TLS', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotcloudplatforms'
  AND q.question_title = 'Why use device certificates when connecting to a cloud IoT hub?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Hubs cannot use TLS'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Rules engines in IoT clouds can do what with incoming messages?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotcloudplatforms'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Rules engines in IoT clouds can do what with incoming messages?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Route, filter, or trigger actions', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotcloudplatforms'
  AND q.question_title = 'Rules engines in IoT clouds can do what with incoming messages?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Route, filter, or trigger actions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Solder a new sensor', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotcloudplatforms'
  AND q.question_title = 'Rules engines in IoT clouds can do what with incoming messages?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Solder a new sensor'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Rewrite the bootloader automatically', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotcloudplatforms'
  AND q.question_title = 'Rules engines in IoT clouds can do what with incoming messages?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Rewrite the bootloader automatically'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Rules engines in IoT clouds can do what with incoming messages?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotcloudplatforms'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Rules engines in IoT clouds can do what with incoming messages?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Route, filter, or trigger actions', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotcloudplatforms'
  AND q.question_title = 'Rules engines in IoT clouds can do what with incoming messages?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Route, filter, or trigger actions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Solder a new sensor', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotcloudplatforms'
  AND q.question_title = 'Rules engines in IoT clouds can do what with incoming messages?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Solder a new sensor'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Rewrite the bootloader automatically', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotcloudplatforms'
  AND q.question_title = 'Rules engines in IoT clouds can do what with incoming messages?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Rewrite the bootloader automatically'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why set retention limits on high-volume telemetry?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotcloudplatforms'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why set retention limits on high-volume telemetry?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unbounded storage grows cost and can hide useful recent data', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotcloudplatforms'
  AND q.question_title = 'Why set retention limits on high-volume telemetry?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unbounded storage grows cost and can hide useful recent data'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Retention limits increase sample noise', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotcloudplatforms'
  AND q.question_title = 'Why set retention limits on high-volume telemetry?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Retention limits increase sample noise'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Clouds cannot delete old rows', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotcloudplatforms'
  AND q.question_title = 'Why set retention limits on high-volume telemetry?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Clouds cannot delete old rows'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why set retention limits on high-volume telemetry?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotcloudplatforms'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why set retention limits on high-volume telemetry?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unbounded storage grows cost and can hide useful recent data', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotcloudplatforms'
  AND q.question_title = 'Why set retention limits on high-volume telemetry?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unbounded storage grows cost and can hide useful recent data'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Retention limits increase sample noise', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotcloudplatforms'
  AND q.question_title = 'Why set retention limits on high-volume telemetry?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Retention limits increase sample noise'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Clouds cannot delete old rows', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotcloudplatforms'
  AND q.question_title = 'Why set retention limits on high-volume telemetry?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Clouds cannot delete old rows'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Time-series data is organized primarily by what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iottimeseries'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Time-series data is organized primarily by what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Timestamps', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iottimeseries'
  AND q.question_title = 'Time-series data is organized primarily by what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Timestamps'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'File extensions', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iottimeseries'
  AND q.question_title = 'Time-series data is organized primarily by what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'File extensions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'MAC address vendor names', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iottimeseries'
  AND q.question_title = 'Time-series data is organized primarily by what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'MAC address vendor names'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Time-series data is organized primarily by what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iottimeseries'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Time-series data is organized primarily by what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Timestamps', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iottimeseries'
  AND q.question_title = 'Time-series data is organized primarily by what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Timestamps'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'File extensions', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iottimeseries'
  AND q.question_title = 'Time-series data is organized primarily by what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'File extensions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'MAC address vendor names', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iottimeseries'
  AND q.question_title = 'Time-series data is organized primarily by what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'MAC address vendor names'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Downsampling high-rate sensor data does what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iottimeseries'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Downsampling high-rate sensor data does what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Keeps a coarser summary of the original stream', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iottimeseries'
  AND q.question_title = 'Downsampling high-rate sensor data does what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Keeps a coarser summary of the original stream'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increases the sample rate', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iottimeseries'
  AND q.question_title = 'Downsampling high-rate sensor data does what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increases the sample rate'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Removes timestamps', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iottimeseries'
  AND q.question_title = 'Downsampling high-rate sensor data does what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Removes timestamps'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Downsampling high-rate sensor data does what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iottimeseries'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Downsampling high-rate sensor data does what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Keeps a coarser summary of the original stream', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iottimeseries'
  AND q.question_title = 'Downsampling high-rate sensor data does what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Keeps a coarser summary of the original stream'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increases the sample rate', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iottimeseries'
  AND q.question_title = 'Downsampling high-rate sensor data does what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increases the sample rate'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Removes timestamps', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iottimeseries'
  AND q.question_title = 'Downsampling high-rate sensor data does what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Removes timestamps'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why store timestamps in UTC?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iottimeseries'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why store timestamps in UTC?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Devices and dashboards can compare times across time zones', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iottimeseries'
  AND q.question_title = 'Why store timestamps in UTC?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Devices and dashboards can compare times across time zones'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'UTC increases ADC resolution', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iottimeseries'
  AND q.question_title = 'Why store timestamps in UTC?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'UTC increases ADC resolution'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Local time cannot be displayed later', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iottimeseries'
  AND q.question_title = 'Why store timestamps in UTC?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Local time cannot be displayed later'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why store timestamps in UTC?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iottimeseries'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why store timestamps in UTC?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Devices and dashboards can compare times across time zones', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iottimeseries'
  AND q.question_title = 'Why store timestamps in UTC?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Devices and dashboards can compare times across time zones'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'UTC increases ADC resolution', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iottimeseries'
  AND q.question_title = 'Why store timestamps in UTC?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'UTC increases ADC resolution'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Local time cannot be displayed later', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iottimeseries'
  AND q.question_title = 'Why store timestamps in UTC?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Local time cannot be displayed later'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A gap in a time series often means what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iottimeseries'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A gap in a time series often means what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Samples were missing because of sleep, loss, or an outage', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iottimeseries'
  AND q.question_title = 'A gap in a time series often means what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Samples were missing because of sleep, loss, or an outage'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The sensor became more accurate', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iottimeseries'
  AND q.question_title = 'A gap in a time series often means what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The sensor became more accurate'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The dashboard theme changed', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iottimeseries'
  AND q.question_title = 'A gap in a time series often means what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The dashboard theme changed'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A gap in a time series often means what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iottimeseries'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A gap in a time series often means what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Samples were missing because of sleep, loss, or an outage', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iottimeseries'
  AND q.question_title = 'A gap in a time series often means what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Samples were missing because of sleep, loss, or an outage'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The sensor became more accurate', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iottimeseries'
  AND q.question_title = 'A gap in a time series often means what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The sensor became more accurate'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The dashboard theme changed', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iottimeseries'
  AND q.question_title = 'A gap in a time series often means what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The dashboard theme changed'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Aggregating by minute or hour helps dashboards do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iottimeseries'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Aggregating by minute or hour helps dashboards do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Show trends without plotting every raw sample', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iottimeseries'
  AND q.question_title = 'Aggregating by minute or hour helps dashboards do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Show trends without plotting every raw sample'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Delete the original units', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iottimeseries'
  AND q.question_title = 'Aggregating by minute or hour helps dashboards do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Delete the original units'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disable alerting', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iottimeseries'
  AND q.question_title = 'Aggregating by minute or hour helps dashboards do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disable alerting'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Aggregating by minute or hour helps dashboards do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iottimeseries'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Aggregating by minute or hour helps dashboards do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Show trends without plotting every raw sample', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iottimeseries'
  AND q.question_title = 'Aggregating by minute or hour helps dashboards do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Show trends without plotting every raw sample'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Delete the original units', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iottimeseries'
  AND q.question_title = 'Aggregating by minute or hour helps dashboards do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Delete the original units'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disable alerting', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iottimeseries'
  AND q.question_title = 'Aggregating by minute or hour helps dashboards do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disable alerting'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A breadboard is used to do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotprototyping'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A breadboard is used to do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Connect components without soldering during experiments', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotprototyping'
  AND q.question_title = 'A breadboard is used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Connect components without soldering during experiments'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Bake firmware images', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotprototyping'
  AND q.question_title = 'A breadboard is used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Bake firmware images'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Measure RF spectrum only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotprototyping'
  AND q.question_title = 'A breadboard is used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Measure RF spectrum only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A breadboard is used to do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotprototyping'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A breadboard is used to do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Connect components without soldering during experiments', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotprototyping'
  AND q.question_title = 'A breadboard is used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Connect components without soldering during experiments'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Bake firmware images', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotprototyping'
  AND q.question_title = 'A breadboard is used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Bake firmware images'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Measure RF spectrum only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotprototyping'
  AND q.question_title = 'A breadboard is used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Measure RF spectrum only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why start a prototype with a known-good example sketch?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotprototyping'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why start a prototype with a known-good example sketch?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It confirms the board, cable, and toolchain work', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotprototyping'
  AND q.question_title = 'Why start a prototype with a known-good example sketch?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It confirms the board, cable, and toolchain work'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Examples cannot run on real hardware', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotprototyping'
  AND q.question_title = 'Why start a prototype with a known-good example sketch?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Examples cannot run on real hardware'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Known-good sketches disable serial logs', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotprototyping'
  AND q.question_title = 'Why start a prototype with a known-good example sketch?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Known-good sketches disable serial logs'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why start a prototype with a known-good example sketch?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotprototyping'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why start a prototype with a known-good example sketch?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It confirms the board, cable, and toolchain work', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotprototyping'
  AND q.question_title = 'Why start a prototype with a known-good example sketch?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It confirms the board, cable, and toolchain work'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Examples cannot run on real hardware', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotprototyping'
  AND q.question_title = 'Why start a prototype with a known-good example sketch?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Examples cannot run on real hardware'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Known-good sketches disable serial logs', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotprototyping'
  AND q.question_title = 'Why start a prototype with a known-good example sketch?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Known-good sketches disable serial logs'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Measuring current during a prototype helps what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotprototyping'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Measuring current during a prototype helps what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Estimate battery life and catch unexpected loads', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotprototyping'
  AND q.question_title = 'Measuring current during a prototype helps what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Estimate battery life and catch unexpected loads'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increase GPIO count', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotprototyping'
  AND q.question_title = 'Measuring current during a prototype helps what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increase GPIO count'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Assign a public DNS name', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotprototyping'
  AND q.question_title = 'Measuring current during a prototype helps what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Assign a public DNS name'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Measuring current during a prototype helps what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotprototyping'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Measuring current during a prototype helps what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Estimate battery life and catch unexpected loads', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotprototyping'
  AND q.question_title = 'Measuring current during a prototype helps what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Estimate battery life and catch unexpected loads'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increase GPIO count', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotprototyping'
  AND q.question_title = 'Measuring current during a prototype helps what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increase GPIO count'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Assign a public DNS name', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotprototyping'
  AND q.question_title = 'Measuring current during a prototype helps what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Assign a public DNS name'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why document pin connections?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotprototyping'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why document pin connections?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The wiring can be rebuilt and reviewed later', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotprototyping'
  AND q.question_title = 'Why document pin connections?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The wiring can be rebuilt and reviewed later'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Documentation changes the pin voltage', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotprototyping'
  AND q.question_title = 'Why document pin connections?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Documentation changes the pin voltage'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Pins cannot be numbered', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotprototyping'
  AND q.question_title = 'Why document pin connections?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Pins cannot be numbered'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why document pin connections?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotprototyping'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why document pin connections?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The wiring can be rebuilt and reviewed later', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotprototyping'
  AND q.question_title = 'Why document pin connections?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The wiring can be rebuilt and reviewed later'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Documentation changes the pin voltage', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotprototyping'
  AND q.question_title = 'Why document pin connections?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Documentation changes the pin voltage'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Pins cannot be numbered', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotprototyping'
  AND q.question_title = 'Why document pin connections?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Pins cannot be numbered'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A logic analyzer is useful to inspect what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotprototyping'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A logic analyzer is useful to inspect what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Digital timing on buses such as I2C, SPI, or UART', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotprototyping'
  AND q.question_title = 'A logic analyzer is useful to inspect what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Digital timing on buses such as I2C, SPI, or UART'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The enclosure plastic type', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotprototyping'
  AND q.question_title = 'A logic analyzer is useful to inspect what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The enclosure plastic type'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The cloud invoice total', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotprototyping'
  AND q.question_title = 'A logic analyzer is useful to inspect what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The cloud invoice total'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A logic analyzer is useful to inspect what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'iot'
WHERE co.course_name = 'iotprototyping'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A logic analyzer is useful to inspect what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Digital timing on buses such as I2C, SPI, or UART', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotprototyping'
  AND q.question_title = 'A logic analyzer is useful to inspect what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Digital timing on buses such as I2C, SPI, or UART'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The enclosure plastic type', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotprototyping'
  AND q.question_title = 'A logic analyzer is useful to inspect what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The enclosure plastic type'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The cloud invoice total', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'iotprototyping'
  AND q.question_title = 'A logic analyzer is useful to inspect what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The cloud invoice total'
);

UPDATE course
SET trending = 1
WHERE course_name IN ('arduinobasics', 'esp32development', 'raspberrypiiot', 'mqttmessaging', 'embeddedciot', 'noderedflows', 'lorawannetworks');

UPDATE course
SET trending = 0
WHERE course_name IN ('iotsensors', 'homeautomation', 'industrialiot', 'iotdevicesecurity', 'edgecomputingiot', 'zigbeethread', 'bleiot', 'micropythonboards', 'gpioserialbuses', 'sensorcalibration', 'iotdashboards', 'digitaltwins', 'coapprotocol', 'iotfirmwareota', 'iotgateways', 'iotpowermgmt', 'rtosembedded', 'scadaiiot', 'smartagriculture', 'wearableiot', 'iotcloudplatforms', 'iottimeseries', 'iotprototyping');

UPDATE category
SET trending = 0
WHERE category_name = 'iot';

