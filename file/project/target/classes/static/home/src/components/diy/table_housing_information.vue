<template>
  <el-main class="bg table_wrap">
    <el-form label-position="right" :model="query" class="form p_4" label-width="120">
      <el-row class="rows row1">

          
                                                                                                                                                              <el-col :xs="24" :sm="24" :lg="8" class="el_form_search_wrap">
                      <el-form-item label="房屋号码">
                                                      <el-input v-model="query.house_number"></el-input>
                                                </el-form-item>
                    </el-col>
                                                                      <el-col :xs="24" :sm="24" :lg="8" class="el_form_search_wrap">
                      <el-form-item label="房屋类型">
                                                      <el-select v-model="query.type_of_house">
                                                                  <el-option v-for="o in list_type_of_house" :key="o.type_of_house" :label="o.type_of_house"
                                             :value="o.type_of_house">
                                  </el-option>
                                                            </el-select>
                                                </el-form-item>
                    </el-col>
                                                                                                                                </el-row>
      <el-row class="rows row2">
      	<el-col :xs="24" :sm="24" :lg="24" class="search_btn_wrap search_btns">
         <el-col :xs="24" :sm="10" :lg="8" class="search_btn_1 search_btn_wrap_1 btns">
                              <el-button type="primary" @click="search()" class="search_btn_find">查询</el-button>
                <el-button @click="reset()" style="margin-right: 74px;" class="search_btn_reset">重置</el-button>
                                                      <el-button v-if="$check_action('/housing_information/table','add') || $check_action('/housing_information/view','add')" @click="$router.push('./view?')" class="add">添加</el-button>
            <el-button v-if="$check_action('/housing_information/table','del') || $check_action('/housing_information/view','del')" class="search_btn_del" type="danger" @click="delInfo()">删除</el-button>
                        </el-col>
       
        </el-col>
      </el-row>
    </el-form>
	    <el-table :data="list" @selection-change="selectionChange" @sort-change="$sortChange" style="width: 100%" id="dataTable">
	                <el-table-column fixed type="selection" tooltip-effect="dark" width="55">
            </el-table-column>
                                                  <el-table-column prop="property_users" @sort-change="$sortChange" label="物业用户"                                v-if="$check_field('get','property_users')" min-width="200">
                                      <template slot-scope="scope">
                      {{ get_user_property_users(scope.row['property_users']) }}
                    </template>
                                </el-table-column>
                                              <el-table-column prop="owner_user" @sort-change="$sortChange" label="业主用户"                                v-if="$check_field('get','owner_user')" min-width="200">
                                      <template slot-scope="scope">
                      {{ get_user_owner_user(scope.row['owner_user']) }}
                    </template>
                                </el-table-column>
                                              <el-table-column prop="tenant_user" @sort-change="$sortChange" label="租客用户"                                v-if="$check_field('get','tenant_user')" min-width="200">
                                      <template slot-scope="scope">
                      {{ get_user_tenant_user(scope.row['tenant_user']) }}
                    </template>
                                </el-table-column>
                                              <el-table-column prop="house_number" @sort-change="$sortChange" label="房屋号码"                                v-if="$check_field('get','house_number')" min-width="200">
                                </el-table-column>
                                              <el-table-column prop="type_of_house" @sort-change="$sortChange" label="房屋类型"                                v-if="$check_field('get','type_of_house')" min-width="200">
                                </el-table-column>
                                              <el-table-column prop="location_of_house" @sort-change="$sortChange" label="房屋位置"                                v-if="$check_field('get','location_of_house')" min-width="200">
                                </el-table-column>
                                              <el-table-column prop="details_introduction" @sort-change="$sortChange" label="详情简介"                                v-if="$check_field('get','details_introduction')" min-width="200">
                                </el-table-column>
                    				        
        
                
      <el-table-column sortable prop="create_time" label="创建时间" min-width="200">
        <template slot-scope="scope">
          {{ $toTime(scope.row["create_time"],"yyyy-MM-dd hh:mm:ss") }}
        </template>
      </el-table-column>

      <el-table-column sortable prop="update_time" label="更新时间" min-width="200">
        <template slot-scope="scope">
          {{ $toTime(scope.row["update_time"],"yyyy-MM-dd hh:mm:ss") }}
        </template>
      </el-table-column>

        
        
        
        
        

                <el-table-column fixed="right" label="操作" min-width="120" v-if="$check_action('/housing_information/table','set') || $check_action('/housing_information/view','set') || $check_action('/housing_information/view','get')
												|| $check_action('/owner_repair/table','add') || $check_action('/owner_repair/view','add')
						|| $check_action('/tenant_repair/table','add') || $check_action('/tenant_repair/view','add')
						|| $check_action('/owner_complaints/table','add') || $check_action('/owner_complaints/view','add')
						|| $check_action('/tenant_complaints/table','add') || $check_action('/tenant_complaints/view','add')
						|| $check_action('/property_costs/table','add') || $check_action('/property_costs/view','add')
											 ">
        

      <template slot-scope="scope">
        <router-link class="el-button el-button--small is-plain el-button--success" style="margin: 5px !important;"
                     v-if="$check_action('/housing_information/table','set') || $check_action('/housing_information/view','set') || $check_action('/housing_information/view','get')"
                                 :to="'./view?' + field + '=' + scope.row[field]"
                                 size="small">
          <span>详情</span>
        </router-link>
                                        <!--跨表按钮-->
                  					                    <el-button class="el-button el-button--small is-plain el-button--default" style="margin: 5px !important;" size="small"  @click="to_table(scope.row,'/owner_repair/view')" v-if="($check_action('/owner_repair/table','add') || $check_action('/owner_repair/view','add')) && !scope.row['owner_repair_limit']">
                      <span>报修</span>
                    </el-button>
					                  					                    <el-button class="el-button el-button--small is-plain el-button--default" style="margin: 5px !important;" size="small"  @click="to_table(scope.row,'/tenant_repair/view')" v-if="($check_action('/tenant_repair/table','add') || $check_action('/tenant_repair/view','add')) && !scope.row['tenant_repair_limit']">
                      <span>报修</span>
                    </el-button>
					                  					                    <el-button class="el-button el-button--small is-plain el-button--default" style="margin: 5px !important;" size="small"  @click="to_table(scope.row,'/owner_complaints/view')" v-if="($check_action('/owner_complaints/table','add') || $check_action('/owner_complaints/view','add')) && !scope.row['owner_complaints_limit']">
                      <span>投诉</span>
                    </el-button>
					                  					                    <el-button class="el-button el-button--small is-plain el-button--default" style="margin: 5px !important;" size="small"  @click="to_table(scope.row,'/tenant_complaints/view')" v-if="($check_action('/tenant_complaints/table','add') || $check_action('/tenant_complaints/view','add')) && !scope.row['tenant_complaints_limit']">
                      <span>投诉</span>
                    </el-button>
					                  					                    <el-button class="el-button el-button--small is-plain el-button--default" style="margin: 5px !important;" size="small"  @click="to_table(scope.row,'/property_costs/view')" v-if="($check_action('/property_costs/table','add') || $check_action('/property_costs/view','add')) && !scope.row['property_costs_limit']">
                      <span>发送费用</span>
                    </el-button>
					                                                                                  		  		        </template>
    </el-table-column>

    </el-table>

    <!-- 分页器 -->
    <div class="mt text_center">
      <el-pagination @size-change="handleSizeChange" @current-change="handleCurrentChange"
                     :current-page="query.page" :page-sizes="[7, 10, 30, 100]" :page-size="query.size"
                     layout="total, sizes, prev, pager, next, jumper" :total="count">
      </el-pagination>
    </div>
    <!-- /分页器 -->
                                                                                                                                  
    <div class="modal_wrap" v-if="showModal">
      <div class="modal_box">
        <!-- <div class="modal_box_close" @click="closeModal">X</div> -->
        <p class="modal_box_title">重要提醒</p>
        <p class="modal_box_text">当前有数据达到预警值！</p>
        <p class="modal_box_text">{{ message }}</p>
        <div class="btn_box">
          <span @click="closeModal">取消</span>
          <span @click="closeModal">确定</span>
        </div>
      </div>
    </div>


  </el-main>
