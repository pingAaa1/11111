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
 * 租客报修：(TenantRepair)表实体类
 *
 */
@TableName("`tenant_repair`")
@Data
@EqualsAndHashCode(callSuper = false)
public class TenantRepair implements Serializable {

    // TenantRepair编号
    @TableId(value = "tenant_repair_id", type = IdType.AUTO)
    private Integer tenant_repair_id;

    // 物业用户
    @TableField(value = "`property_users`")
    private Integer property_users;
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
    // 报修时间
    @TableField(value = "`repair_time`")
    private Timestamp repair_time;
    // 报修备注
    @TableField(value = "`remarks_for_repair`")
    private String remarks_for_repair;
    // 报修状态
    @TableField(value = "`repair_status`")
    private String repair_status;





    // 审核状态
    @TableField(value = "examine_state")
    private String examine_state;



    // 审核回复
    @TableField(value = "examine_reply")
    private String examine_reply;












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
