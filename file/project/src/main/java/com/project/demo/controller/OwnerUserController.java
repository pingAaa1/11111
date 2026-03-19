package com.project.demo.controller;

import com.project.demo.entity.OwnerUser;
import com.project.demo.service.OwnerUserService;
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
 * 业主用户：(OwnerUser)表控制层
 *
 */
@RestController
@RequestMapping("/owner_user")
public class OwnerUserController extends BaseController<OwnerUser, OwnerUserService> {

    /**
     * 业主用户对象
     */
    @Autowired
    public OwnerUserController(OwnerUserService service) {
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
