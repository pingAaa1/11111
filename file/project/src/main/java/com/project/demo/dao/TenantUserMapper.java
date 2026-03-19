package com.project.demo.dao;

import com.project.demo.dao.base.BaseMapper;
import com.project.demo.entity.TenantUser;
import org.apache.ibatis.annotations.Mapper;

/**
 * 租客用户：(TenantUser)Mapper接口
 *
 */
@Mapper
public interface TenantUserMapper extends BaseMapper<TenantUser>{

}
