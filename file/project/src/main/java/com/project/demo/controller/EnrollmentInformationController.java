package com.project.demo.controller;

import com.project.demo.entity.EnrollmentInformation;
import com.project.demo.service.EnrollmentInformationService;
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
 * 报名信息：(EnrollmentInformation)表控制层
 *
 */
@RestController
@RequestMapping("/enrollment_information")
public class EnrollmentInformationController extends BaseController<EnrollmentInformation, EnrollmentInformationService> {

    /**
     * 报名信息对象
     */
    @Autowired
    public EnrollmentInformationController(EnrollmentInformationService service) {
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
