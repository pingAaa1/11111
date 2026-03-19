<template>
	<el-main class="bg edit_wrap comtable_e">
		<el-form ref="form" :model="form" status-icon label-width="120px" v-if="is_view()">
		<el-row class="row_ce"> 
							<el-col v-if="$check_field('get','property_users') || $check_field('add','property_users') || $check_field('set','property_users')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="物业用户" prop="property_users">
																<el-select v-if="(form['tenant_repair_id'] && $check_field('set','property_users')) || (!form['tenant_repair_id'] && $check_field('add','property_users'))" id="property_users" v-model="form['property_users']" :disabled="disabledObj['property_users_isDisabled']">
							<el-option v-for="o in list_user_property_users" :key="o['username']" :label="o['nickname'] + '-' + o['username']"
									   :value="o['user_id']">
							</el-option>
						</el-select>
						<el-select v-else-if="$check_field('get','property_users')" id="property_users" v-model="form['property_users']" :disabled="true">
							<el-option v-for="o in list_user_property_users" :key="o['username']" :label="o['nickname'] + '-' + o['username']"
									   :value="o['user_id']">
							</el-option>
						</el-select>
											</el-form-item>
			</el-col>
								<el-col v-if="$check_field('get','tenant_user') || $check_field('add','tenant_user') || $check_field('set','tenant_user')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="租客用户" prop="tenant_user">
																					<div v-if="user_group !== '管理员'">
							{{ get_user_session_tenant_user(form['tenant_user']) }}
							<el-select v-if="(form['tenant_repair_id'] && $check_field('set','tenant_user')) || (!form['tenant_repair_id'] && $check_field('add','tenant_user'))" id="tenant_user" v-model="form['tenant_user']" :disabled="disabledObj['tenant_user_isDisabled']">
								<el-option v-for="o in list_user_tenant_user" :key="o['username']" :label="o['nickname'] + '-' + o['username']"
										   :value="o['user_id']">
								</el-option>
							</el-select>
							<el-select v-else-if="$check_field('get','tenant_user')" id="tenant_user" v-model="form['tenant_user']" :disabled="true">
								<el-option v-for="o in list_user_tenant_user" :key="o['username']" :label="o['nickname'] + '-' + o['username']"
										   :value="o['user_id']">
								</el-option>
							</el-select>
						</div>
						<el-select v-else id="tenant_user" v-model="form['tenant_user']" :disabled="disabledObj['tenant_user_isDisabled']">
							<el-option v-for="o in list_user_tenant_user" :key="o['username']" :label="o['nickname'] + '-' + o['username']"
									   :value="o['user_id']">
							</el-option>
						</el-select>
																</el-form-item>
			</el-col>
								<el-col v-if="$check_field('get','house_number') || $check_field('add','house_number') || $check_field('set','house_number')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="房屋号码" prop="house_number">
															<el-input id="house_number" v-model="form['house_number']" placeholder="请输入房屋号码"
							  v-if="(form['tenant_repair_id'] && $check_field('set','house_number')) || (!form['tenant_repair_id'] && $check_field('add','house_number'))" :disabled="disabledObj['house_number_isDisabled']"></el-input>
					<div v-else-if="$check_field('get','house_number')">{{form['house_number']}}</div>
											</el-form-item>
			</el-col>
								<el-col v-if="$check_field('get','type_of_house') || $check_field('add','type_of_house') || $check_field('set','type_of_house')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="房屋类型" prop="type_of_house">
															<el-input id="type_of_house" v-model="form['type_of_house']" placeholder="请输入房屋类型"
							  v-if="(form['tenant_repair_id'] && $check_field('set','type_of_house')) || (!form['tenant_repair_id'] && $check_field('add','type_of_house'))" :disabled="disabledObj['type_of_house_isDisabled']"></el-input>
					<div v-else-if="$check_field('get','type_of_house')">{{form['type_of_house']}}</div>
											</el-form-item>
			</el-col>
								<el-col v-if="$check_field('get','location_of_house') || $check_field('add','location_of_house') || $check_field('set','location_of_house')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="房屋位置" prop="location_of_house">
															<el-input id="location_of_house" v-model="form['location_of_house']" placeholder="请输入房屋位置"
							  v-if="(form['tenant_repair_id'] && $check_field('set','location_of_house')) || (!form['tenant_repair_id'] && $check_field('add','location_of_house'))" :disabled="disabledObj['location_of_house_isDisabled']"></el-input>
					<div v-else-if="$check_field('get','location_of_house')">{{form['location_of_house']}}</div>
											</el-form-item>
			</el-col>
								<el-col v-if="$check_field('get','repair_time') || $check_field('add','repair_time') || $check_field('set','repair_time')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="报修时间" prop="repair_time">
											<el-date-picker :disabled="disabledObj['repair_time_isDisabled']" v-if="(form['tenant_repair_id'] && $check_field('set','repair_time')) || (!form['tenant_repair_id'] && $check_field('add','repair_time'))" id="repair_time"
						v-model="form['repair_time']" type="datetime" placeholder="选择日期时间">
					</el-date-picker>
					<div v-else-if="$check_field('get','repair_time')">{{form['repair_time']}}</div>
							</el-form-item>
			</el-col>
								<el-col v-if="$check_field('get','remarks_for_repair') || $check_field('add','remarks_for_repair') || $check_field('set','remarks_for_repair')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="报修备注" prop="remarks_for_repair">
											<el-input type="textarea" id="remarks_for_repair" v-model="form['remarks_for_repair']" placeholder="请输入报修备注"
						v-if="(form['tenant_repair_id'] && $check_field('set','remarks_for_repair')) || (!form['tenant_repair_id'] && $check_field('add','remarks_for_repair'))" :disabled="disabledObj['remarks_for_repair_isDisabled']"></el-input>
					<div v-else-if="$check_field('get','remarks_for_repair')">{{form['remarks_for_repair']}}</div>
							</el-form-item>
			</el-col>
								<el-col v-if="$check_field('get','repair_status') || $check_field('add','repair_status') || $check_field('set','repair_status')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="报修状态" prop="repair_status">
											<el-select id="repair_status" v-model="form['repair_status']"
						v-if="(form['tenant_repair_id'] && $check_field('set','repair_status')) || (!form['tenant_repair_id'] && $check_field('add','repair_status'))">
						<el-option v-for="o in list_repair_status" :key="o" :label="o" :value="o">
						</el-option>
					</el-select>
					<div v-else-if="$check_field('get','repair_status')">{{form['repair_status']}}</div>
							</el-form-item>
			</el-col>
								<el-col :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="审核状态" prop="examine_state">
					<el-select id="examine_state" v-model="form['examine_state']"
						v-if="(form['examine_state'] && $check_examine()) || (!form['examine_state'] && $check_examine())" :disabled="true">
						<el-option key="未审核" label="未审核" value="未审核"></el-option>
						<el-option key="已通过" label="已通过" value="已通过"></el-option>
						<el-option key="未通过" label="未通过" value="未通过"></el-option>
					</el-select>
					<div v-else>{{form["examine_state"]}}</div>
				</el-form-item>
			</el-col>
					<el-col :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="审核回复" prop="examine_reply">
					<el-input id="examine_reply" v-model="form['examine_reply']" placeholder="请输入审核回复"
						v-if="(form['examine_reply'] && $check_examine()) || (!form['examine_reply'] && $check_examine())" :disabled="true"></el-input>
					<div v-else>{{form["examine_reply"]}}</div>
				</el-form-item>
			</el-col>
	
	
	
		
		
	
	
	
		
		
	
		</el-row>
			<el-col :xs="24" :sm="12" :lg="8" class="el_form_btn_warp">
				<el-form-item v-if="$check_action('/tenant_repair/view','set') || $check_action('/tenant_repair/view','add') || $check_option('/tenant_repair/table','examine')">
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
				field: "tenant_repair_id",
				url_add: "~/api/tenant_repair/add?",
				url_set: "~/api/tenant_repair/set?",
				url_get_obj: "~/api/tenant_repair/get_obj?",
				url_upload: "~/api/tenant_repair/upload?",

				query: {
					"tenant_repair_id": 0,
				},

				form: {
								"property_users": 0, // 物业用户
										"tenant_user": 0, // 租客用户
										"house_number":  '', // 房屋号码
										"type_of_house":  '', // 房屋类型
										"location_of_house":  '', // 房屋位置
										"repair_time":  '', // 报修时间
										"remarks_for_repair":  '', // 报修备注
										"repair_status":  '', // 报修状态
									"examine_state": "未审核",
							"examine_reply": "",
							"tenant_repair_id": 0, // ID
															},
				disabledObj:{
								"property_users_isDisabled": false,
										"tenant_user_isDisabled": false,
										"house_number_isDisabled": false,
										"type_of_house_isDisabled": false,
										"location_of_house_isDisabled": false,
										"repair_time_isDisabled": false,
										"remarks_for_repair_isDisabled": false,
										"repair_status_isDisabled": false,
										},

	
					// 用户列表
				list_user_property_users: [],
					
					// 用户列表
				list_user_tenant_user: [],
						// 用户组
				group_user_tenant_user: "",
					
			
			
			
			
									// 报修状态选项列表
				list_repair_status: ['未维修','维修中','已维修'],
	
		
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
					/**
			 * 获取租客用户用户组
			 */
			async get_group_user_tenant_user() {
							this.form["tenant_user"] = this.user.user_id;
							var json = await this.$get("~/api/user_group/get_obj?name=租客用户");
				if(json.result && json.result.obj){
					this.group_user_tenant_user = json.result.obj;
				}
				else if(json.error){
					console.error(json.error);
				}
			},
			get_user_session_tenant_user(id){
				var _this = this;
				var user_id = {"user_id":id}
				var url = "~/api/"+_this.group_user_tenant_user.source_table+"/get_obj?"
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
												_this.form["tenant_user"] = id
									_this.disabledObj['tenant_user' + '_isDisabled'] = true
						for (var i=0;i<arr.length;i++){
						  if (arr[i]!=='examine_state' && arr[i]!=='examine_reply') {
							for (var j = 0; j < arrForm.length; j++) {
							  if (arr[i] === arrForm[j]) {
								if (arr[i] !== "tenant_user") {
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
			 * 获取对象之前
			 * @param {Object} param
			 */
			get_obj_before(param) {
				var form = "";
													// 获取缓存数据附加
				form = $.db.get("form");
						if(form != null){
					if("examine_state" in form){
						delete form.examine_state
					}
								if("examine_reply" in form){
						delete form.examine_reply
					}
							}
									$.push(this.form ,form);
																											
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
						        if (this.form["repair_time"] && JSON.stringify(this.form["repair_time"]).indexOf("-")===-1){
            this.form["repair_time"] = this.$toTime(parseInt(this.form["repair_time"]),"yyyy-MM-dd hh:mm:ss")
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
																														if(this.form["repair_time"]=="0000-00-00 00:00:00"){
				  this.form["repair_time"] = null;
				}
				if(parseInt(this.form["repair_time"]) > 9999){
					this.form["repair_time"] = this.$toTime(parseInt(this.form["repair_time"]),"yyyy-MM-dd hh:mm:ss")
				}
															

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
					
																																																														if (!param.repair_time){
					return "报修时间不能为空";
				}
																																						return null;
			},

			is_view(){
				// var bl = this.user_group == "管理员";
				var bl = false;

				if(!bl){
					bl = this.$check_action('/tenant_repair/table','add');
					console.log(bl ? "你有表格添加权限视作有添加权限" : "你没有表格添加权限");
				}
				if(!bl){
					bl = this.$check_action('/tenant_repair/table','set');
					console.log(bl ? "你有表格添加权限视作有修改权限" : "你没有表格修改权限");
				}
				if(!bl){
					bl = this.$check_action('/tenant_repair/view','add');
					console.log(bl ? "你有视图添加权限视作有添加权限" : "你没有视图添加权限");
				}
				if(!bl){
					bl = this.$check_action('/tenant_repair/view','set');
					console.log(bl ? "你有视图修改权限视作有修改权限" : "你没有视图修改权限");
				}
				if(!bl){
					bl = this.$check_action('/tenant_repair/view','get');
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
								this.get_list_user_tenant_user();
					this.get_group_user_tenant_user();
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