</template>
<script>
  import mixin from "@/mixins/page.js";
  
  export default {
    mixins: [mixin],
    data() {
      return {
        // 弹框
        showModal: false,
        // 获取数据地址
        url_get_list: "~/api/housing_information/get_list?like=0",
        url_del: "~/api/housing_information/del?",

        // 字段ID
        field: "housing_information_id",
        // 查询
        query: {
          "size": 7,
          "page": 1,
                                                                                                                                                          "house_number": "",
                                                                                                          "type_of_house": "",
                                                                                                                                                  "login_time": "",
          "create_time": "",
          "orderby": `create_time desc`
        },

                  // 数据
        list: [],
                                                                                                                                                                                                                                                                                        // 用户列表
                list_user_property_users: [],
                                                                                      // 用户列表
                list_user_owner_user: [],
                                                                                      // 用户列表
                list_user_tenant_user: [],
                                                                                            // 房屋类型列表
                list_type_of_house: [""],
                                                                                                                  		  		  message: '',
      }
    },
    methods: {
      // 关闭弹框
      closeModal(){
        this.showModal = false;
      },
        		  /**
		   * @description 获取到列表事件
		   * @param {Object} res 响应结果
		   */
		  get_list_after: function get_list_after(res, func, url) {
		  	let _this = this
					  			  	_this.list.map((item) => {
		  		let param = {
		  			source_table: "housing_information",
		  			source_id: item.housing_information_id,
		  			source_user_id: _this.user.user_id
		  		};
		  		if(item.owner_repair_limit_times > 0){
		  			_this.$get("~/api/owner_repair/count?",param,(result)=>{
		  				if(result){
		  					if(result.result >= item.owner_repair_limit_times){
		  						_this.$set(item,'owner_repair_limit',true);
		  					}else{
		  						_this.$set(item,'owner_repair_limit',false);
		  					}
		  				}
		  			})
		  		}else{
		  			_this.$set(item,'owner_repair_limit',false);
		  		}
		  		Object.assign(item, param)
		  	})
		  			  	_this.list.map((item) => {
		  		let param = {
		  			source_table: "housing_information",
		  			source_id: item.housing_information_id,
		  			source_user_id: _this.user.user_id
		  		};
		  		if(item.tenant_repair_limit_times > 0){
		  			_this.$get("~/api/tenant_repair/count?",param,(result)=>{
		  				if(result){
		  					if(result.result >= item.tenant_repair_limit_times){
		  						_this.$set(item,'tenant_repair_limit',true);
		  					}else{
		  						_this.$set(item,'tenant_repair_limit',false);
		  					}
		  				}
		  			})
		  		}else{
		  			_this.$set(item,'tenant_repair_limit',false);
		  		}
		  		Object.assign(item, param)
		  	})
		  			  	_this.list.map((item) => {
		  		let param = {
		  			source_table: "housing_information",
		  			source_id: item.housing_information_id,
		  			source_user_id: _this.user.user_id
		  		};
		  		if(item.owner_complaints_limit_times > 0){
		  			_this.$get("~/api/owner_complaints/count?",param,(result)=>{
		  				if(result){
		  					if(result.result >= item.owner_complaints_limit_times){
		  						_this.$set(item,'owner_complaints_limit',true);
		  					}else{
		  						_this.$set(item,'owner_complaints_limit',false);
		  					}
		  				}
		  			})
		  		}else{
		  			_this.$set(item,'owner_complaints_limit',false);
		  		}
		  		Object.assign(item, param)
		  	})
		  			  	_this.list.map((item) => {
		  		let param = {
		  			source_table: "housing_information",
		  			source_id: item.housing_information_id,
		  			source_user_id: _this.user.user_id
		  		};
		  		if(item.tenant_complaints_limit_times > 0){
		  			_this.$get("~/api/tenant_complaints/count?",param,(result)=>{
		  				if(result){
		  					if(result.result >= item.tenant_complaints_limit_times){
		  						_this.$set(item,'tenant_complaints_limit',true);
		  					}else{
		  						_this.$set(item,'tenant_complaints_limit',false);
		  					}
		  				}
		  			})
		  		}else{
		  			_this.$set(item,'tenant_complaints_limit',false);
		  		}
		  		Object.assign(item, param)
		  	})
		  			  	_this.list.map((item) => {
		  		let param = {
		  			source_table: "housing_information",
		  			source_id: item.housing_information_id,
		  			source_user_id: _this.user.user_id
		  		};
		  		if(item.property_costs_limit_times > 0){
		  			_this.$get("~/api/property_costs/count?",param,(result)=>{
		  				if(result){
		  					if(result.result >= item.property_costs_limit_times){
		  						_this.$set(item,'property_costs_limit',true);
		  					}else{
		  						_this.$set(item,'property_costs_limit',false);
		  					}
		  				}
		  			})
		  		}else{
		  			_this.$set(item,'property_costs_limit',false);
		  		}
		  		Object.assign(item, param)
		  	})
		  																												  },
        
                  get_list_before(param){
            var user_group = this.$store.state.user.user_group;
            if(user_group != "管理员"){
                                  let sqlwhere = "(";
                                                                      if(user_group=="物业用户"){
                            sqlwhere+= "property_users = " + this.$store.state.user.user_id + " or ";
                          }
                                                                                              if(user_group=="业主用户"){
                            sqlwhere+= "owner_user = " + this.$store.state.user.user_id + " or ";
                          }
                                                                                              if(user_group=="租客用户"){
                            sqlwhere+= "tenant_user = " + this.$store.state.user.user_id + " or ";
                          }
                                                                                                                                                                                                                                              if (sqlwhere.length>1){
                    sqlwhere = sqlwhere.substr(0,sqlwhere.length-4);
                    sqlwhere += ")";
                    param["sqlwhere"] = sqlwhere;
                  }
                            }
            return param;
          },
        
                                                                                                                                                                  /**
               * 获取房屋类型列表
               */
              async get_list_type_of_house() {
                var json = await this.$get("~/api/type_of_house/get_list?");
                if(json.result){
                  this.list_type_of_house = json.result.list;
                }else if (json.error){
                  console.log(json.error);
                }
              },
                                                                                                        
        
        
        
                                  /**
               * 获取物业用户用户列表
               */
              async get_list_user_property_users() {
                var json = await this.$get("~/api/user/get_list?user_group=物业用户");
                if(json.result && json.result.list){
                  this.list_user_property_users = json.result.list;
                }
                else if(json.error){
                  console.error(json.error);
                }
              },

              get_user_property_users(id){
                var obj = this.list_user_property_users.getObj({"user_id":id});
                var ret = "";
                if(obj){
                  ret = obj.nickname+"-"+obj.username;
                  // if(obj.nickname){
                  // 	ret = obj.nickname;
                  // }
                  // else{
                  // 	ret = obj.username;
                  // }
                }
                return ret;
              },
                                                          /**
               * 获取业主用户用户列表
               */
              async get_list_user_owner_user() {
                var json = await this.$get("~/api/user/get_list?user_group=业主用户");
                if(json.result && json.result.list){
                  this.list_user_owner_user = json.result.list;
                }
                else if(json.error){
                  console.error(json.error);
                }
              },

              get_user_owner_user(id){
                var obj = this.list_user_owner_user.getObj({"user_id":id});
                var ret = "";
                if(obj){
                  ret = obj.nickname+"-"+obj.username;
                  // if(obj.nickname){
                  // 	ret = obj.nickname;
                  // }
                  // else{
                  // 	ret = obj.username;
                  // }
                }
                return ret;
              },
                                                          /**
               * 获取租客用户用户列表
               */
              async get_list_user_tenant_user() {
                var json = await this.$get("~/api/user/get_list?user_group=租客用户");
                if(json.result && json.result.list){
                  this.list_user_tenant_user = json.result.list;
                }
                else if(json.error){
                  console.error(json.error);
                }
              },

              get_user_tenant_user(id){
                var obj = this.list_user_tenant_user.getObj({"user_id":id});
                var ret = "";
                if(obj){
                  ret = obj.nickname+"-"+obj.username;
                  // if(obj.nickname){
                  // 	ret = obj.nickname;
                  // }
                  // else{
                  // 	ret = obj.username;
                  // }
                }
                return ret;
              },
                                                                                                                                                                                        		      deleteRow(index, rows) {
        rows.splice(index, 1);
      },

    },
	    created() {
                                                                      this.get_list_user_property_users();
                                                                          this.get_list_user_owner_user();
                                                                          this.get_list_user_tenant_user();
                                                                              // 初始化房屋类型列表
              this.get_list_type_of_house();
                                                                                                            }
  }
