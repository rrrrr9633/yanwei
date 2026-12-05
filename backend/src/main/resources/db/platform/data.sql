INSERT INTO TM_NAV_GROUP (GROUP_CODE, GROUP_NAME, ENTRY_CODE, SORT_NO) VALUES
('archive', '图档', 'draw', 10),
('order',   '订单', 'order', 20),
('qc',      '质检', 'qc', 30),
('ship',    '发货', 'delivery', 40),
('setup',   '配置', NULL, 50)
ON DUPLICATE KEY UPDATE
    GROUP_NAME = VALUES(GROUP_NAME),
    ENTRY_CODE = VALUES(ENTRY_CODE),
    SORT_NO = VALUES(SORT_NO);

INSERT INTO TM_NAV_ITEM (GROUP_CODE, ITEM_CODE, ITEM_NAME, PATH, ENTRY_CODE, SORT_NO) VALUES
('archive', 'archive',          '图文档',   '/archive',          'draw',     10),
('archive', 'draw-fill',        '图纸填参', '/draw-fill',        NULL,       20),
('archive', 'draw-match',       '图纸匹配', '/draw-match',       NULL,       30),
('archive', 'print',            '批量打印', '/print',            NULL,       40),
('archive', 'permission',       '权限密级', '/permission',       NULL,       50),
('order',   'orders',           '销售订单', '/orders',           'order',    10),
('order',   'customers',        '客户归档', '/customers',        NULL,       20),
('qc',      'inspection',       '质量检验', '/inspection',       'qc',       10),
('ship',    'delivery',         '发货管理', '/delivery',         'delivery', 10),
('ship',    'report',           '报告中心', '/report',           'report',   20),
('ship',    'delivery-board',   '发货进度', '/delivery-board',   NULL,       30),
('ship',    'due-board',        '交期计划', '/due-board',        NULL,       40),
('ship',    'delivery-records', '发货记录', '/delivery-records', NULL,       50),
('setup',   'standard',         '检验标准', '/standard',         NULL,       10),
('setup',   'template',         '报告模板', '/template',         NULL,       20),
('setup',   'actors',           '身份权限', '/actors',           NULL,       30)
ON DUPLICATE KEY UPDATE
    GROUP_CODE = VALUES(GROUP_CODE),
    ITEM_NAME = VALUES(ITEM_NAME),
    PATH = VALUES(PATH),
    ENTRY_CODE = VALUES(ENTRY_CODE),
    SORT_NO = VALUES(SORT_NO);

INSERT INTO TD_PF_ROLE (ROLE_CODE, ROLE_NAME, ENTRIES, ADMIN_FLAG, SORT_NO) VALUES
('admin', '管理员', 'draw,order,qc,report,delivery', 1, 10),
('tech',  '技术员', 'draw', 0, 20),
('sale',  '销售',   'order', 0, 30),
('qc',    '质检员', 'qc', 0, 40),
('ship',  '发货员', 'report,delivery', 0, 50)
ON DUPLICATE KEY UPDATE
    ROLE_NAME = VALUES(ROLE_NAME),
    ENTRIES = VALUES(ENTRIES),
    ADMIN_FLAG = VALUES(ADMIN_FLAG),
    SORT_NO = VALUES(SORT_NO);
