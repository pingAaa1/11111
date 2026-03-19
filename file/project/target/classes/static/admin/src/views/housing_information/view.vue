<template>
	<el-main class="bg edit_wrap comtable_e">
		<el-form ref="form" :model="form" status-icon label-width="120px" v-if="is_view()">
		<el-row class="row_ce"> 
							<el-col v-if="$check_field('get','property_users') || $check_field('add','property_users') || $check_field('set','property_users')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="物业用户" prop="property_users">
																					<div v-if="user_group !== '管理员'">
							{{ get_user_session_property_users(form['property_users']) }}
							<el-select v-if="(form['housing_information_id'] && $check_field('set','property_users')) || (!form['housing_information_id'] && $check_field('add','property_users'))" id="property_users" v-model="form['property_users']" :disabled="disabledObj['property_users_isDisabled']">
								<el-option v-for="o in list_user_property_users" :key="o['username']" :label="o['nickname'] + '-' + o['username']"
										   :value="o['user_id']">
								</el-option>
							</el-select>
							<el-select v-else-if="$check_field('get','property_users')" id="property_users" v-model="form['property_users']" :disabled="true">
								<el-option v-for="o in list_user_property_users" :key="o['username']" :label="o['nickname'] + '-' + o['username']"
										   :value="o['user_id']">
								</el-option>
							</el-select>
						</div>
						<el-select v-else id="property_users" v-model="form['property_users']" :disabled="disabledObj['property_users_isDisabled']">
							<el-option v-for="o in list_user_property_users" :key="o['username']" :label="o['nickname'] + '-' + o['username']"
									   :value="o['user_id']">
							</el-option>
						</el-select>
																</el-form-item>
			</el-col>
								<el-col v-if="$check_field('get','owner_user') || $check_field('add','owner_user') || $check_field('set','owner_user')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="业主用户" prop="owner_user">
																<el-select v-if="(form['housing_information_id'] && $check_field('set','owner_user')) || (!form['housing_information_id'] && $check_field('add','owner_user'))" id="owner_user" v-model="form['owner_user']" :disabled="disabledObj['owner_user_isDisabled']">
							<el-option v-for="o in list_user_owner_user" :key="o['username']" :label="o['nickname'] + '-' + o['username']"
									   :value="o['user_id']">
							</el-option>
						</el-select>
						<el-select v-else-if="$check_field('get','owner_user')" id="owner_user" v-model="form['owner_user']" :disabled="true">
							<el-option v-for="o in list_user_owner_user" :key="o['username']" :label="o['nickname'] + '-' + o['username']"
									   :value="o['user_id']">
							</el-option>
						</el-select>
											</el-form-item>
			</el-col>
								<el-col v-if="$check_field('get','tenant_user') || $check_field('add','tenant_user') || $check_field('set','tenant_user')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="租客用户" prop="tenant_user">
																<el-select v-if="(form['housing_information_id'] && $check_field('set','tenant_user')) || (!form['housing_information_id'] && $check_field('add','tenant_user'))" id="tenant_user" v-model="form['tenant_user']" :disabled="disabledObj['tenant_user_isDisabled']">
							<el-option v-for="o in list_user_tenant_user" :key="o['username']" :label="o['nickname'] + '-' + o['username']"
									   :value="o['user_id']">
							</el-option>
						</el-select>
						<el-select v-else-if="$check_field('get','tenant_user')" id="tenant_user" v-model="form['tenant_user']" :disabled="true">
							<el-option v-for="o in list_user_tenant_user" :key="o['username']" :label="o['nickname'] + '-' + o['username']"
									   :value="o['user_id']">
							</el-option>
						</el-select>
											</el-form-item>
			</el-col>
								<el-col v-if="$check_field('get','house_number') || $check_field('add','house_number') || $check_field('set','house_number')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="房屋号码" prop="house_number">
															<el-input id="house_number" v-model="form['house_number']" placeholder="请输入房屋号码"
							  v-if="(form['housing_information_id'] && $check_field('set','house_number')) || (!form['housing_information_id'] && $check_field('add','house_number'))" :disabled="disabledObj['house_number_isDisabled']"></el-input>
					<div v-else-if="$check_field('get','house_number')">{{form['house_number']}}</div>
											</el-form-item>
			</el-col>
								<el-col v-if="$check_field('get','type_of_house') || $check_field('add','type_of_house') || $check_field('set','type_of_house')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="房屋类型" prop="type_of_house">
											<el-select id="type_of_house" v-model="form['type_of_house']"						v-if="(form['housing_information_id'] && $check_field('set','type_of_house')) || (!form['housing_information_id'] && $check_field('add','type_of_house'))">
						<el-option v-for="o in list_type_of_house" :key="o['type_of_house']" :label="o['type_of_house']"
							:value="o['type_of_house']">
						</el-option>
					</el-select>
					<div v-else-if="$check_field('get','type_of_house')">{{form['type_of_house']}}</div>
							</el-form-item>
			</el-col>
								<el-col v-if="$check_field('get','location_of_house') || $check_field('add','location_of_house') || $check_field('set','location_of_house')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="房屋位置" prop="location_of_house">
															<el-input id="location_of_house" v-model="form['location_of_house']" placeholder="请输入房屋位置"
							  v-if="(form['housing_information_id'] && $check_field('set','location_of_house')) || (!form['housing_information_id'] && $check_field('add','location_of_house'))" :disabled="disabledObj['location_of_house_isDisabled']"></el-input>
					<div v-else-if="$check_field('get','location_of_house')">{{form['location_of_house']}}</div>
											</el-form-item>
			</el-col>
								<el-col v-if="$check_field('get','details_introduction') || $check_field('add','details_introduction') || $check_field('set','details_introduction')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="详情简介" prop="details_introduction">
											<el-input type="textarea" id="details_introduction" v-model="form['details_introduction']" placeholder="请输入详情简介"
						v-if="(form['housing_information_id'] && $check_field('set','details_introduction')) || (!form['housing_information_id'] && $check_field('add','details_introduction'))" :disabled="disabledObj['details_introduction_isDisabled']"></el-input>
					<div v-else-if="$check_field('get','details_introduction')">{{form['details_introduction']}}</div>
							</el-form-item>
			</el-col>
						
	
	
		
		
						<el-col :xs="24" :sm="12" :lg="8" class="el_form_item_warp" v-if="!form['source_user_id'] && 0 > 0">
			  <el-form-item label="报修限次">
				<el-input id="limit_times" v-model="form['owner_repair_limit_times']" placeholder="报修限制次数，0为不限"
						  v-if="$check_option('/housing_information/view','can_limits')"
				></el-input>
				<div v-else-if="$check_action('/housing_information/view','get')" v-html="form['owner_repair_limit_times']"></div>
			  </el-form-item>
			</el-col>
					<el-col :xs="24" :sm="12" :lg="8" class="el_form_item_warp" v-if="!form['source_user_id'] && 0 > 0">
			  <el-form-item label="报修限次">
				<el-input id="limit_times" v-model="form['tenant_repair_limit_times']" placeholder="报修限制次数，0为不限"
						  v-if="$check_option('/housing_information/view','can_limits')"
				></el-input>
				<div v-else-if="$check_action('/housing_information/view','get')" v-html="form['tenant_repair_limit_times']"></div>
			  </el-form-item>
			</el-col>
					<el-col :xs="24" :sm="12" :lg="8" class="el_form_item_warp" v-if="!form['source_user_id'] && 0 > 0">
			  <el-form-item label="投诉限次">
				<el-input id="limit_times" v-model="form['owner_complaints_limit_times']" placeholder="投诉限制次数，0为不限"
						  v-if="$check_option('/housing_information/view','can_limits')"
				></el-input>
				<div v-else-if="$check_action('/housing_information/view','get')" v-html="form['owner_complaints_limit_times']"></div>
			  </el-form-item>
			</el-col>
					<el-col :xs="24" :sm="12" :lg="8" class="el_form_item_warp" v-if="!form['source_user_id'] && 0 > 0">
			  <el-form-item label="投诉限次">
				<el-input id="limit_times" v-model="form['tenant_complaints_limit_times']" placeholder="投诉限制次数，0为不限"
						  v-if="$check_option('/housing_information/view','can_limits')"
				></el-input>
				<div v-else-if="$check_action('/housing_information/view','get')" v-html="form['tenant_complaints_limit_times']"></div>
			  </el-form-item>
			</el-col>
					<el-col :xs="24" :sm="12" :lg="8" class="el_form_item_warp" v-if="!form['source_user_id'] && 0 > 0">
			  <el-form-item label="发送费用限次">
				<el-input id="limit_times" v-model="form['property_costs_limit_times']" placeholder="发送费用限制次数，0为不限"
						  v-if="$check_option('/housing_information/view','can_limits')"
				></el-input>
				<div v-else-if="$check_action('/housing_information/view','get')" v-html="form['property_costs_limit_times']"></div>
			  </el-form-item>
			</el-col>
			
	
	
		
		
	
		</el-row>
			<el-col :xs="24" :sm="12" :lg="8" class="el_form_btn_warp">
				<el-form-item v-if="$check_action('/housing_information/view','set') || $check_action('/housing_information/view','add') || $check_option('/housing_information/table','examine')">
					<el-button type="primary" @click="submit()">提交</el-button>
					<el-button @click="cancel()">取消</el-button>
				</el-form-item>
				<el-form-item v-else>
					<el-button @click="cancel()">返回</el-button>
				</el-form-item>
			</el-col>

		</el-form>
	</el-main>