</script>

<style type="text/css">
  .bg {
    background: white;
  }

  .form.p_4 {
    padding: 1rem;
  }

  .form .el-input {
    width: initial;
  }

  .mt {
    margin-top: 1rem;
  }

  .text_center {
    text-align: center;
  }

  .float-right {
    float: right;
  }


  .modal_wrap{
    width: 100vw;
    height: 100vh;
    position: fixed;
    top: 0;
    left: 0;
    background: rgba(0,0,0,0.5);
    z-index: 9999999999;
  }
  .modal_wrap .modal_box{
    width: 400px;
    height: auto;
    background: url("../../assets/modal_bg.jpg") no-repeat center;
    background-size: cover;
    position: absolute;
    top: 50%;
    left: 50%;
    margin-left: -200px;
    margin-top: -100px;
    border-radius: 10px;
    padding: 10px;
  }
  .modal_wrap .modal_box .modal_box_close{
    font-size: 20px;
    position: absolute;
    top: 10px;
    right: 10px;
    cursor: pointer;
  }
  .modal_wrap .modal_box .modal_box_title{
    text-align: center;
    font-size: 18px;
    margin: 16px auto;
    color: #fff;
    border-bottom: 1px solid rgba(117, 116, 116,0.5);
    padding-bottom: 16px;
    width: 356px;
  }
  .modal_wrap .modal_box .modal_box_text{
    text-align: center;
    font-size: 14px;
    color: #fff;
    margin: 5px auto;
    width: 90%;
  }
  .modal_wrap .modal_box .btn_box{
    display: flex;
    flex-direction: row;
    justify-content: center;
    margin-top: 42px;
  }
  .modal_wrap .modal_box .btn_box span{
    display: inline-block;
    width: 80px;
    height: 30px;
    line-height: 30px;
    text-align: center;
    border: 1px solid #ccc;
    font-size: 14px;
    cursor: pointer;
    color: #fff;
  }
  .modal_wrap .modal_box .btn_box span:nth-child(2){
    background: #409EFF;
    color: #fff;
    border-color: #409EFF;
    margin-left: 15px;
  }
  .el-date-editor .el-range-separator{
  	width: 10% !important;
  }
</style>
