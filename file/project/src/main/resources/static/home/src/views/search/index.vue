<template>
  <div class="page_search search_index">
	<div class="warp">
	  <div class="container">
		<div class="row">
		  <div class="col-12">
			<div class="card_result_search">
			  <div class="title">搜索结果</div>

				<!-- 文章搜索结果 -->
			  <list_result_search
				:list="result_article"
				title="社区资讯"
				source_table="article"
			  ></list_result_search>


						  <list_result_search
				v-if="$check_action('/owner_user/list', 'get')"
				:list="result_owner_user_user_name"
				title="业主用户用户姓名"
				source_table="owner_user"
			  ></list_result_search>
											  <list_result_search
				v-if="$check_action('/owner_user/list', 'get')"
				:list="result_owner_user_user_gender"
				title="业主用户用户性别"
				source_table="owner_user"
			  ></list_result_search>
									  <list_result_search
				v-if="$check_action('/tenant_user/list', 'get')"
				:list="result_tenant_user_tenant_name"
				title="租客用户租客姓名"
				source_table="tenant_user"
			  ></list_result_search>
											  <list_result_search
				v-if="$check_action('/tenant_user/list', 'get')"
				:list="result_tenant_user_tenant_gender"
				title="租客用户租客性别"
				source_table="tenant_user"
			  ></list_result_search>
									  <list_result_search
				v-if="$check_action('/property_users/list', 'get')"
				:list="result_property_users_property_name"
				title="物业用户物业姓名"
				source_table="property_users"
			  ></list_result_search>
											  <list_result_search
				v-if="$check_action('/property_users/list', 'get')"
				:list="result_property_users_property_gender"
				title="物业用户物业性别"
				source_table="property_users"
			  ></list_result_search>
																		  <list_result_search
				v-if="$check_action('/housing_information/list', 'get')"
				:list="result_housing_information_house_number"
				title="房屋信息房屋号码"
				source_table="housing_information"
			  ></list_result_search>
								  <list_result_search
				v-if="$check_action('/housing_information/list', 'get')"
				:list="result_housing_information_type_of_house"
				title="房屋信息房屋类型"
				source_table="housing_information"
			  ></list_result_search>
															  <list_result_search
				v-if="$check_action('/type_of_house/list', 'get')"
				:list="result_type_of_house_type_of_house"
				title="房屋类型房屋类型"
				source_table="type_of_house"
			  ></list_result_search>
															  <list_result_search
				v-if="$check_action('/owner_repair/list', 'get')"
				:list="result_owner_repair_house_number"
				title="业主报修房屋号码"
				source_table="owner_repair"
			  ></list_result_search>
								  <list_result_search
				v-if="$check_action('/owner_repair/list', 'get')"
				:list="result_owner_repair_type_of_house"
				title="业主报修房屋类型"
				source_table="owner_repair"
			  ></list_result_search>
																											  <list_result_search
				v-if="$check_action('/tenant_repair/list', 'get')"
				:list="result_tenant_repair_house_number"
				title="租客报修房屋号码"
				source_table="tenant_repair"
			  ></list_result_search>
								  <list_result_search
				v-if="$check_action('/tenant_repair/list', 'get')"
				:list="result_tenant_repair_type_of_house"
				title="租客报修房屋类型"
				source_table="tenant_repair"
			  ></list_result_search>
																											  <list_result_search
				v-if="$check_action('/owner_complaints/list', 'get')"
				:list="result_owner_complaints_house_number"
				title="业主投诉房屋号码"
				source_table="owner_complaints"
			  ></list_result_search>
								  <list_result_search
				v-if="$check_action('/owner_complaints/list', 'get')"
				:list="result_owner_complaints_type_of_house"
				title="业主投诉房屋类型"
				source_table="owner_complaints"
			  ></list_result_search>
																														  <list_result_search
				v-if="$check_action('/tenant_complaints/list', 'get')"
				:list="result_tenant_complaints_house_number"
				title="租客投诉房屋号码"
				source_table="tenant_complaints"
			  ></list_result_search>
								  <list_result_search
				v-if="$check_action('/tenant_complaints/list', 'get')"
				:list="result_tenant_complaints_type_of_house"
				title="租客投诉房屋类型"
				source_table="tenant_complaints"
			  ></list_result_search>
																											  <list_result_search
				v-if="$check_action('/property_costs/list', 'get')"
				:list="result_property_costs_house_number"
				title="物业费用房屋号码"
				source_table="property_costs"
			  ></list_result_search>
								  <list_result_search
				v-if="$check_action('/property_costs/list', 'get')"
				:list="result_property_costs_type_of_house"
				title="物业费用房屋类型"
				source_table="property_costs"
			  ></list_result_search>
																					  <list_result_search
				v-if="$check_action('/community_activities/list', 'get')"
				:list="result_community_activities_event_name"
				title="社区活动活动名称"
				source_table="community_activities"
			  ></list_result_search>
								  <list_result_search
				v-if="$check_action('/community_activities/list', 'get')"
				:list="result_community_activities_activity_type"
				title="社区活动活动类型"
				source_table="community_activities"
			  ></list_result_search>
																					  <list_result_search
				v-if="$check_action('/activity_type/list', 'get')"
				:list="result_activity_type_activity_type"
				title="活动类型活动类型"
				source_table="activity_type"
			  ></list_result_search>
												  <list_result_search
				v-if="$check_action('/enrollment_information/list', 'get')"
				:list="result_enrollment_information_event_name"
				title="报名信息活动名称"
				source_table="enrollment_information"
			  ></list_result_search>
								  <list_result_search
				v-if="$check_action('/enrollment_information/list', 'get')"
				:list="result_enrollment_information_activity_type"
				title="报名信息活动类型"
				source_table="enrollment_information"
			  ></list_result_search>
															</div>
		  </div>
		</div>
	  </div>
	</div>
  </div>
