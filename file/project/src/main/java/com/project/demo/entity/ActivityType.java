package com.project.demo.entity;

import com.alibaba.fastjson.annotation.JSONField;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.*;

import java.io.Serializable;
import java.sql.Timestamp;


/**
 * 活动类型：(ActivityType)表实体类
 *
 */
@TableName("`activity_type`")
@Data
@EqualsAndHashCode(callSuper = false)
public class ActivityType implements Serializable {

    // ActivityType编号
    @TableId(value = "activity_type_id", type = IdType.AUTO)
    private Integer activity_type_id;

    // 活动类型
    @TableField(value = "`activity_type`")
    private String activity_type;




















						


	// 更新时间
    @TableField(value = "update_time")
    private Timestamp update_time;

    // 创建时间
    @TableField(value = "create_time")
    private Timestamp create_time;

}
