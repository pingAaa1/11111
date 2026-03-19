<template>
	<el-main class="bg edit_wrap comtable_e">
		<el-form ref="form" :model="form" status-icon label-width="120px" v-if="is_view()">
		<el-row class="row_ce"> 
							<el-col v-if="$check_field('get','event_name') || $check_field('add','event_name') || $check_field('set','event_name')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="活动名称" prop="event_name">
															<el-input id="event_name" v-model="form['event_name']" placeholder="请输入活动名称"
							  v-if="(form['community_activities_id'] && $check_field('set','event_name')) || (!form['community_activities_id'] && $check_field('add','event_name'))" :disabled="disabledObj['event_name_isDisabled']"></el-input>
					<div v-else-if="$check_field('get','event_name')">{{form['event_name']}}</div>
											</el-form-item>
			</el-col>
								<el-col v-if="$check_field('get','activity_type') || $check_field('add','activity_type') || $check_field('set','activity_type')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="活动类型" prop="activity_type">
											<el-select id="activity_type" v-model="form['activity_type']"						v-if="(form['community_activities_id'] && $check_field('set','activity_type')) || (!form['community_activities_id'] && $check_field('add','activity_type'))">
						<el-option v-for="o in list_activity_type" :key="o['activity_type']" :label="o['activity_type']"
							:value="o['activity_type']">
						</el-option>
					</el-select>
					<div v-else-if="$check_field('get','activity_type')">{{form['activity_type']}}</div>
							</el-form-item>
			</el-col>
								<el-col v-if="$check_field('get','active_address') || $check_field('add','active_address') || $check_field('set','active_address')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="活动地址" prop="active_address">
															<el-input id="active_address" v-model="form['active_address']" placeholder="请输入活动地址"
							  v-if="(form['community_activities_id'] && $check_field('set','active_address')) || (!form['community_activities_id'] && $check_field('add','active_address'))" :disabled="disabledObj['active_address_isDisabled']"></el-input>
					<div v-else-if="$check_field('get','active_address')">{{form['active_address']}}</div>
											</el-form-item>
			</el-col>
								<el-col v-if="$check_field('get','cover_image') || $check_field('add','cover_image') || $check_field('set','cover_image')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="封面图片" prop="cover_image">
											<el-upload :disabled="disabledObj['cover_image_isDisabled']" class="avatar-uploader" drag
						accept="image/gif, image/jpeg, image/png, image/jpg" action="" :http-request="upload_cover_image"
						:show-file-list="false" v-if="(form['community_activities_id'] && $check_field('set','cover_image')) || (!form['community_activities_id'] && $check_field('add','cover_image'))">
						<img id="cover_image" v-if="form['cover_image']" :src="$fullUrl(form['cover_image'])" class="avatar">
						<i v-else class="el-icon-plus avatar-uploader-icon"></i>
					</el-upload>
					<el-image v-else-if="$check_field('get','cover_image')" style="width: 100px; height: 100px"
						:src="$fullUrl(form['cover_image'])" :preview-src-list="[$fullUrl(form['cover_image'])]">
						<div slot="error" class="image-slot">
							<img src="../../../public/img/error.png" style="width: 90px; height: 90px" />
						</div>
					</el-image>
							</el-form-item>
			</el-col>
								<el-col v-if="$check_field('get','start_time') || $check_field('add','start_time') || $check_field('set','start_time')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
							<el-form-item label="开始时间" prop="start_time">
											<el-date-picker :disabled="disabledObj['start_time_isDisabled']" v-if="(form['community_activities_id'] && $check_field('set','start_time')) || (!form['community_activities_id'] && $check_field('add','start_time'))" id="start_time"
						v-model="form['start_time']" type="datetime" placeholder="选择日期时间">
					</el-date-picker>
					<div v-else-if="$check_field('get','start_time')">{{form['start_time']}}</div>
							</el-form-item>
			</el-col>
								<el-col v-if="$check_field('get','activity_details') || $check_field('add','activity_details') || $check_field('set','activity_details')" :xs="24" :sm="24" :lg="24" class="el_form_editor_warp">
							<el-form-item label="活动详情" prop="activity_details">
								<quill-editor v-model.number="form['activity_details']"
						v-if="(form['community_activities_id'] && $check_field('set','activity_details')) || (!form['community_activities_id'] && $check_field('add','activity_details')) ">
					</quill-editor>
					<div v-else-if="$check_field('get','activity_details')" v-html="form['activity_details']"></div>
				</el-form-item>
			</el-col>
						
	
	
		
		
						<el-col :xs="24" :sm="12" :lg="8" class="el_form_item_warp" v-if="!form['source_user_id'] && 0 > 0">
			  <el-form-item label="报名限次">
				<el-input id="limit_times" v-model="form['enrollment_information_limit_times']" placeholder="报名限制次数，0为不限"
						  v-if="$check_option('/community_activities/view','can_limits')"
				></el-input>
				<div v-else-if="$check_action('/community_activities/view','get')" v-html="form['enrollment_information_limit_times']"></div>
			  </el-form-item>
			</el-col>
			
	
	
		
		
	
		</el-row>
			<el-col :xs="24" :sm="12" :lg="8" class="el_form_btn_warp">
				<el-form-item v-if="$check_action('/community_activities/view','set') || $check_action('/community_activities/view','add') || $check_option('/community_activities/table','examine')">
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
				field: "community_activities_id",
				url_add: "~/api/community_activities/add?",
				url_set: "~/api/community_activities/set?",
				url_get_obj: "~/api/community_activities/get_obj?",
				url_upload: "~/api/community_activities/upload?",

				query: {
					"community_activities_id": 0,
				},

				form: {
								"event_name":  '', // 活动名称
										"activity_type":  '', // 活动类型
										"active_address":  '', // 活动地址
										"cover_image":  '', // 封面图片
										"start_time":  '', // 开始时间
										"activity_details":  '', // 活动详情
											"community_activities_id": 0, // ID
													"enrollment_information_limit_times": 0, // 报名限制次数
												},
				disabledObj:{
								"event_name_isDisabled": false,
										"activity_type_isDisabled": false,
										"active_address_isDisabled": false,
										"cover_image_isDisabled": false,
										"start_time_isDisabled": false,
										"activity_details_isDisabled": false,
										},

	
									// 活动类型选项列表
				list_activity_type: [""],
	
			
			
			
			
		
			}
		},
		methods: {

	
	
			
				/**
			 * 获取活动类型列表
			 */
			
						async get_list_activity_type() {
				var json = await this.$get("~/api/activity_type/get_list?");
				if(json.result && json.result.list){
					this.list_activity_type = json.result.list;
				}
				else if(json.error){
					console.error(json.error);
				}
			},
								
			
	
						/**
			 * 上传封面图片
			 * @param {Object} param 图片参数
			 */
			upload_cover_image(param){
									this.uploadFile(param.file, "cover_image");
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
					        if (this.form["start_time"] && JSON.stringify(this.form["start_time"]).indexOf("-")===-1){
            this.form["start_time"] = this.$toTime(parseInt(this.form["start_time"]),"yyyy-MM-dd hh:mm:ss")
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
																									if(this.form["start_time"]=="0000-00-00 00:00:00"){
				  this.form["start_time"] = null;
				}
				if(parseInt(this.form["start_time"]) > 9999){
					this.form["start_time"] = this.$toTime(parseInt(this.form["start_time"]),"yyyy-MM-dd hh:mm:ss")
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
					
																																																			if (!param.start_time){
					return "开始时间不能为空";
				}
																											return null;
			},

			is_view(){
				// var bl = this.user_group == "管理员";
				var bl = false;

				if(!bl){
					bl = this.$check_action('/community_activities/table','add');
					console.log(bl ? "你有表格添加权限视作有添加权限" : "你没有表格添加权限");
				}
				if(!bl){
					bl = this.$check_action('/community_activities/table','set');
					console.log(bl ? "你有表格添加权限视作有修改权限" : "你没有表格修改权限");
				}
				if(!bl){
					bl = this.$check_action('/community_activities/view','add');
					console.log(bl ? "你有视图添加权限视作有添加权限" : "你没有视图添加权限");
				}
				if(!bl){
					bl = this.$check_action('/community_activities/view','set');
					console.log(bl ? "你有视图修改权限视作有修改权限" : "你没有视图修改权限");
				}
				if(!bl){
					bl = this.$check_action('/community_activities/view','get');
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
						this.get_list_activity_type();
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
