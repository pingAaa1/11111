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
 * 物业费用：(PropertyCosts)表实体类
 *
 */
@TableName("`property_costs`")
@Data
@EqualsAndHashCode(callSuper = false)
public class PropertyCosts implements Serializable {

    // PropertyCosts编号
    @TableId(value = "property_costs_id", type = IdType.AUTO)
    private Integer property_costs_id;

    // 物业用户
    @TableField(value = "`property_users`")
    private Integer property_users;
    // 业主用户
    @TableField(value = "`owner_user`")
    private Integer owner_user;
    // 房屋号码
    @TableField(value = "`house_number`")
    private String house_number;
    // 房屋类型
    @TableField(value = "`type_of_house`")
    private String type_of_house;
    // 房屋位置
    @TableField(value = "`location_of_house`")
    private String location_of_house;
    // 发送时间
    @TableField(value = "`sending_time`")
    private Timestamp sending_time;
    // 本月费用
    @TableField(value = "`this_months_expenses`")
    private Double this_months_expenses;
    // 费用详情
    @TableField(value = "`fee_details`")
    private String fee_details;






    // 支付状态
    @TableField(value = "pay_state")
    private String pay_state;

    // 支付类型: 微信、支付宝、网银
    @TableField(value = "pay_type")
    private String pay_type;














				// 来源表
	@TableField(value = "source_table")
	private String source_table;
	
	// 来源ID
	@TableField(value = "source_id")
	private Integer source_id;
	
	// 来源用户ID
	@TableField(value = "source_user_id")
	private Integer source_user_id;
				


	// 更新时间
    @TableField(value = "update_time")
    private Timestamp update_time;

    // 创建时间
    @TableField(value = "create_time")
    private Timestamp create_time;

}
