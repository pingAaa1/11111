<template>
	<el-main class="bg edit_wrap comtable_e">
		<el-form ref="form" :model="form" status-icon label-width="120px" v-if="is_view()">
		<el-row class="row_ce"> 
							<el-col v-if="$check_field('get','enrolled_user') || $check_field('add','enrolled_user') || $check_field('set','enrolled_user')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="报名用户" prop="enrolled_user">
																					<div v-if="user_group !== '管理员'">
							{{ get_user_session_enrolled_user(form['enrolled_user']) }}
							<el-select v-if="(form['enrollment_information_id'] && $check_field('set','enrolled_user')) || (!form['enrollment_information_id'] && $check_field('add','enrolled_user'))" id="enrolled_user" v-model="form['enrolled_user']" :disabled="disabledObj['enrolled_user_isDisabled']">
								<el-option v-for="o in list_user_enrolled_user" :key="o['username']" :label="o['nickname'] + '-' + o['username']"
										   :value="o['user_id']">
								</el-option>
							</el-select>
							<el-select v-else-if="$check_field('get','enrolled_user')" id="enrolled_user" v-model="form['enrolled_user']" :disabled="true">
								<el-option v-for="o in list_user_enrolled_user" :key="o['username']" :label="o['nickname'] + '-' + o['username']"
										   :value="o['user_id']">
								</el-option>
							</el-select>
						</div>
						<el-select v-else id="enrolled_user" v-model="form['enrolled_user']" :disabled="disabledObj['enrolled_user_isDisabled']">
							<el-option v-for="o in list_user_enrolled_user" :key="o['username']" :label="o['nickname'] + '-' + o['username']"
									   :value="o['user_id']">
							</el-option>
						</el-select>
																</el-form-item>
			</el-col>
								<el-col v-if="$check_field('get','event_name') || $check_field('add','event_name') || $check_field('set','event_name')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="活动名称" prop="event_name">
															<el-input id="event_name" v-model="form['event_name']" placeholder="请输入活动名称"
							  v-if="(form['enrollment_information_id'] && $check_field('set','event_name')) || (!form['enrollment_information_id'] && $check_field('add','event_name'))" :disabled="disabledObj['event_name_isDisabled']"></el-input>
					<div v-else-if="$check_field('get','event_name')">{{form['event_name']}}</div>
											</el-form-item>
			</el-col>
								<el-col v-if="$check_field('get','activity_type') || $check_field('add','activity_type') || $check_field('set','activity_type')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="活动类型" prop="activity_type">
															<el-input id="activity_type" v-model="form['activity_type']" placeholder="请输入活动类型"
							  v-if="(form['enrollment_information_id'] && $check_field('set','activity_type')) || (!form['enrollment_information_id'] && $check_field('add','activity_type'))" :disabled="disabledObj['activity_type_isDisabled']"></el-input>
					<div v-else-if="$check_field('get','activity_type')">{{form['activity_type']}}</div>
											</el-form-item>
			</el-col>
								<el-col v-if="$check_field('get','registration_time') || $check_field('add','registration_time') || $check_field('set','registration_time')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="报名时间" prop="registration_time">
											<el-date-picker :disabled="disabledObj['registration_time_isDisabled']" v-if="(form['enrollment_information_id'] && $check_field('set','registration_time')) || (!form['enrollment_information_id'] && $check_field('add','registration_time'))" id="registration_time"
						v-model="form['registration_time']" type="datetime" placeholder="选择日期时间">
					</el-date-picker>
					<div v-else-if="$check_field('get','registration_time')">{{form['registration_time']}}</div>
							</el-form-item>
			</el-col>
								<el-col v-if="$check_field('get','number_of_enrolment') || $check_field('add','number_of_enrolment') || $check_field('set','number_of_enrolment')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="报名人数" prop="number_of_enrolment">
											<el-input-number id="number_of_enrolment" v-model.number="form['number_of_enrolment']"
						v-if="(form['enrollment_information_id'] && $check_field('set','number_of_enrolment')) || (!form['enrollment_information_id'] && $check_field('add','number_of_enrolment'))" :disabled="disabledObj['number_of_enrolment_isDisabled']"></el-input-number>
					<div v-else-if="$check_field('get','number_of_enrolment')">{{form['number_of_enrolment']}}</div>
							</el-form-item>
			</el-col>
								<el-col v-if="$check_field('get','registration_remarks') || $check_field('add','registration_remarks') || $check_field('set','registration_remarks')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="报名备注" prop="registration_remarks">
											<el-input type="textarea" id="registration_remarks" v-model="form['registration_remarks']" placeholder="请输入报名备注"
						v-if="(form['enrollment_information_id'] && $check_field('set','registration_remarks')) || (!form['enrollment_information_id'] && $check_field('add','registration_remarks'))" :disabled="disabledObj['registration_remarks_isDisabled']"></el-input>
					<div v-else-if="$check_field('get','registration_remarks')">{{form['registration_remarks']}}</div>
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
				<el-form-item v-if="$check_action('/enrollment_information/view','set') || $check_action('/enrollment_information/view','add') || $check_option('/enrollment_information/table','examine')">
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
				field: "enrollment_information_id",
				url_add: "~/api/enrollment_information/add?",
				url_set: "~/api/enrollment_information/set?",
				url_get_obj: "~/api/enrollment_information/get_obj?",
				url_upload: "~/api/enrollment_information/upload?",

				query: {
					"enrollment_information_id": 0,
				},

				form: {
								"enrolled_user": 0, // 报名用户
										"event_name":  '', // 活动名称
										"activity_type":  '', // 活动类型
										"registration_time":  '', // 报名时间
										"number_of_enrolment":  0, // 报名人数
										"registration_remarks":  '', // 报名备注
									"examine_state": "未审核",
							"examine_reply": "",
							"enrollment_information_id": 0, // ID
															},
				disabledObj:{
								"enrolled_user_isDisabled": false,
										"event_name_isDisabled": false,
										"activity_type_isDisabled": false,
										"registration_time_isDisabled": false,
					          			"number_of_enrolment_isDisabled": false,
										"registration_remarks_isDisabled": false,
										},

	
					// 用户列表
				list_user_enrolled_user: [],
						// 用户组
				group_user_enrolled_user: "",
					
			
			
			
			
		
			}
		},
		methods: {

	
	
				/**
			 * 获取业主用户用户列表
			 */
			async get_list_user_enrolled_user() {
                var json = await this.$get("~/api/user/get_list?user_group=业主用户");
                if(json.result && json.result.list){
                    this.list_user_enrolled_user = json.result.list;
                }
                else if(json.error){
                    console.error(json.error);
                }
			},
					/**
			 * 获取业主用户用户组
			 */
			async get_group_user_enrolled_user() {
							this.form["enrolled_user"] = this.user.user_id;
							var json = await this.$get("~/api/user_group/get_obj?name=业主用户");
				if(json.result && json.result.obj){
					this.group_user_enrolled_user = json.result.obj;
				}
				else if(json.error){
					console.error(json.error);
				}
			},
			get_user_session_enrolled_user(id){
				var _this = this;
				var user_id = {"user_id":id}
				var url = "~/api/"+_this.group_user_enrolled_user.source_table+"/get_obj?"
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
												_this.form["enrolled_user"] = id
									_this.disabledObj['enrolled_user' + '_isDisabled'] = true
						for (var i=0;i<arr.length;i++){
						  if (arr[i]!=='examine_state' && arr[i]!=='examine_reply') {
							for (var j = 0; j < arrForm.length; j++) {
							  if (arr[i] === arrForm[j]) {
								if (arr[i] !== "enrolled_user") {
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
					get_user_enrolled_user(id){
				var obj = this.list_user_enrolled_user.getObj({"user_id":id});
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
				        if (this.form["registration_time"] && JSON.stringify(this.form["registration_time"]).indexOf("-")===-1){
            this.form["registration_time"] = this.$toTime(parseInt(this.form["registration_time"]),"yyyy-MM-dd hh:mm:ss")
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
																				if(this.form["registration_time"]=="0000-00-00 00:00:00"){
				  this.form["registration_time"] = null;
				}
				if(parseInt(this.form["registration_time"]) > 9999){
					this.form["registration_time"] = this.$toTime(parseInt(this.form["registration_time"]),"yyyy-MM-dd hh:mm:ss")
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
					
																																								if (!param.registration_time){
					return "报名时间不能为空";
				}
																																						return null;
			},

			is_view(){
				// var bl = this.user_group == "管理员";
				var bl = false;

				if(!bl){
					bl = this.$check_action('/enrollment_information/table','add');
					console.log(bl ? "你有表格添加权限视作有添加权限" : "你没有表格添加权限");
				}
				if(!bl){
					bl = this.$check_action('/enrollment_information/table','set');
					console.log(bl ? "你有表格添加权限视作有修改权限" : "你没有表格修改权限");
				}
				if(!bl){
					bl = this.$check_action('/enrollment_information/view','add');
					console.log(bl ? "你有视图添加权限视作有添加权限" : "你没有视图添加权限");
				}
				if(!bl){
					bl = this.$check_action('/enrollment_information/view','set');
					console.log(bl ? "你有视图修改权限视作有修改权限" : "你没有视图修改权限");
				}
				if(!bl){
					bl = this.$check_action('/enrollment_information/view','get');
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
					this.get_list_user_enrolled_user();
					this.get_group_user_enrolled_user();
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
