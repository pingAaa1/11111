<template>
	<div class="page_user my_home" id="user_address">
		<div class="warp">
			<div class="container">
				<div class="row justify-content-between">
					<div class="col-12 col-md-3">
						<div class="card_menu">
							<!-- 左侧边栏 -->
							<list_admin_menu_user></list_admin_menu_user>
						</div>
					</div>
					<div class="col-12 col-md-9">
						<div class="card_addres pl-2">
							<div class="warp">
								<div class="container-fluid">
									<el-row>
										<div>欢迎来到个人中心</div>
									</el-row>
									<el-row>
																		<el-col v-if="$check_figure('/owner_complaints/table')" :span="8">
											<div class="card chart">
																																																															<pieChart v-if="list_owner_complaints.length" id="list_owner_complaints" :list="list_owner_complaints" :title="'业主投诉统计'"></pieChart>
												<div v-if="!list_owner_complaints.length">业主投诉没有符合条件的数据</div>
																																		</div>
										</el-col>
												<el-col v-if="$check_figure('/tenant_complaints/table')" :span="8">
											<div class="card chart">
																																																								<doughnutChart v-if="list_tenant_complaints.length" id="list_tenant_complaints" :list="list_tenant_complaints" :title="'租客投诉统计'"></doughnutChart>
												<div v-if="!list_tenant_complaints.length">租客投诉没有符合条件的数据</div>
																																		</div>
										</el-col>
															<el-col v-if="$check_figure('/enrollment_information/table')" :span="8">
											<div class="card chart">
														<newLineChart v-if="line_obj_enrollment_information.values.length > 0" id="line_obj_enrollment_information" :vm="line_obj_enrollment_information" :title="'报名信息统计'">
												</newLineChart>
												<div v-if="!line_obj_enrollment_information.values.length">报名信息没有符合条件的数据</div>
													</div>
										</el-col>
										</el-row>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
</template>

