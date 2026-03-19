package com.project.demo.controller;

import com.project.demo.entity.PropertyUsers;
import com.project.demo.service.PropertyUsersService;
import com.project.demo.controller.base.BaseController;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;

import java.io.UnsupportedEncodingException;
import java.net.URLDecoder;
import javax.persistence.Query;
import javax.servlet.http.HttpServletRequest;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.*;


/**
 * 物业用户：(PropertyUsers)表控制层
 *
 */
@RestController
@RequestMapping("/property_users")
public class PropertyUsersController extends BaseController<PropertyUsers, PropertyUsersService> {

    /**
     * 物业用户对象
     */
    @Autowired
    public PropertyUsersController(PropertyUsersService service) {
        setService(service);
    }



    @PostMapping("/add")
    @Transactional
    public Map<String, Object> add(HttpServletRequest request) throws IOException {
        Map<String,Object> paramMap = service.readBody(request.getReader());
        if (paramMap != null && paramMap.get("user_id") != null) {
            Map<String, String> query = new HashMap<>();
            query.put("user_id", String.valueOf(paramMap.get("user_id")));
            List exists = service.selectBaseList(service.select(query, new HashMap<>()));
            if (exists.size() > 0) {
                return success(1);
            }
        }
        if (paramMap != null && !paramMap.containsKey("examine_state")) {
            paramMap.put("examine_state", "未审核");
        }
        this.addMap(paramMap);
        return success(1);
    }


}
