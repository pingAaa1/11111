package com.project.demo.controller;

import com.project.demo.entity.TypeOfHouse;
import com.project.demo.service.TypeOfHouseService;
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
 * 房屋类型：(TypeOfHouse)表控制层
 *
 */
@RestController
@RequestMapping("/type_of_house")
public class TypeOfHouseController extends BaseController<TypeOfHouse, TypeOfHouseService> {

    /**
     * 房屋类型对象
     */
    @Autowired
    public TypeOfHouseController(TypeOfHouseService service) {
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