<script>
	import list_admin_menu_user from "@/components/diy/list_admin_menu_user.vue";
	import pieChart from "@/components/charts/pie_chart";
	import newLineChart from "@/components/charts/new_line_chart";
	import doughnutChart from "@/components/charts/doughnut_chart";
	export default {
		data() {
			return {
																			list_owner_complaints: [],
						list_tenant_complaints: [],
												line_obj_enrollment_information:{
					names:[],
					xAxis: [],
					values:[]
				},
				};
		},
		mounted() {
		},
		methods: {
			async get_nickname(list,flag){
				if (flag) {
					for (let i=0;i<list.length;i++){
						await this.$get(
								"~/api/user/get_obj?user_id="+list[i],
								null,
								(json) => {
									if (json.result) {
										list[i] = json.result.obj.nickname;
									}
								});
					}
				}else {
					for (let i=0;i<list.length;i++){
						await this.$get(
								"~/api/user/get_obj?user_id="+list[i].name,
								null,
								(json) => {
									if (json.result) {
										list[i].name = json.result.obj.nickname;
									}
								});
					}
				}
			},
																																																					// 获取业主投诉统计图数据
			get_list_owner_complaints() {
				let data = {};
								let flag = false;
												let user_group = this.$store.state.user.user_group;
				let user_id = this.$store.state.user.user_id;
				if (user_group!='管理员'){
										let sqlwhere = "(";
																		if (user_group=="物业用户"){
						sqlwhere+= "property_users = " + user_id + " or ";
					}
																									if (user_group=="业主用户"){
						sqlwhere+= "owner_user = " + user_id + " or ";
					}
																																																																																																													if (sqlwhere.length>1){
						sqlwhere = sqlwhere.substr(0,sqlwhere.length-4);
						sqlwhere += ")";
						data.sqlwhere = sqlwhere;
					}
									}
								this.$get("~/api/owner_complaints/list_group?groupby=type_of_feedback", data, (json) => {
					if (json.result) {
						var list = json.result.list;
						this.list_owner_complaints = list.map((o) => {
							return {
												name: o[1],
												value: o[0]
							};
						});
						if (flag){
							this.get_nickname(this.list_owner_complaints,false);
						}
					}
				});
			},
																																																		// 获取租客投诉统计图数据
			get_list_tenant_complaints() {
				let data = {};
								let flag = false;
												let user_group = this.$store.state.user.user_group;
				let user_id = this.$store.state.user.user_id;
				if (user_group!='管理员'){
										let sqlwhere = "(";
																		if (user_group=="物业用户"){
						sqlwhere+= "property_users = " + user_id + " or ";
					}
																									if (user_group=="租客用户"){
						sqlwhere+= "tenant_user = " + user_id + " or ";
					}
																																																																																																if (sqlwhere.length>1){
						sqlwhere = sqlwhere.substr(0,sqlwhere.length-4);
						sqlwhere += ")";
						data.sqlwhere = sqlwhere;
					}
									}
								this.$get("~/api/tenant_complaints/list_group?groupby=type_of_feedback", data, (json) => {
					if (json.result) {
						var list = json.result.list;
						this.list_tenant_complaints = list.map((o) => {
							return {
												name: o[1],
												value: o[0]
							};
						});
						if (flag){
							this.get_nickname(this.list_tenant_complaints,false);
						}
					}
				});
			},
																										// 获取报名信息统计图
			async get_list_enrollment_information() {
																			let group_by_value = "activity_type";
				let data = {};
								let flag = false;
												let user_group = this.$store.state.user.user_group;
				let user_id = this.$store.state.user.user_id;
				if (user_group!='管理员'){
										let sqlwhere = "(";
																		if (user_group=="业主用户"){
						sqlwhere+= "enrolled_user = " + user_id + " or ";
					}
																																																																																			if (sqlwhere.length>1){
						sqlwhere = sqlwhere.substr(0,sqlwhere.length-4);
						sqlwhere += ")";
						data.sqlwhere = sqlwhere;
					}
									}
								await this.$get(
					"~/api/enrollment_information/get_list?groupby="+group_by_value,data,
					(json) => {
						if (json.result) {
							let list = json.result.list;
							let name_list = [];
							for (let i=0;i<list.length;i++){
								name_list.push(list[i].activity_type);
							}
							this.line_obj_enrollment_information.names = name_list;
							this.get_list_enrollment_information_sub("activity_type",flag);
						}
				});
																							},
			async get_list_enrollment_information_sub(v1,names_flag) {
																								let data = {};
								let flag = false;
												let user_group = this.$store.state.user.user_group;
				let user_id = this.$store.state.user.user_id;
				if (user_group!='管理员'){
										let sqlwhere = "(";
																		if (user_group=="业主用户"){
						sqlwhere+= "enrolled_user = " + user_id + " or ";
					}
																																																																																			if (sqlwhere.length>1){
						sqlwhere = sqlwhere.substr(0,sqlwhere.length-4);
						sqlwhere += ")";
						data.sqlwhere = sqlwhere;
					}
									}
								await this.$get(
					"~/api/enrollment_information/get_list?groupby=registration_time",data,
					(json) => {
						if (json.result) {
							let list = json.result.list;
							let xAxis_list = [];
							for (let i=0;i<list.length;i++){
				                				xAxis_list.push(this.$toTime(list[i].registration_time ,"yyyy-MM-dd hh:mm:ss"));
											}
							this.line_obj_enrollment_information.xAxis = xAxis_list;
							this.get_list_enrollment_information_sub_sub(v1,"registration_time",names_flag,flag);
						}
				});
																		},
			async get_list_enrollment_information_sub_sub(v1,v2,names_flag,xAxis_flag) {
																													let data_str = "{\""+v1+"\":\"\",\""+v2+"\":\"\"}";
				let data = JSON.parse(data_str);
								let user_group = this.$store.state.user.user_group;
				let user_id = this.$store.state.user.user_id;
				if (user_group!='管理员'){
										let sqlwhere = "(";
																			if (user_group=="业主用户"){
							sqlwhere+= "enrolled_user = " + user_id + " or ";
						}
																																																																																				if (sqlwhere.length>1){
							sqlwhere = sqlwhere.substr(0,sqlwhere.length-4);
							sqlwhere += ")";
							data.sqlwhere = sqlwhere;
						}
									}
								for (let i=0;i<this.line_obj_enrollment_information.xAxis.length;i++){
					// let list = []
					this.$set(this.line_obj_enrollment_information.values, i, []);
					for (let j=0;j<this.line_obj_enrollment_information.names.length;j++){
						data[v2] = this.line_obj_enrollment_information.xAxis[i];
						data[v1] = this.line_obj_enrollment_information.names[j];
						await this.$get(
								"~/api/enrollment_information/sum?field=number_of_enrolment",
								data,
								(json) => {
									if (json.result) {
										// list[j] = json.result;
										this.$set(this.line_obj_enrollment_information.values[i], j, json.result);
									}else {
										// list[j] = 0;
										this.$set(this.line_obj_enrollment_information.values[i], j, 0);
									}
								});
					}
									}
				if (names_flag){
					this.get_nickname(this.line_obj_enrollment_information.names,true);
				}
				if (xAxis_flag){
					this.get_nickname(this.line_obj_enrollment_information.xAxis,true);
				}
													},
			},
		created() {
			setTimeout(() => {
											// 执行业主投诉数据获取
			this.get_list_owner_complaints();
					// 执行租客投诉数据获取
			this.get_list_tenant_complaints();
								// 执行报名信息数据获取
			this.get_list_enrollment_information();
				}, 1000);
		},
		components: {
			pieChart,
			newLineChart,
			doughnutChart,
			list_admin_menu_user
		},
	};
</script>

<style scoped>
	.container {
		min-height: 800px;
	}
</style>
