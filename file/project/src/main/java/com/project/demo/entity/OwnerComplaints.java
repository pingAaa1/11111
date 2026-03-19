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
 * 业主投诉：(OwnerComplaints)表实体类
 *
 */
@TableName("`owner_complaints`")
@Data
@EqualsAndHashCode(callSuper = false)
public class OwnerComplaints implements Serializable {

    // OwnerComplaints编号
    @TableId(value = "owner_complaints_id", type = IdType.AUTO)
    private Integer owner_complaints_id;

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
    // 反馈时间
    @TableField(value = "`feedback_time`")
    private Timestamp feedback_time;
    // 反馈类型
    @TableField(value = "`type_of_feedback`")
    private String type_of_feedback;
    // 反馈内容
    @TableField(value = "`feedback_content`")
    private String feedback_content;
    // 处理进度
    @TableField(value = "`processing_progress`")
    private String processing_progress;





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
