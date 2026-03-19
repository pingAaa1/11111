package com.project.demo.controller;

import com.project.demo.entity.TenantRepair;
import com.project.demo.service.TenantRepairService;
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
 * 租客报修：(TenantRepair)表控制层
 *
 */
@RestController
@RequestMapping("/tenant_repair")
public class TenantRepairController extends BaseController<TenantRepair, TenantRepairService> {

    /**
     * 租客报修对象
     */
    @Autowired
    public TenantRepairController(TenantRepairService service) {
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
