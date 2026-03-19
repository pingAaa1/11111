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
 * 社区活动：(CommunityActivities)表实体类
 *
 */
@TableName("`community_activities`")
@Data
@EqualsAndHashCode(callSuper = false)
public class CommunityActivities implements Serializable {

    // CommunityActivities编号
    @TableId(value = "community_activities_id", type = IdType.AUTO)
    private Integer community_activities_id;

    // 活动名称
    @TableField(value = "`event_name`")
    private String event_name;
    // 活动类型
    @TableField(value = "`activity_type`")
    private String activity_type;
    // 活动地址
    @TableField(value = "`active_address`")
    private String active_address;
    // 封面图片
    @TableField(value = "`cover_image`")
    private String cover_image;
    // 开始时间
    @TableField(value = "`start_time`")
    private Timestamp start_time;
    // 活动详情
    @TableField(value = "`activity_details`")
    private String activity_details;

    // 点击数
    @TableField(value = "hits")
    private Integer hits;

    // 点赞数
    @TableField(value = "praise_len")
    private Integer praise_len;

    // 收藏数
    @TableField(value = "collect_len")
    private Integer collect_len;

    // 评论数
    @TableField(value = "comment_len")
    private Integer comment_len;















		// 报名限制次数
	@TableField(value = "enrollment_information_limit_times")
	private String enrollment_information_limit_times;
	
						


	// 更新时间
    @TableField(value = "update_time")
    private Timestamp update_time;

    // 创建时间
    @TableField(value = "create_time")
    private Timestamp create_time;

}
