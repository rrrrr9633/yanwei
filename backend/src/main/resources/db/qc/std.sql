INSERT IGNORE INTO TD_QC_GRADE (GRADE_CODE, STD_REF, SORT_NO) VALUES
('35CrMoA',    'GB/T 3077-2015', 10),
('25Cr2MoVA',  'GB/T 3077-2015', 20),
('42CrMoA',    'GB/T 3077-2015', 30),
('15CrMoA',    'GB/T 3077-2015', 40),
('1Cr11MoVA',  '客户技术协议',     50),
('1Cr5Mo',     'GB/T 3077-2015', 60);

INSERT INTO TD_QC_STD (GRADE_CODE, PROD_TYPE, ITEM_NAME, UNIT, STD_REF, LO_VAL, HI_VAL, DEC_PLACES, MARGIN, AUTO_GEN, SORT_NO, VER, STATUS)
SELECT GRADE_CODE, PROD_TYPE, ITEM_NAME, UNIT, STD_REF, LO_VAL, HI_VAL, DEC_PLACES, MARGIN, AUTO_GEN, SORT_NO, VER, STATUS
FROM (
    SELECT '35CrMoA' GRADE_CODE, '螺栓' PROD_TYPE, '抗拉强度Rm' ITEM_NAME, 'MPa' UNIT, 'GB/T 3077' STD_REF, 930 LO_VAL, 1080 HI_VAL, 0 DEC_PLACES, '5%' MARGIN, 1 AUTO_GEN, 10 SORT_NO, 'V2' VER, '已发布' STATUS
    UNION ALL SELECT '35CrMoA', '螺栓', '屈服强度ReL', 'MPa', 'GB/T 3077', 785, 920, 0, '5%', 1, 20, 'V2', '已发布'
    UNION ALL SELECT '35CrMoA', '螺栓', '断后伸长率A', '%', 'GB/T 3077', 12, 20, 0, '5%', 1, 30, 'V2', '已发布'
    UNION ALL SELECT '35CrMoA', '螺栓', '冲击功KV2', 'J', 'GB/T 3077', 63, 110, 0, '5%', 1, 40, 'V2', '已发布'
    UNION ALL SELECT '35CrMoA', '螺母', '抗拉强度Rm', 'MPa', 'GB/T 3077', 830, 980, 0, '5%', 1, 10, 'V2', '已发布'
    UNION ALL SELECT '35CrMoA', '螺母', '屈服强度ReL', 'MPa', 'GB/T 3077', 720, 860, 0, '5%', 1, 20, 'V2', '已发布'
    UNION ALL SELECT '35CrMoA', '螺母', '断后伸长率A', '%', 'GB/T 3077', 14, 22, 0, '5%', 1, 30, 'V2', '已发布'
    UNION ALL SELECT '35CrMoA', '螺母', '保证载荷', 'kN', 'GB/T 3098.2', 580, 720, 0, '5%', 0, 40, 'V2', '已发布'
    UNION ALL SELECT '35CrMoA', '垫片', '硬度', 'HB', 'GB/T 3077', 207, 241, 0, '5%', 1, 10, 'V2', '已发布'
    UNION ALL SELECT '35CrMoA', '垫片', '外径公差', 'mm', '图纸', -0.5, 0.5, 1, '5%', 0, 20, 'V2', '已发布'
    UNION ALL SELECT '35CrMoA', '垫片', '厚度公差', 'mm', '图纸', -0.1, 0.1, 2, '5%', 0, 30, 'V2', '已发布'
    UNION ALL SELECT '25Cr2MoVA', '螺栓', '抗拉强度Rm', 'MPa', 'GB/T 3077', 930, 1130, 0, '5%', 1, 10, 'V2', '已发布'
    UNION ALL SELECT '25Cr2MoVA', '螺栓', '屈服强度ReL', 'MPa', 'GB/T 3077', 835, 980, 0, '5%', 1, 20, 'V2', '已发布'
    UNION ALL SELECT '25Cr2MoVA', '螺栓', '断后伸长率A', '%', 'GB/T 3077', 12, 20, 0, '5%', 1, 30, 'V2', '已发布'
    UNION ALL SELECT '25Cr2MoVA', '螺栓', '冲击功KV2', 'J', 'GB/T 3077', 63, 110, 0, '5%', 1, 40, 'V2', '已发布'
    UNION ALL SELECT '25Cr2MoVA', '螺母', '抗拉强度Rm', 'MPa', 'GB/T 3077', 820, 970, 0, '5%', 1, 10, 'V2', '已发布'
    UNION ALL SELECT '25Cr2MoVA', '螺母', '屈服强度ReL', 'MPa', 'GB/T 3077', 710, 850, 0, '5%', 1, 20, 'V2', '已发布'
    UNION ALL SELECT '25Cr2MoVA', '垫片', '硬度', 'HB', 'GB/T 3077', 217, 255, 0, '5%', 1, 10, 'V2', '已发布'
    UNION ALL SELECT '42CrMoA', '螺栓', '抗拉强度Rm', 'MPa', 'GB/T 3077', 1080, 1280, 0, '5%', 1, 10, 'V2', '已发布'
    UNION ALL SELECT '42CrMoA', '螺栓', '屈服强度ReL', 'MPa', 'GB/T 3077', 930, 1080, 0, '5%', 1, 20, 'V2', '已发布'
    UNION ALL SELECT '42CrMoA', '螺母', '抗拉强度Rm', 'MPa', 'GB/T 3077', 900, 1050, 0, '5%', 1, 10, 'V2', '已发布'
    UNION ALL SELECT '42CrMoA', '垫片', '硬度', 'HB', 'GB/T 3077', 217, 269, 0, '5%', 1, 10, 'V2', '已发布'
    UNION ALL SELECT '15CrMoA', '螺栓', '抗拉强度Rm', 'MPa', 'GB/T 3077', 440, 640, 0, '5%', 1, 10, 'V2', '已发布'
    UNION ALL SELECT '15CrMoA', '螺栓', '屈服强度ReL', 'MPa', 'GB/T 3077', 295, 440, 0, '5%', 1, 20, 'V2', '已发布'
    UNION ALL SELECT '15CrMoA', '螺母', '抗拉强度Rm', 'MPa', 'GB/T 3077', 420, 600, 0, '5%', 1, 10, 'V2', '已发布'
    UNION ALL SELECT '15CrMoA', '垫片', '硬度', 'HB', 'GB/T 3077', 140, 190, 0, '5%', 1, 10, 'V2', '已发布'
    UNION ALL SELECT '1Cr11MoVA', '螺栓', '抗拉强度Rm', 'MPa', '客户技术协议', 880, 1080, 0, '5%', 1, 10, 'V2', '已发布'
    UNION ALL SELECT '1Cr11MoVA', '螺栓', '屈服强度ReL', 'MPa', '客户技术协议', 740, 900, 0, '5%', 1, 20, 'V2', '已发布'
    UNION ALL SELECT '1Cr11MoVA', '螺母', '抗拉强度Rm', 'MPa', '客户技术协议', 800, 960, 0, '5%', 1, 10, 'V2', '已发布'
    UNION ALL SELECT '1Cr11MoVA', '垫片', '硬度', 'HB', '客户技术协议', 240, 280, 0, '5%', 1, 10, 'V2', '已发布'
    UNION ALL SELECT '1Cr5Mo', '螺栓', '抗拉强度Rm', 'MPa', 'GB/T 3077', 590, 740, 0, '5%', 1, 10, 'V2', '已发布'
    UNION ALL SELECT '1Cr5Mo', '螺栓', '屈服强度ReL', 'MPa', 'GB/T 3077', 400, 540, 0, '5%', 1, 20, 'V2', '已发布'
    UNION ALL SELECT '1Cr5Mo', '螺母', '抗拉强度Rm', 'MPa', 'GB/T 3077', 560, 700, 0, '5%', 1, 10, 'V2', '已发布'
    UNION ALL SELECT '1Cr5Mo', '垫片', '硬度', 'HB', 'GB/T 3077', 170, 220, 0, '5%', 1, 10, 'V2', '已发布'
) s
WHERE NOT EXISTS (
    SELECT 1 FROM TD_QC_STD x
    WHERE x.GRADE_CODE = s.GRADE_CODE AND x.PROD_TYPE = s.PROD_TYPE AND x.ITEM_NAME = s.ITEM_NAME
);

INSERT IGNORE INTO TD_QC_STD_LOG (ID, GRADE_CODE, PROD_TYPE, VER, ACTION, DETAIL, OPERATOR, LOG_AT) VALUES
(1, '35CrMoA', '螺栓', 'V2', '发布', '发布区间表 V2', '李技术', '2026-09-01 10:00');