</template>

<script>
	import mixin from "@/mixins/page.js";
	export default {
		mixins: [mixin],
		data() {
			return {
				field: "housing_information_id",
				url_add: "~/api/housing_information/add?",
				url_set: "~/api/housing_information/set?",
				url_get_obj: "~/api/housing_information/get_obj?",
				url_upload: "~/api/housing_information/upload?",

				query: {
					"housing_information_id": 0,
				},

				form: {
								"property_users": 0, // 物业用户
										"owner_user": 0, // 业主用户
										"tenant_user": 0, // 租客用户
										"house_number":  '', // 房屋号码
										"type_of_house":  '', // 房屋类型
										"location_of_house":  '', // 房屋位置
										"details_introduction":  '', // 详情简介
											"housing_information_id": 0, // ID
													"owner_repair_limit_times": 0, // 报修限制次数
							"tenant_repair_limit_times": 0, // 报修限制次数
							"owner_complaints_limit_times": 0, // 投诉限制次数
							"tenant_complaints_limit_times": 0, // 投诉限制次数
							"property_costs_limit_times": 0, // 发送费用限制次数
												},
				disabledObj:{
								"property_users_isDisabled": false,
										"owner_user_isDisabled": false,
										"tenant_user_isDisabled": false,
										"house_number_isDisabled": false,
										"type_of_house_isDisabled": false,
										"location_of_house_isDisabled": false,
										"details_introduction_isDisabled": false,
										},

	
					// 用户列表
				list_user_property_users: [],
						// 用户组
				group_user_property_users: "",
					
					// 用户列表
				list_user_owner_user: [],
					
					// 用户列表
				list_user_tenant_user: [],
					
									// 房屋类型选项列表
				list_type_of_house: [""],
	
			
			
		
			}
		},
		methods: {

	
	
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
					/**
			 * 获取物业用户用户组
			 */
			async get_group_user_property_users() {
							this.form["property_users"] = this.user.user_id;
							var json = await this.$get("~/api/user_group/get_obj?name=物业用户");
				if(json.result && json.result.obj){
					this.group_user_property_users = json.result.obj;
				}
				else if(json.error){
					console.error(json.error);
				}
			},
			get_user_session_property_users(id){
				var _this = this;
				var user_id = {"user_id":id}
				var url = "~/api/"+_this.group_user_property_users.source_table+"/get_obj?"
				this.$get(url, user_id, function(res) {
					if (res.result && res.result.obj) {
						var arr = []
						for (let key in res.result.obj) {
							arr.push(key)
						}
						var arrForm = []
									for (let key in _this.form) {
							arrForm.push(key)
						}
												_this.form["property_users"] = id
									_this.disabledObj['property_users' + '_isDisabled'] = true
						for (var i=0;i<arr.length;i++){
						  if (arr[i]!=='examine_state' && arr[i]!=='examine_reply') {
							for (var j = 0; j < arrForm.length; j++) {
							  if (arr[i] === arrForm[j]) {
								if (arr[i] !== "property_users") {
			                      _this.form[arrForm[j]] = res.result.obj[arr[i]]
			                      _this.disabledObj[arrForm[j] + '_isDisabled'] = true
								  break;
								} else {
								  _this.disabledObj[arrForm[j] + '_isDisabled'] = true
								}
							  }
							}
						  }
						}
					}
				});
			},
					get_user_property_users(id){
				var obj = this.list_user_property_users.getObj({"user_id":id});
				var ret = "";
				if(obj){
					if(obj.nickname){
						ret = obj.nickname;}
					else{
						ret = obj.username;
					}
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
					if(obj.nickname){
						ret = obj.nickname;}
					else{
						ret = obj.username;
					}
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
					if(obj.nickname){
						ret = obj.nickname;}
					else{
						ret = obj.username;
					}
				}
				return ret;
			},
			
	
			
				/**
			 * 获取房屋类型列表
			 */
			
						async get_list_type_of_house() {
				var json = await this.$get("~/api/type_of_house/get_list?");
				if(json.result && json.result.list){
					this.list_type_of_house = json.result.list;
				}
				else if(json.error){
					console.error(json.error);
				}
			},
								
			
	
			
	
		
			/**
			 * 获取对象之前
			 * @param {Object} param
			 */
			get_obj_before(param) {
				var form = "";
																															
				if(this.form && form){
					Object.keys(this.form).forEach(key => {
						Object.keys(form).forEach(dbKey => {
							// if(dbKey === "charging_standard"){
							// 	this.form['charging_rules'] = form[dbKey];
							// 	this.disabledObj['charging_rules_isDisabled'] = true;
							// };
							if(key === dbKey){
								this.disabledObj[key+'_isDisabled'] = true;
								this.form[key] = form[dbKey]
							}
							if(dbKey === "source_table"){
								this.form['source_table'] = form[dbKey];
							}
							if(dbKey === "source_id"){
								this.form['source_id'] = form[dbKey];
							}
							if(dbKey === "source_user_id"){
								this.form['source_user_id'] = form[dbKey];
							}
						})
					})
				}
											$.db.del("form");

				return param;
			},

			/**
			 * 获取对象之后
			 * @param {Object} json
			 * @param {Object} func
			 */
			get_obj_after(json, func){
																																			

			},

																																																													async submit(param, func){
				if (!param) {
					param = this.form;
				}
						
				var pm = this.events("submit_before", Object.assign({}, param)) || param;
				var msg = await this.events("submit_check", pm);
				var ret;
				if (msg) {
					this.$toast(msg, 'danger');
				} else {
																																																									ret = this.events("submit_main", pm, func);
				}
				return ret;
			},
			
			/**
			 * 提交前验证事件
			 * @param {Object} 请求参数
			 * @return {String} 验证成功返回null, 失败返回错误提示
			 */
						submit_check(param) {
					
																																																																																			return null;
			},

			is_view(){
				// var bl = this.user_group == "管理员";
				var bl = false;

				if(!bl){
					bl = this.$check_action('/housing_information/table','add');
					console.log(bl ? "你有表格添加权限视作有添加权限" : "你没有表格添加权限");
				}
				if(!bl){
					bl = this.$check_action('/housing_information/table','set');
					console.log(bl ? "你有表格添加权限视作有修改权限" : "你没有表格修改权限");
				}
				if(!bl){
					bl = this.$check_action('/housing_information/view','add');
					console.log(bl ? "你有视图添加权限视作有添加权限" : "你没有视图添加权限");
				}
				if(!bl){
					bl = this.$check_action('/housing_information/view','set');
					console.log(bl ? "你有视图修改权限视作有修改权限" : "你没有视图修改权限");
				}
				if(!bl){
					bl = this.$check_action('/housing_information/view','get');
					console.log(bl ? "你有视图查询权限视作有查询权限" : "你没有视图查询权限");
				}

				console.log(bl ? "具有当前页面的查看权，请注意这不代表你有字段的查看权" : "无权查看当前页，请注意即便有字段查询权限没有页面查询权限也不行");

				return bl;
			},
			/**
			 * 上传文件
			 * @param {Object} param
			 */
			uploadimg(param) {
				this.uploadFile(param.file, "avatar");
			},

		},
		created() {
					this.get_list_user_property_users();
					this.get_group_user_property_users();
								this.get_list_user_owner_user();
								this.get_list_user_tenant_user();
									this.get_list_type_of_house();
								},
	}
</script>

<style>
	.avatar-uploader .el-upload {
		border: 1px dashed #d9d9d9;
		border-radius: 6px;
		cursor: pointer;
		position: relative;
		overflow: hidden;
	}

	.avatar-uploader .el-upload:hover {
		border-color: #409EFF;
	}

	.avatar-uploader-icon {
		font-size: 28px;
		color: #8c939d;
		width: 178px;
		height: 178px;
		line-height: 178px;
		text-align: center;
	}

	.avatar {
		width: 178px;
		height: 178px;
		display: block;
	}
	
	.img_multiple{
		overflow: hidden;
	}
	.img_multiple .img_block{
		float: left;
		margin-right: 5px;
		margin-bottom: 5px;
		position: relative;
	}
	.img_multiple .img_block img{
		height: 100px;
		width: auto;
	}
	.img_multiple .img_del{
		position: absolute;
		top: 5px;
		right: 5px;
		width: 20px;
		height: 20px;
		background: #0000008a;
		color: #fff;
		line-height: 20px;
		text-align: center;
		border-radius: 100%;
		cursor: pointer;
	}




	
</style>
