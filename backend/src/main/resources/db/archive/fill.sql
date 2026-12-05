SET @db = DATABASE();
SET @c = (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = @db AND TABLE_NAME = 'TD_AR_FILL_TPL' AND COLUMN_NAME = 'DOC_ID');
SET @sql = IF(@c = 0, 'ALTER TABLE TD_AR_FILL_TPL ADD COLUMN DOC_ID BIGINT DEFAULT NULL', 'SELECT 1');
PREPARE s FROM @sql;
EXECUTE s;
DEALLOCATE PREPARE s;
SET @c = (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = @db AND TABLE_NAME = 'TD_AR_FILL_TPL' AND COLUMN_NAME = 'VER_NO');
SET @sql = IF(@c = 0, 'ALTER TABLE TD_AR_FILL_TPL ADD COLUMN VER_NO INT NOT NULL DEFAULT 1', 'SELECT 1');
PREPARE s FROM @sql;
EXECUTE s;
DEALLOCATE PREPARE s;
SET @c = (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = @db AND TABLE_NAME = 'TD_AR_FILL_TPL' AND COLUMN_NAME = 'CURRENT_FLAG');
SET @sql = IF(@c = 0, 'ALTER TABLE TD_AR_FILL_TPL ADD COLUMN CURRENT_FLAG TINYINT NOT NULL DEFAULT 1', 'SELECT 1');
PREPARE s FROM @sql;
EXECUTE s;
DEALLOCATE PREPARE s;

INSERT IGNORE INTO TD_AR_FILL_TPL
(TPL_CODE, DWG_NO, NAME, MATERIAL, STANDARD, IMAGE_KIND, IMAGE_BODY, ANCHORS_JSON, COLS_JSON, STATUS, OPERATOR, UPDATED_AT)
VALUES
('W1713.1', 'W1713.1', '双头螺柱', '2Cr12NiMo1W1V-5', '上汽公司标准 W1713.1',
 'res', 'fill/w1713.wmf',
 '[{"code":"d1","nx":7.0,"ny":33.4,"axis":"v"},{"code":"d2","nx":10.9,"ny":33.4,"axis":"v"},{"code":"d4","nx":14.3,"ny":33.4,"axis":"v"},{"code":"d6","nx":33.4,"ny":38.6,"axis":"v"},{"code":"d3","nx":49.4,"ny":29.5,"axis":"v"},{"code":"d5","nx":84.7,"ny":33.5,"axis":"v"},{"code":"d1","nx":88.3,"ny":33.2,"axis":"v"},{"code":"C","nx":17.7,"ny":54.7,"axis":"h"},{"code":"l3","nx":21.9,"ny":61.5,"axis":"h"},{"code":"l4","nx":21.9,"ny":68.4,"axis":"h"},{"code":"l1","nx":22.2,"ny":75.6,"axis":"h"},{"code":"l2","nx":33.9,"ny":75.6,"axis":"h"},{"code":"l5","nx":82.1,"ny":56.0,"axis":"h"},{"code":"l6","nx":80.1,"ny":64.6,"axis":"h"},{"code":"l7","nx":74.8,"ny":69.7,"axis":"h"},{"code":"L","nx":54.3,"ny":80.2,"axis":"h"}]',
 '["d1","d2","d3","d4","d5","d6","l1","l2","l3","l4","l5","l6","l7","C","L"]',
 '待复核', '李技术', '2026-11-24 10:00');