</template>

<script>
import mixin from "../../mixins/page.js";
import list_result_search from "../../components/diy/list_result_search.vue";

export default {
  mixins: [mixin],
  data() {
	return {
	  "query": {
		word: "",
	  },
	  "result_article": [],
						"result_owner_user_user_name":[],
											"result_owner_user_user_gender":[],
									"result_tenant_user_tenant_name":[],
											"result_tenant_user_tenant_gender":[],
									"result_property_users_property_name":[],
											"result_property_users_property_gender":[],
																		"result_housing_information_house_number":[],
								"result_housing_information_type_of_house":[],
															"result_type_of_house_type_of_house":[],
															"result_owner_repair_house_number":[],
								"result_owner_repair_type_of_house":[],
																											"result_tenant_repair_house_number":[],
								"result_tenant_repair_type_of_house":[],
																											"result_owner_complaints_house_number":[],
								"result_owner_complaints_type_of_house":[],
																														"result_tenant_complaints_house_number":[],
								"result_tenant_complaints_type_of_house":[],
																											"result_property_costs_house_number":[],
								"result_property_costs_type_of_house":[],
																					"result_community_activities_event_name":[],
								"result_community_activities_activity_type":[],
																					"result_activity_type_activity_type":[],
												"result_enrollment_information_event_name":[],
								"result_enrollment_information_activity_type":[],
													};
  },
  methods: {
	/**
	 * 获取文章
	 */
	get_article() {
	  this.$get("~/api/article/get_list?like=0", { page: 1, size: 10, title: this.query.word }, (json) => {
		if (json.result) {
		  this.result_article = json.result.list;
		}
	  });
	},

				/**
	 * 获取user_name
	 */
	get_owner_user_user_name(){
		let url = "~/api/owner_user/get_list?like=0";
				this.$get(url, { page: 1, size: 10, "user_name": this.query.word }, (json) => {
		  if (json.result) {
			var result_owner_user_user_name = json.result.list;
			result_owner_user_user_name.map(o => o.title = o['user_name'])
	  			this.result_owner_user_user_name = result_owner_user_user_name
		 	}
		});
	},
									/**
	 * 获取user_gender
	 */
	get_owner_user_user_gender(){
		let url = "~/api/owner_user/get_list?like=0";
				this.$get(url, { page: 1, size: 10, "user_gender": this.query.word }, (json) => {
		  if (json.result) {
			var result_owner_user_user_gender = json.result.list;
			result_owner_user_user_gender.map(o => o.title = o['user_gender'])
	  			this.result_owner_user_user_gender = result_owner_user_user_gender
		 	}
		});
	},
							/**
	 * 获取tenant_name
	 */
	get_tenant_user_tenant_name(){
		let url = "~/api/tenant_user/get_list?like=0";
				this.$get(url, { page: 1, size: 10, "tenant_name": this.query.word }, (json) => {
		  if (json.result) {
			var result_tenant_user_tenant_name = json.result.list;
			result_tenant_user_tenant_name.map(o => o.title = o['tenant_name'])
	  			this.result_tenant_user_tenant_name = result_tenant_user_tenant_name
		 	}
		});
	},
									/**
	 * 获取tenant_gender
	 */
	get_tenant_user_tenant_gender(){
		let url = "~/api/tenant_user/get_list?like=0";
				this.$get(url, { page: 1, size: 10, "tenant_gender": this.query.word }, (json) => {
		  if (json.result) {
			var result_tenant_user_tenant_gender = json.result.list;
			result_tenant_user_tenant_gender.map(o => o.title = o['tenant_gender'])
	  			this.result_tenant_user_tenant_gender = result_tenant_user_tenant_gender
		 	}
		});
	},
							/**
	 * 获取property_name
	 */
	get_property_users_property_name(){
		let url = "~/api/property_users/get_list?like=0";
				this.$get(url, { page: 1, size: 10, "property_name": this.query.word }, (json) => {
		  if (json.result) {
			var result_property_users_property_name = json.result.list;
			result_property_users_property_name.map(o => o.title = o['property_name'])
	  			this.result_property_users_property_name = result_property_users_property_name
		 	}
		});
	},
									/**
	 * 获取property_gender
	 */
	get_property_users_property_gender(){
		let url = "~/api/property_users/get_list?like=0";
				this.$get(url, { page: 1, size: 10, "property_gender": this.query.word }, (json) => {
		  if (json.result) {
			var result_property_users_property_gender = json.result.list;
			result_property_users_property_gender.map(o => o.title = o['property_gender'])
	  			this.result_property_users_property_gender = result_property_users_property_gender
		 	}
		});
	},
																/**
	 * 获取house_number
	 */
	get_housing_information_house_number(){
		let url = "~/api/housing_information/get_list?like=0";
				this.$get(url, { page: 1, size: 10, "house_number": this.query.word }, (json) => {
		  if (json.result) {
			var result_housing_information_house_number = json.result.list;
			result_housing_information_house_number.map(o => o.title = o['house_number'])
	  			this.result_housing_information_house_number = result_housing_information_house_number
		 	}
		});
	},
						/**
	 * 获取type_of_house
	 */
	get_housing_information_type_of_house(){
		let url = "~/api/housing_information/get_list?like=0";
				this.$get(url, { page: 1, size: 10, "type_of_house": this.query.word }, (json) => {
		  if (json.result) {
			var result_housing_information_type_of_house = json.result.list;
			result_housing_information_type_of_house.map(o => o.title = o['type_of_house'])
	  			this.result_housing_information_type_of_house = result_housing_information_type_of_house
		 	}
		});
	},
													/**
	 * 获取type_of_house
	 */
	get_type_of_house_type_of_house(){
		let url = "~/api/type_of_house/get_list?like=0";
				this.$get(url, { page: 1, size: 10, "type_of_house": this.query.word }, (json) => {
		  if (json.result) {
			var result_type_of_house_type_of_house = json.result.list;
			result_type_of_house_type_of_house.map(o => o.title = o['type_of_house'])
	  			this.result_type_of_house_type_of_house = result_type_of_house_type_of_house
		 	}
		});
	},
													/**
	 * 获取house_number
	 */
	get_owner_repair_house_number(){
		let url = "~/api/owner_repair/get_list?like=0";
				url = url+"&examine_state=已通过";
				this.$get(url, { page: 1, size: 10, "house_number": this.query.word }, (json) => {
		  if (json.result) {
			var result_owner_repair_house_number = json.result.list;
			result_owner_repair_house_number.map(o => o.title = o['house_number'])
	  			this.result_owner_repair_house_number = result_owner_repair_house_number
		 	}
		});
	},
						/**
	 * 获取type_of_house
	 */
	get_owner_repair_type_of_house(){
		let url = "~/api/owner_repair/get_list?like=0";
				url = url+"&examine_state=已通过";
				this.$get(url, { page: 1, size: 10, "type_of_house": this.query.word }, (json) => {
		  if (json.result) {
			var result_owner_repair_type_of_house = json.result.list;
			result_owner_repair_type_of_house.map(o => o.title = o['type_of_house'])
	  			this.result_owner_repair_type_of_house = result_owner_repair_type_of_house
		 	}
		});
	},
																									/**
	 * 获取house_number
	 */
	get_tenant_repair_house_number(){
		let url = "~/api/tenant_repair/get_list?like=0";
				url = url+"&examine_state=已通过";
				this.$get(url, { page: 1, size: 10, "house_number": this.query.word }, (json) => {
		  if (json.result) {
			var result_tenant_repair_house_number = json.result.list;
			result_tenant_repair_house_number.map(o => o.title = o['house_number'])
	  			this.result_tenant_repair_house_number = result_tenant_repair_house_number
		 	}
		});
	},
						/**
	 * 获取type_of_house
	 */
	get_tenant_repair_type_of_house(){
		let url = "~/api/tenant_repair/get_list?like=0";
				url = url+"&examine_state=已通过";
				this.$get(url, { page: 1, size: 10, "type_of_house": this.query.word }, (json) => {
		  if (json.result) {
			var result_tenant_repair_type_of_house = json.result.list;
			result_tenant_repair_type_of_house.map(o => o.title = o['type_of_house'])
	  			this.result_tenant_repair_type_of_house = result_tenant_repair_type_of_house
		 	}
		});
	},
																									/**
	 * 获取house_number
	 */
	get_owner_complaints_house_number(){
		let url = "~/api/owner_complaints/get_list?like=0";
				url = url+"&examine_state=已通过";
				this.$get(url, { page: 1, size: 10, "house_number": this.query.word }, (json) => {
		  if (json.result) {
			var result_owner_complaints_house_number = json.result.list;
			result_owner_complaints_house_number.map(o => o.title = o['house_number'])
	  			this.result_owner_complaints_house_number = result_owner_complaints_house_number
		 	}
		});
	},
						/**
	 * 获取type_of_house
	 */
	get_owner_complaints_type_of_house(){
		let url = "~/api/owner_complaints/get_list?like=0";
				url = url+"&examine_state=已通过";
				this.$get(url, { page: 1, size: 10, "type_of_house": this.query.word }, (json) => {
		  if (json.result) {
			var result_owner_complaints_type_of_house = json.result.list;
			result_owner_complaints_type_of_house.map(o => o.title = o['type_of_house'])
	  			this.result_owner_complaints_type_of_house = result_owner_complaints_type_of_house
		 	}
		});
	},
																												/**
	 * 获取house_number
	 */
	get_tenant_complaints_house_number(){
		let url = "~/api/tenant_complaints/get_list?like=0";
				url = url+"&examine_state=已通过";
				this.$get(url, { page: 1, size: 10, "house_number": this.query.word }, (json) => {
		  if (json.result) {
			var result_tenant_complaints_house_number = json.result.list;
			result_tenant_complaints_house_number.map(o => o.title = o['house_number'])
	  			this.result_tenant_complaints_house_number = result_tenant_complaints_house_number
		 	}
		});
	},
						/**
	 * 获取type_of_house
	 */
	get_tenant_complaints_type_of_house(){
		let url = "~/api/tenant_complaints/get_list?like=0";
				url = url+"&examine_state=已通过";
				this.$get(url, { page: 1, size: 10, "type_of_house": this.query.word }, (json) => {
		  if (json.result) {
			var result_tenant_complaints_type_of_house = json.result.list;
			result_tenant_complaints_type_of_house.map(o => o.title = o['type_of_house'])
	  			this.result_tenant_complaints_type_of_house = result_tenant_complaints_type_of_house
		 	}
		});
	},
																									/**
	 * 获取house_number
	 */
	get_property_costs_house_number(){
		let url = "~/api/property_costs/get_list?like=0";
				this.$get(url, { page: 1, size: 10, "house_number": this.query.word }, (json) => {
		  if (json.result) {
			var result_property_costs_house_number = json.result.list;
			result_property_costs_house_number.map(o => o.title = o['house_number'])
	  			this.result_property_costs_house_number = result_property_costs_house_number
		 	}
		});
	},
						/**
	 * 获取type_of_house
	 */
	get_property_costs_type_of_house(){
		let url = "~/api/property_costs/get_list?like=0";
				this.$get(url, { page: 1, size: 10, "type_of_house": this.query.word }, (json) => {
		  if (json.result) {
			var result_property_costs_type_of_house = json.result.list;
			result_property_costs_type_of_house.map(o => o.title = o['type_of_house'])
	  			this.result_property_costs_type_of_house = result_property_costs_type_of_house
		 	}
		});
	},
																			/**
	 * 获取event_name
	 */
	get_community_activities_event_name(){
		let url = "~/api/community_activities/get_list?like=0";
				this.$get(url, { page: 1, size: 10, "event_name": this.query.word }, (json) => {
		  if (json.result) {
			var result_community_activities_event_name = json.result.list;
			result_community_activities_event_name.map(o => o.title = o['event_name'])
	  			this.result_community_activities_event_name = result_community_activities_event_name
		 	}
		});
	},
						/**
	 * 获取activity_type
	 */
	get_community_activities_activity_type(){
		let url = "~/api/community_activities/get_list?like=0";
				this.$get(url, { page: 1, size: 10, "activity_type": this.query.word }, (json) => {
		  if (json.result) {
			var result_community_activities_activity_type = json.result.list;
			result_community_activities_activity_type.map(o => o.title = o['activity_type'])
	  			this.result_community_activities_activity_type = result_community_activities_activity_type
		 	}
		});
	},
																			/**
	 * 获取activity_type
	 */
	get_activity_type_activity_type(){
		let url = "~/api/activity_type/get_list?like=0";
				this.$get(url, { page: 1, size: 10, "activity_type": this.query.word }, (json) => {
		  if (json.result) {
			var result_activity_type_activity_type = json.result.list;
			result_activity_type_activity_type.map(o => o.title = o['activity_type'])
	  			this.result_activity_type_activity_type = result_activity_type_activity_type
		 	}
		});
	},
										/**
	 * 获取event_name
	 */
	get_enrollment_information_event_name(){
		let url = "~/api/enrollment_information/get_list?like=0";
				url = url+"&examine_state=已通过";
				this.$get(url, { page: 1, size: 10, "event_name": this.query.word }, (json) => {
		  if (json.result) {
			var result_enrollment_information_event_name = json.result.list;
			result_enrollment_information_event_name.map(o => o.title = o['event_name'])
	  			this.result_enrollment_information_event_name = result_enrollment_information_event_name
		 	}
		});
	},
						/**
	 * 获取activity_type
	 */
	get_enrollment_information_activity_type(){
		let url = "~/api/enrollment_information/get_list?like=0";
				url = url+"&examine_state=已通过";
				this.$get(url, { page: 1, size: 10, "activity_type": this.query.word }, (json) => {
		  if (json.result) {
			var result_enrollment_information_activity_type = json.result.list;
			result_enrollment_information_activity_type.map(o => o.title = o['activity_type'])
	  			this.result_enrollment_information_activity_type = result_enrollment_information_activity_type
		 	}
		});
	},
												
  },
  components: { list_result_search },
	created(){
    this.query.word = this.$route.query.word || "";
  },
  mounted() {
	this.get_article();
					this.get_owner_user_user_name();
										this.get_owner_user_user_gender();
								this.get_tenant_user_tenant_name();
										this.get_tenant_user_tenant_gender();
								this.get_property_users_property_name();
										this.get_property_users_property_gender();
																	this.get_housing_information_house_number();
							this.get_housing_information_type_of_house();
														this.get_type_of_house_type_of_house();
														this.get_owner_repair_house_number();
							this.get_owner_repair_type_of_house();
																										this.get_tenant_repair_house_number();
							this.get_tenant_repair_type_of_house();
																										this.get_owner_complaints_house_number();
							this.get_owner_complaints_type_of_house();
																													this.get_tenant_complaints_house_number();
							this.get_tenant_complaints_type_of_house();
																										this.get_property_costs_house_number();
							this.get_property_costs_type_of_house();
																				this.get_community_activities_event_name();
							this.get_community_activities_activity_type();
																				this.get_activity_type_activity_type();
											this.get_enrollment_information_event_name();
							this.get_enrollment_information_activity_type();
												  },
  watch: {
	$route() {
	  $.push(this.query, this.$route.query);
	  this.get_article();
				  this.get_owner_user_user_name();
									  this.get_owner_user_user_gender();
							  this.get_tenant_user_tenant_name();
									  this.get_tenant_user_tenant_gender();
							  this.get_property_users_property_name();
									  this.get_property_users_property_gender();
																  this.get_housing_information_house_number();
						  this.get_housing_information_type_of_house();
													  this.get_type_of_house_type_of_house();
													  this.get_owner_repair_house_number();
						  this.get_owner_repair_type_of_house();
																									  this.get_tenant_repair_house_number();
						  this.get_tenant_repair_type_of_house();
																									  this.get_owner_complaints_house_number();
						  this.get_owner_complaints_type_of_house();
																												  this.get_tenant_complaints_house_number();
						  this.get_tenant_complaints_type_of_house();
																									  this.get_property_costs_house_number();
						  this.get_property_costs_type_of_house();
																			  this.get_community_activities_event_name();
						  this.get_community_activities_activity_type();
																			  this.get_activity_type_activity_type();
										  this.get_enrollment_information_event_name();
						  this.get_enrollment_information_activity_type();
													},
  },
};
</script>

<style scoped>
.card_search {
  text-align: center;
}
.card_result_search>.title {
  text-align: center;
  padding: 10px 0;
}
</style>
