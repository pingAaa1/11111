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
 * 房屋信息：(HousingInformation)表实体类
 *
 */
@TableName("`housing_information`")
@Data
@EqualsAndHashCode(callSuper = false)
public class HousingInformation implements Serializable {

    // HousingInformation编号
    @TableId(value = "housing_information_id", type = IdType.AUTO)
    private Integer housing_information_id;

    // 物业用户
    @TableField(value = "`property_users`")
    private Integer property_users;
    // 业主用户
    @TableField(value = "`owner_user`")
    private Integer owner_user;
    // 租客用户
    @TableField(value = "`tenant_user`")
    private Integer tenant_user;
    // 房屋号码
    @TableField(value = "`house_number`")
    private String house_number;
    // 房屋类型
    @TableField(value = "`type_of_house`")
    private String type_of_house;
    // 房屋位置
    @TableField(value = "`location_of_house`")
    private String location_of_house;
    // 详情简介
    @TableField(value = "`details_introduction`")
    private String details_introduction;



















		// 报修限制次数
	@TableField(value = "owner_repair_limit_times")
	private String owner_repair_limit_times;
		// 报修限制次数
	@TableField(value = "tenant_repair_limit_times")
	private String tenant_repair_limit_times;
		// 投诉限制次数
	@TableField(value = "owner_complaints_limit_times")
	private String owner_complaints_limit_times;
		// 投诉限制次数
	@TableField(value = "tenant_complaints_limit_times")
	private String tenant_complaints_limit_times;
		// 发送费用限制次数
	@TableField(value = "property_costs_limit_times")
	private String property_costs_limit_times;
	
						


	// 更新时间
    @TableField(value = "update_time")
    private Timestamp update_time;

    // 创建时间
    @TableField(value = "create_time")
    private Timestamp create_time;

}
