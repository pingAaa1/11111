<template>
  <div class="list_menu diy_menu">
    <router-link
            to="/user_center/index"
            class="menu_item"
            :class="{ selected: this.$route.path=== '/user_center/index'}"
     >
      <span class="left_span">个人首页</span>
      <span class="right_span"><b-icon icon="house-fill"></b-icon></span>
    </router-link>
          <router-link
          to="/owner_user/table"
          class="menu_item"
          :class="{ selected: this.$route.path=== '/owner_user/table'}"
          v-if="$check_action('/owner_user/table','get')">
        <span class="left_span">业主用户</span>
        <span class="right_span"><b-icon icon="house-fill"></b-icon></span>
      </router-link>
              <router-link
          to="/tenant_user/table"
          class="menu_item"
          :class="{ selected: this.$route.path=== '/tenant_user/table'}"
          v-if="$check_action('/tenant_user/table','get')">
        <span class="left_span">租客用户</span>
        <span class="right_span"><b-icon icon="house-fill"></b-icon></span>
      </router-link>
              <router-link
          to="/property_users/table"
          class="menu_item"
          :class="{ selected: this.$route.path=== '/property_users/table'}"
          v-if="$check_action('/property_users/table','get')">
        <span class="left_span">物业用户</span>
        <span class="right_span"><b-icon icon="house-fill"></b-icon></span>
      </router-link>
              <router-link
          to="/housing_information/table"
          class="menu_item"
          :class="{ selected: this.$route.path=== '/housing_information/table'}"
          v-if="$check_action('/housing_information/table','get')">
        <span class="left_span">房屋信息</span>
        <span class="right_span"><b-icon icon="house-fill"></b-icon></span>
      </router-link>
              <router-link
          to="/type_of_house/table"
          class="menu_item"
          :class="{ selected: this.$route.path=== '/type_of_house/table'}"
          v-if="$check_action('/type_of_house/table','get')">
        <span class="left_span">房屋类型</span>
        <span class="right_span"><b-icon icon="house-fill"></b-icon></span>
      </router-link>
              <router-link
          to="/owner_repair/table"
          class="menu_item"
          :class="{ selected: this.$route.path=== '/owner_repair/table'}"
          v-if="$check_action('/owner_repair/table','get')">
        <span class="left_span">业主报修</span>
        <span class="right_span"><b-icon icon="house-fill"></b-icon></span>
      </router-link>
              <router-link
          to="/tenant_repair/table"
          class="menu_item"
          :class="{ selected: this.$route.path=== '/tenant_repair/table'}"
          v-if="$check_action('/tenant_repair/table','get')">
        <span class="left_span">租客报修</span>
        <span class="right_span"><b-icon icon="house-fill"></b-icon></span>
      </router-link>
              <router-link
          to="/owner_complaints/table"
          class="menu_item"
          :class="{ selected: this.$route.path=== '/owner_complaints/table'}"
          v-if="$check_action('/owner_complaints/table','get')">
        <span class="left_span">业主投诉</span>
        <span class="right_span"><b-icon icon="house-fill"></b-icon></span>
      </router-link>
              <router-link
          to="/tenant_complaints/table"
          class="menu_item"
          :class="{ selected: this.$route.path=== '/tenant_complaints/table'}"
          v-if="$check_action('/tenant_complaints/table','get')">
        <span class="left_span">租客投诉</span>
        <span class="right_span"><b-icon icon="house-fill"></b-icon></span>
      </router-link>
              <router-link
          to="/property_costs/table"
          class="menu_item"
          :class="{ selected: this.$route.path=== '/property_costs/table'}"
          v-if="$check_action('/property_costs/table','get')">
        <span class="left_span">物业费用</span>
        <span class="right_span"><b-icon icon="house-fill"></b-icon></span>
      </router-link>
              <router-link
          to="/community_activities/table"
          class="menu_item"
          :class="{ selected: this.$route.path=== '/community_activities/table'}"
          v-if="$check_action('/community_activities/table','get')">
        <span class="left_span">社区活动</span>
        <span class="right_span"><b-icon icon="house-fill"></b-icon></span>
      </router-link>
              <router-link
          to="/activity_type/table"
          class="menu_item"
          :class="{ selected: this.$route.path=== '/activity_type/table'}"
          v-if="$check_action('/activity_type/table','get')">
        <span class="left_span">活动类型</span>
        <span class="right_span"><b-icon icon="house-fill"></b-icon></span>
      </router-link>
              <router-link
          to="/enrollment_information/table"
          class="menu_item"
          :class="{ selected: this.$route.path=== '/enrollment_information/table'}"
          v-if="$check_action('/enrollment_information/table','get')">
        <span class="left_span">报名信息</span>
        <span class="right_span"><b-icon icon="house-fill"></b-icon></span>
      </router-link>
      <router-link
              to="/user/collect"
              class="menu_item"
              :class="{ selected: this.$route.path=== '/user/collect'}"
              v-if="$check_action('/collect/list','get')">
        <span class="left_span">收藏</span>
        <span class="right_span"><b-icon icon="house-fill"></b-icon></span>
  </router-link>
	<router-link
	            to="/comment/table"
	            class="menu_item"
	            :class="{ selected: this.$route.path=== '/comment/table'}"
	            v-if="$check_action('/comment/table','get')">
	      <span class="left_span">评论管理</span>
	      <span class="right_span"><b-icon icon="house-fill"></b-icon></span>
	</router-link>
  </div>
</template>

<script>
import mixin from "@/mixins/page.js";
export default {
  mixins: [mixin],
  data() {
    return {
    };
  },
  mounted() {
  },
  methods: {
  },

  components: {
  },
};
</script>

<style scoped>
.list_menu {
  flex: 0 0 25%;
  border-bottom: 1px solid #eee;
}
.menu_item {
  display: flex;
  justify-content: space-between;
  padding: 15px 20px;
  border: 1px solid #eee;
  border-bottom: none;
  background-color: #fff;
}
.menu_item.selected {
  background-color: #000;
}
.menu_item.selected span {
  color: #fff ;
}
.content {
  flex: 0 0 74%;
}
</style>
