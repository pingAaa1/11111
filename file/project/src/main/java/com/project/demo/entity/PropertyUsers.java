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
 * 物业用户：(PropertyUsers)表实体类
 *
 */
@TableName("`property_users`")
@Data
@EqualsAndHashCode(callSuper = false)
public class PropertyUsers implements Serializable {

    // PropertyUsers编号
    @TableId(value = "property_users_id", type = IdType.AUTO)
    private Integer property_users_id;

    // 物业姓名
    @TableField(value = "`property_name`")
    private String property_name;
    // 物业年龄
    @TableField(value = "`property_age`")
    private Double property_age;
    // 物业性别
    @TableField(value = "`property_gender`")
    private String property_gender;









    // 用户编号
    @TableField(value = "user_id")
    private Integer userId;

    // 审核状态
    @TableField(value = "examine_state")
    private String examine_state;










						


	// 更新时间
    @TableField(value = "update_time")
    private Timestamp update_time;

    // 创建时间
    @TableField(value = "create_time")
    private Timestamp create_time;

}
