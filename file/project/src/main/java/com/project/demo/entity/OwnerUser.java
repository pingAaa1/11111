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
 * 业主用户：(OwnerUser)表实体类
 *
 */
@TableName("`owner_user`")
@Data
@EqualsAndHashCode(callSuper = false)
public class OwnerUser implements Serializable {

    // OwnerUser编号
    @TableId(value = "owner_user_id", type = IdType.AUTO)
    private Integer owner_user_id;

    // 用户姓名
    @TableField(value = "`user_name`")
    private String user_name;
    // 用户年龄
    @TableField(value = "`user_age`")
    private Double user_age;
    // 用户性别
    @TableField(value = "`user_gender`")
    private String user_gender;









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
