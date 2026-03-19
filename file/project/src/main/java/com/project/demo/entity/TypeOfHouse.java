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
 * 房屋类型：(TypeOfHouse)表实体类
 *
 */
@TableName("`type_of_house`")
@Data
@EqualsAndHashCode(callSuper = false)
public class TypeOfHouse implements Serializable {

    // TypeOfHouse编号
    @TableId(value = "type_of_house_id", type = IdType.AUTO)
    private Integer type_of_house_id;

    // 房屋类型
    @TableField(value = "`type_of_house`")
    private String type_of_house;




















						


	// 更新时间
    @TableField(value = "update_time")
    private Timestamp update_time;

    // 创建时间
    @TableField(value = "create_time")
    private Timestamp create_time;

}
