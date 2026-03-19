package com.project.demo.controller;

import com.project.demo.entity.TenantComplaints;
import com.project.demo.service.TenantComplaintsService;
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
 * 租客投诉：(TenantComplaints)表控制层
 *
 */
@RestController
@RequestMapping("/tenant_complaints")
public class TenantComplaintsController extends BaseController<TenantComplaints, TenantComplaintsService> {

    /**
     * 租客投诉对象
     */
    @Autowired
    public TenantComplaintsController(TenantComplaintsService service) {
        setService(service);
    }



    @PostMapping("/add")
    @Transactional
    public Map<String, Object> add(HttpServletRequest request) throws IOException {
        Map<String,Object> paramMap = service.readBody(request.getReader());
        this.addMap(paramMap);
        return success(1);
    }


}
