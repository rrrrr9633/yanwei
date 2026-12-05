package com.yanwei.ship.domain;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Getter;
import lombok.Setter;

/**
 * @ClassName ShDue
 * @Description 行交期调整 TD_SH_DUE
 */
@Getter
@Setter
@TableName("TD_SH_DUE")
public class ShDue {

    @TableId(value = "ID", type = IdType.AUTO)
    private Long id;
    @TableField("LINE_ID")
    private Long lineId;
    @TableField("ORIG_DUE")
    private String origDue;
    @TableField("DUE_DATE")
    private String dueDate;
    @TableField("NOTE")
    private String note;
    /** 是否人工延后；列名避开 MySQL 保留字 DELAYED */
    @TableField("DELAY_FLAG")
    private Integer delayFlag;
    @TableField("OPERATOR")
    private String operator;
}