INSERT IGNORE INTO TD_AR_FILL_SPEC (TPL_ID, SPEC, QTY, VALUES_JSON, SORT_NO)
SELECT t.ID, s.SPEC, s.QTY, s.VALUES_JSON, s.SORT_NO
FROM TD_AR_FILL_TPL t
JOIN (
    SELECT 'M16×80'  SPEC, 0  QTY, '{"d1":"16","d2":"13.8","d3":"16","d4":"8","d5":"16","d6":"6","l1":"32","l2":"36","l3":"2","l4":"4","l5":"2","l6":"4","l7":"32","C":"1","L":"80"}' VALUES_JSON, 10 SORT_NO
    UNION ALL SELECT 'M20×100', 0,  '{"d1":"20","d2":"17.3","d3":"20","d4":"10","d5":"20","d6":"7","l1":"40","l2":"45","l3":"2","l4":"4","l5":"2","l6":"4","l7":"40","C":"1","L":"100"}', 20
    UNION ALL SELECT 'M24×130', 0,  '{"d1":"24","d2":"20.8","d3":"24","d4":"12","d5":"24","d6":"8","l1":"48","l2":"54","l3":"2.5","l4":"5","l5":"2.5","l6":"5","l7":"48","C":"1.5","L":"130"}', 30
    UNION ALL SELECT 'M27×140', 12, '{"d1":"27","d2":"23.8","d3":"27","d4":"14","d5":"27","d6":"8","l1":"54","l2":"60","l3":"2.5","l4":"5","l5":"2.5","l6":"5","l7":"54","C":"1.5","L":"140"}', 40
    UNION ALL SELECT 'M27×165', 48, '{"d1":"27","d2":"23.8","d3":"27","d4":"14","d5":"27","d6":"8","l1":"54","l2":"60","l3":"2.5","l4":"5","l5":"2.5","l6":"5","l7":"54","C":"1.5","L":"165"}', 50
    UNION ALL SELECT 'M27×190', 0,  '{"d1":"27","d2":"23.8","d3":"27","d4":"14","d5":"27","d6":"8","l1":"54","l2":"60","l3":"2.5","l4":"5","l5":"2.5","l6":"5","l7":"54","C":"1.5","L":"190"}', 60
    UNION ALL SELECT 'M30×180', 0,  '{"d1":"30","d2":"26.2","d3":"30","d4":"15","d5":"30","d6":"9","l1":"60","l2":"68","l3":"3","l4":"6","l5":"3","l6":"6","l7":"60","C":"1.5","L":"180"}', 70
    UNION ALL SELECT 'M36×200', 8,  '{"d1":"36","d2":"31.7","d3":"36","d4":"18","d5":"36","d6":"10","l1":"72","l2":"80","l3":"3","l4":"6","l5":"3","l6":"6","l7":"72","C":"2","L":"200"}', 80
    UNION ALL SELECT 'M42×240', 0,  '{"d1":"42","d2":"37.1","d3":"42","d4":"21","d5":"42","d6":"12","l1":"84","l2":"94","l3":"3","l4":"6","l5":"3","l6":"6","l7":"84","C":"2","L":"240"}', 90
    UNION ALL SELECT 'M48×260', 0,  '{"d1":"48","d2":"42.6","d3":"48","d4":"24","d5":"48","d6":"14","l1":"96","l2":"108","l3":"4","l4":"8","l5":"4","l6":"8","l7":"96","C":"2","L":"260"}', 100
) s
WHERE t.TPL_CODE = 'W1713.1';

UPDATE TD_AR_FILL_TPL
SET IMAGE_KIND = 'res',
    IMAGE_BODY = 'fill/w1713.wmf',
    ANCHORS_JSON = '[{"code":"d1","nx":7.0,"ny":33.4,"axis":"v"},{"code":"d2","nx":10.9,"ny":33.4,"axis":"v"},{"code":"d4","nx":14.3,"ny":33.4,"axis":"v"},{"code":"d6","nx":33.4,"ny":38.6,"axis":"v"},{"code":"d3","nx":49.4,"ny":29.5,"axis":"v"},{"code":"d5","nx":84.7,"ny":33.5,"axis":"v"},{"code":"d1","nx":88.3,"ny":33.2,"axis":"v"},{"code":"C","nx":17.7,"ny":54.7,"axis":"h"},{"code":"l3","nx":21.9,"ny":61.5,"axis":"h"},{"code":"l4","nx":21.9,"ny":68.4,"axis":"h"},{"code":"l1","nx":22.2,"ny":75.6,"axis":"h"},{"code":"l2","nx":33.9,"ny":75.6,"axis":"h"},{"code":"l5","nx":82.1,"ny":56.0,"axis":"h"},{"code":"l6","nx":80.1,"ny":64.6,"axis":"h"},{"code":"l7","nx":74.8,"ny":69.7,"axis":"h"},{"code":"L","nx":54.3,"ny":80.2,"axis":"h"}]'
WHERE TPL_CODE = 'W1713.1';

UPDATE TD_AR_FILL_TPL t
JOIN TD_AR_DOC d ON d.DWG_NO = t.DWG_NO
SET t.DOC_ID = d.ID,
    t.VER_NO = IF(t.VER_NO IS NULL OR t.VER_NO < 1, 1, t.VER_NO),
    t.CURRENT_FLAG = IFNULL(t.CURRENT_FLAG, 1)
WHERE t.DOC_ID IS NULL;
