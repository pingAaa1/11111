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
 * 报名信息：(EnrollmentInformation)表实体类
 *
 */
@TableName("`enrollment_information`")
@Data
@EqualsAndHashCode(callSuper = false)
public class EnrollmentInformation implements Serializable {

    // EnrollmentInformation编号
    @TableId(value = "enrollment_information_id", type = IdType.AUTO)
    private Integer enrollment_information_id;

    // 报名用户
    @TableField(value = "`enrolled_user`")
    private Integer enrolled_user;
    // 活动名称
    @TableField(value = "`event_name`")
    private String event_name;
    // 活动类型
    @TableField(value = "`activity_type`")
    private String activity_type;
    // 报名时间
    @TableField(value = "`registration_time`")
    private Timestamp registration_time;
    // 报名人数
    @TableField(value = "`number_of_enrolment`")
    private Double number_of_enrolment;
    // 报名备注
    @TableField(value = "`registration_remarks`")
    private String registration_remarks;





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
