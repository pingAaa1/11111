<template>
	<div class="diy_edit page_enrollment_information" id="enrollment_information_edit">
		<div class='warp'>
			<div class='container'>
				<div class='row diy_edit_content_box'>
						<div v-if="$check_field('set','enrolled_user') || $check_field('add','enrolled_user') || $check_field('get','enrolled_user')" class="form-item col-12 col-md-6">
						<div class="diy_title">
							<span>
								报名用户:
							</span>
						</div>
						<div class="diy_field diy_down">
							<select id="form_enrolled_user" :disabled="disabledObj['enrolled_user_isDisabled']" v-model="form['enrolled_user']" v-if="(form['enrolled_user'] && $check_field('set','enrolled_user')) || (!form['enrolled_user'] && $check_field('add','enrolled_user'))" >
								<option v-for="o in list_user_enrolled_user" :value="o['user_id']">
									{{o['nickname'] + '-' + o['username']}}
								</option>
							</select>
							<span v-else-if="$check_field('get','enrolled_user')">{{ get_user_info("enrolled_user", form['enrolled_user']) }}</span>
						</div>
					</div>
							<div v-if="$check_field('set','event_name') || $check_field('add','event_name') || $check_field('get','event_name')" class="form-item col-12 col-md-6">
						<div class="diy_title">
							<span>
								活动名称:
							</span>
						</div>
								<!-- 文本 -->
									<div class="diy_field diy_text">
							<input type="text" id="form_event_name" v-model="form['event_name']" placeholder="请输入活动名称" v-if="(form['event_name'] && $check_field('set','event_name')) || (!form['event_name'] && $check_field('add','event_name'))"  :disabled="disabledObj['event_name_isDisabled']"/>
							<span v-else-if="$check_field('get','event_name')">{{ form['event_name'] }}</span>
						</div>
										</div>
							<div v-if="$check_field('set','activity_type') || $check_field('add','activity_type') || $check_field('get','activity_type')" class="form-item col-12 col-md-6">
						<div class="diy_title">
							<span>
								活动类型:
							</span>
						</div>
								<!-- 文本 -->
									<div class="diy_field diy_text">
							<input type="text" id="form_activity_type" v-model="form['activity_type']" placeholder="请输入活动类型" v-if="(form['activity_type'] && $check_field('set','activity_type')) || (!form['activity_type'] && $check_field('add','activity_type'))"  :disabled="disabledObj['activity_type_isDisabled']"/>
							<span v-else-if="$check_field('get','activity_type')">{{ form['activity_type'] }}</span>
						</div>
										</div>
							<div v-if="$check_field('set','registration_time') || $check_field('add','registration_time') || $check_field('get','registration_time')" class="form-item col-12 col-md-6">
						<div class="diy_title">
							<span>
								报名时间:
							</span>
						</div>
								<!-- 日长 -->
						<div class="diy_field diy_datetime">
							<input type="datetime-local" :disabled="disabledObj['registration_time_isDisabled']" id="form_registration_time" v-model="form['registration_time']" placeholder="请输入报名时间" v-if="(form['registration_time'] && $check_field('set','registration_time')) || (!form['registration_time'] && $check_field('add','registration_time'))" />
							<span v-else-if="$check_field('get','registration_time')">{{ form['registration_time'] }}</span>
						</div>
							</div>
							<div v-if="$check_field('set','number_of_enrolment') || $check_field('add','number_of_enrolment') || $check_field('get','number_of_enrolment')" class="form-item col-12 col-md-6">
						<div class="diy_title">
							<span>
								报名人数:
							</span>
						</div>
								<!-- 数字 -->
						<div class="diy_field diy_number">
							<input type="number" id="form_number_of_enrolment" v-model.number="form['number_of_enrolment']" placeholder="请输入报名人数" v-if="(form['number_of_enrolment'] && $check_field('set','number_of_enrolment')) || (!form['number_of_enrolment'] && $check_field('add','number_of_enrolment'))" :disabled="disabledObj['number_of_enrolment_isDisabled']" />
							<span v-else-if="$check_field('get','number_of_enrolment')">{{ form['number_of_enrolment'] }}</span>
						</div>
							</div>
							<div v-if="$check_field('set','registration_remarks') || $check_field('add','registration_remarks') || $check_field('get','registration_remarks')" class="form-item col-12 col-md-6">
						<div class="diy_title">
							<span>
								报名备注:
							</span>
						</div>
								<!-- 多文本 -->
						<div class="diy_field diy_desc">
							<textarea id="form_registration_remarks" v-model="form['registration_remarks']" v-if="(form['registration_remarks'] && $check_field('set','registration_remarks')) || (!form['registration_remarks'] && $check_field('add','registration_remarks'))" :disabled="disabledObj['registration_remarks_isDisabled']" />
							<span v-else-if="$check_field('get','registration_remarks')">{{ form['registration_remarks'] }}</span>
						</div>
							</div>
	


					<div v-if="$check_examine()" class="form-item col-12 col-md-6">
						<div class="diy_title">
							<span>
								审核状态:
							</span>
						</div>
						<div class="diy_field diy_select" v-if="$check_action('/enrollment_information/edit','examine')">
							<!--<span> {{ form['examine_state'] }} </span>-->
							<select v-model="form['examine_state']">
								<option value="未审核">
									未审核
								</option>
								<option value="已通过">
									已通过
								</option>
								<option value="未通过">
									未通过
								</option>
							</select>
						</div>
						<div class="diy_field diy_text" v-else>
							<span>
								{{ form['examine_state'] }}
							</span>
						</div>
					</div>
					<div v-if="$check_examine()" class="form-item col-12 col-md-6">
						<div class="diy_title">
							<span>
								审核回复:
							</span>
						</div>
						<div class="diy_field diy_desc" v-if="$check_action('/enrollment_information/edit','examine')">
							<textarea v-model="form['examine_reply']"></textarea>
						</div>
						<div class="diy_field diy_text" v-else>
							<span>
								{{ form['examine_reply'] }}
							</span>
						</div>
					</div>


				</div>
				<div class="diy_edit_submit_box row">
					<div class="col-12">
						<div class="btn_box">
							<button class="btn_submit" @click="submit()">提交</button>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
