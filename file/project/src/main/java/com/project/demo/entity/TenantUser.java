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
 * 租客用户：(TenantUser)表实体类
 *
 */
@TableName("`tenant_user`")
@Data
@EqualsAndHashCode(callSuper = false)
public class TenantUser implements Serializable {

    // TenantUser编号
    @TableId(value = "tenant_user_id", type = IdType.AUTO)
    private Integer tenant_user_id;

    // 租客姓名
    @TableField(value = "`tenant_name`")
    private String tenant_name;
    // 租客年龄
    @TableField(value = "`tenant_age`")
    private Double tenant_age;
    // 租客性别
    @TableField(value = "`tenant_gender`")
    private String tenant_gender;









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
