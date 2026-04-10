-- 添加服务时间和时长字段到service_order表
ALTER TABLE service_order 
ADD COLUMN service_time DATETIME COMMENT '服务开始时间',
ADD COLUMN duration FLOAT COMMENT '服务时长(小时)'; 