</template>

<script>
	import mixin from "@/mixins/page.js";
	export default {
		mixins: [mixin],
		components: {},
		data() {
			return {
				url_get_obj: "~/api/enrollment_information/get_obj?",
				url_add: "~/api/enrollment_information/add?",
				url_set: "~/api/enrollment_information/set?",

				// 登录权限
				oauth: {
					"signIn": true,
					"user_group": []
				},

				// 查询条件
				query: {
						"enrolled_user": 0,
							"event_name": "",
							"activity_type": "",
							"registration_time": "",
							"number_of_enrolment": 0,
							"registration_remarks": "",
						"enrollment_information_id": 0,
				},

				obj: {
						"enrolled_user": 0, // 报名用户
							"event_name":  '', // 活动名称
							"activity_type":  '', // 活动类型
							"registration_time": new Date().getTime(),
							"number_of_enrolment":  0, // 报名人数
							"registration_remarks":  '', // 报名备注
						"examine_state": "未审核",
					"examine_reply": "",
					"enrollment_information_id": 0,
				},

				// 表单字段
				form: {
						"enrolled_user": 0, // 报名用户
							"event_name":  '', // 活动名称
							"activity_type":  '', // 活动类型
							"registration_time": new Date().getTime(),
							"number_of_enrolment":  0, // 报名人数
							"registration_remarks":  '', // 报名备注
						"examine_state": "未审核",
					"examine_reply": "",
					"enrollment_information_id": 0,
				},
				disabledObj:{
						"enrolled_user_isDisabled": false,
							"event_name_isDisabled": false,
							"activity_type_isDisabled": false,
							"registration_time_isDisabled": false,
									"registration_remarks_isDisabled": false,
					},

						// 用户列表
				list_user_enrolled_user: [],
																	
				// ID字段
				field: "enrollment_information_id",

			}
		},
		methods: {
																																																						formatDateValue(value) {
		  const date = new Date(value);
		  return `${date.getFullYear()}-${(date.getMonth() + 1).toString().padStart(2, '0')}-${date.getDate().toString().padStart(2, '0')}`;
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
					async get_user_session_enrolled_user(){
				var _this = this;
				var json = await this.$get("~/api/user_group/get_obj?name=业主用户");
				if(json.result && json.result.obj){
					var source_table = json.result.obj.source_table;
					var user_id = _this.$store.state.user.user_id;
					if (user_id){
						var url = "~/api/"+source_table+"/get_obj?"
						this.$get(url, {"user_id":_this.$store.state.user.user_id}, function(res) {
							if (res.result && res.result.obj) {
								var arr = []
								for (let key in res.result.obj) {
									arr.push(key)
								}
								var arrForm = []
								for (let key in _this.form) {
									arrForm.push(key)
								}
								_this.form["enrolled_user"] = user_id
								_this.disabledObj['enrolled_user' + '_isDisabled'] = true
								for (var i=0;i<arr.length;i++){
                  if (arr[i]!=='examine_state' && arr[i]!=='examine_reply') {
                    for (var j = 0; j < arrForm.length; j++) {
                      if (arr[i] === arrForm[j]) {
                        if (arr[i] !== "enrolled_user") {
                          _this.form[arrForm[j]] = res.result.obj[arr[i]]
                          _this.disabledObj[arrForm[j] + '_isDisabled'] = true
                          break;
                        }
                      }
                    }
                  }
								}
							}
						});
					}
				}
				else if(json.error){
					console.error(json.error);
				}
			},
	
				
				
				
				
				
		  		get_user_info(name,id){
				var obj = null;
  				  if (name == 'enrolled_user'){
					  obj = this.list_user_enrolled_user.getObj({"user_id":id});
				  }
            				var ret = "";
				if(obj){
				  ret = obj.nickname+"-"+obj.username;
				}
				return ret;
			},
			/**
			 * 修改文件
			 * @param { Object } files 上传文件对象
			 * @param { String } str 表单的属性名
			 */
			change_file(files, str) {
				var form = new FormData();
				form.append("file", files[0]);
				this.$post("~/api/enrollment_information/upload?", form, (res) => {
					if (res.result) {
						this.form[str] = res.result.url;
					} else if (res.error) {
						this.$toast(res.error.message);
					}
				});
			},
			
			/**
			 * 修改文件
			 * @param { Object } files 上传文件对象
			 * @param { String } str 表单的属性名
			 */
			change_file_multiple(files, str) {
				let _this = this;
				var form = new FormData();
				for (var i = 0; i < files.length; i++) {
					form.set("file", files[i]);
					_this.$post("~/api/enrollment_information/upload?", form, (res) => {
						if (res.result) {
							if (_this.form[str].length > 0) {
								_this.form[str].push(res.result.url);
							} else {
								_this.form[str] = [res.result.url];
							}
						} else if (res.error) {
							_this.$toast(res.error.message);
						}
					});
				}
			},

			/**
			 * 获取对象后获取缓存表单
			 * @param {Object} json
			 * @param {Object} func
			 */
			get_obj_before(param){
				var form = $.db.get("form");
				// if (form) {
        //   delete(form.examine_state)
        //   delete(form.examine_reply)
        //   this.obj = $.push(this.obj ,form);
				// 	this.form = $.push(this.form ,form);
				// }
				// var arr = []
				// for (let key in form) {
				// 	arr.push(key)
				// }
				// for (var i=0;i<arr.length;i++){
				// 	this.disabledObj[arr[i] + '_isDisabled'] = true
				// }
        if (form) {
          var arr = []
          for (let key in form) {
            arr.push(key)
          }
          var arrForm = []
          for (let key in this.form) {
            arrForm.push(key)
          }
          for (var i=0;i<arr.length;i++){
            if (arr[i]!=='examine_state' && arr[i]!=='examine_reply') {
              for (var j = 0; j < arrForm.length; j++) {
                if (arrForm[j] === arr[i]) {
                  this.form[arrForm[j]] = form[arr[i]]
                  this.obj[arrForm[j]] = form[arr[i]]
                  this.disabledObj[arrForm[j] + '_isDisabled'] = true
                  break;
                }
              }
			  if(arr[i] === "source_table"){
			  	this.form['source_table'] = form[arr[i]]
			  }
			  if(arr[i] === "source_id"){
			  	this.form['source_id'] = form[arr[i]]
			  }
			  if(arr[i] === "source_user_id"){
			  	this.form['source_user_id'] = form[arr[i]]
			  }
            }
          }
        }
										        if (this.form["registration_time"] && JSON.stringify(this.form["registration_time"]).indexOf("-")===-1) {
          this.form["registration_time"] = this.$toTime(parseInt(this.form["registration_time"]), "yyyy-MM-ddThh:mm")
        }
									
        $.db.del("form");
				return param;
			},

			/**
			 * 获取对象后获取缓存表单
			 * @param {Object} json
			 * @param {Object} func
			 */
			get_obj_after(json ,func){
				// var form = $.db.get("form");
				// var obj = Object.assign({} ,form ,this.obj);
				// if (obj) {
        //   delete(obj.examine_state)
        //   delete(obj.examine_reply)
				// 	this.obj = $.push(this.obj ,obj);
				// }
				// if (form) {
        //   delete(form.examine_state)
        //   delete(form.examine_reply)
				// 	this.form = $.push(this.form ,form);
				// }

				if(func){
					func(json);
				}
			},

		},
		created() {
					this.get_user_session_enrolled_user();
					this.get_list_user_enrolled_user();
																		},
	}
</script>

<style>
	.diy_compute{
		line-height: 40px;
	}
	.diy_field.diy_img_multiple{
		margin: 0;
	}
	.diy_field.diy_img_multiple div{
		float: left;
		position: relative;
		margin: 0 10px 10px 0;
	}
	.diy_field.diy_img_multiple img{
		height: 100px;
		width: auto;
	}
	.diy_field.diy_img_multiple span{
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
