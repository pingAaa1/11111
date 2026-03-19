import Vue from 'vue';
import VueRouter from 'vue-router';
import index from '../views/index.vue';
import login from '../views/login.vue';
import forgot from '../views/forgot.vue';
Vue.use(VueRouter)

const routes = [
    // 主页
    {
        path: '/',
        name: 'index',
        component: index,
        meta: {
            index: 0,
            title: '首页'
        }
    },

    // 登录
    {
        path: '/login',
        name: 'login',
        component: login,
        meta: {
            index: 0,
            title: '登录'
        }
    },

    	
	
    // 忘记密码
    {
        path: '/forgot',
        name: "forgot",
        component: forgot,
        meta: {
            index: 0,
            title: '忘记密码'
        }
    },

    // 修改密码
    {
        path: '/user/password',
        name: "password",
        component: () => import("../views/user/password.vue"),
        meta: {
            index: 0,
            title: '修改密码'
        }
    },

    // 视频播放页
    {
        path: "/media/video",
        name: "video",
        component: () => import('../views/media/video.vue'),
        meta: {
            index: 0,
            title: "视频"
        }
    },

    // 音频播放页
    {
        path: "/media/audio",
        name: "audio",
        component: () => import('../views/media/audio.vue'),
        meta: {
            index: 0,
            title: "音频"
        }
    },

    
    
                // 轮播图路由
        {
            path: '/slides/table',
            name: 'slides_table',
            component: () => import('../views/slides/table.vue'),
            meta: {
                index: 0,
                title: '轮播图列表'
            }
        },
        {
            path: '/slides/view',
            name: 'slides_view',
            component: () => import('../views/slides/view.vue'),
            meta: {
                index: 0,
                title: '轮播图详情'
            }
        },
                    // 文章路由
            {
                path: '/article/table',
                name: 'article_table',
                component: () => import('../views/article/table.vue'),
                meta: {
                    index: 0,
                    title: '社区资讯列表'
                }
            },
            {
                path: '/article/view',
                name: 'article_view',
                component: () => import('../views/article/view.vue'),
                meta: {
                    index: 0,
                    title: '社区资讯详情'
                }
            },

            // 文章分类路由
            {
                path: '/article_type/table',
                name: 'article_type_table',
                component: () => import('../views/article_type/table.vue'),
                meta: {
                    index: 0,
                    title: '社区资讯分类列表'
                }
            },
            {
                path: '/article_type/view',
                name: 'article_type_view',
                component: () => import('../views/article_type/view.vue'),
                meta: {
                    index: 0,
                    title: '社区资讯分类详情'
                }
            },
                            
    
    
            // 公告路由
        {
            path: '/notice/table',
            name: 'notice_table',
            component: () => import('../views/notice/table.vue'),
            meta: {
                index: 0,
                title: '社区公告列表'
            }
        },
        {
            path: '/notice/view',
            name: 'notice_view',
            component: () => import('../views/notice/view.vue'),
            meta: {
                index: 0,
                title: '社区公告详情'
            }
        },
            	    
            // 评论路由
        {
            path: '/comment/table',
            name: 'comment_table',
            component: () => import('../views/comment/table.vue'),
            meta: {
                index: 0,
                title: '评论列表'
            }
        },
        {
            path: '/comment/view',
            name: 'comment_view',
            component: () => import('../views/comment/view.vue'),
            meta: {
                index: 0,
                title: '评论详情'
            }
        },
        	            // 业主用户路由
        {
            path: '/owner_user/table',
            name: 'owner_user_table',
            component: () => import('../views/owner_user/table.vue'),
            meta: {
                index: 0,
                title: '业主用户列表'
            }
        },
        {
            path: '/owner_user/view',
            name: 'owner_user_view',
            component: () => import('../views/owner_user/view.vue'),
            meta: {
                index: 0,
                title: '业主用户详情'
            }
        },
						            // 租客用户路由
        {
            path: '/tenant_user/table',
            name: 'tenant_user_table',
            component: () => import('../views/tenant_user/table.vue'),
            meta: {
                index: 0,
                title: '租客用户列表'
            }
        },
        {
            path: '/tenant_user/view',
            name: 'tenant_user_view',
            component: () => import('../views/tenant_user/view.vue'),
            meta: {
                index: 0,
                title: '租客用户详情'
            }
        },
						            // 物业用户路由
        {
            path: '/property_users/table',
            name: 'property_users_table',
            component: () => import('../views/property_users/table.vue'),
            meta: {
                index: 0,
                title: '物业用户列表'
            }
        },
        {
            path: '/property_users/view',
            name: 'property_users_view',
            component: () => import('../views/property_users/view.vue'),
            meta: {
                index: 0,
                title: '物业用户详情'
            }
        },
						            // 房屋信息路由
        {
            path: '/housing_information/table',
            name: 'housing_information_table',
            component: () => import('../views/housing_information/table.vue'),
            meta: {
                index: 0,
                title: '房屋信息列表'
            }
        },
        {
            path: '/housing_information/view',
            name: 'housing_information_view',
            component: () => import('../views/housing_information/view.vue'),
            meta: {
                index: 0,
                title: '房屋信息详情'
            }
        },
						            // 房屋类型路由
        {
            path: '/type_of_house/table',
            name: 'type_of_house_table',
            component: () => import('../views/type_of_house/table.vue'),
            meta: {
                index: 0,
                title: '房屋类型列表'
            }
        },
        {
            path: '/type_of_house/view',
            name: 'type_of_house_view',
            component: () => import('../views/type_of_house/view.vue'),
            meta: {
                index: 0,
                title: '房屋类型详情'
            }
        },
						            // 业主报修路由
        {
            path: '/owner_repair/table',
            name: 'owner_repair_table',
            component: () => import('../views/owner_repair/table.vue'),
            meta: {
                index: 0,
                title: '业主报修列表'
            }
        },
        {
            path: '/owner_repair/view',
            name: 'owner_repair_view',
            component: () => import('../views/owner_repair/view.vue'),
            meta: {
                index: 0,
                title: '业主报修详情'
            }
        },
						            // 租客报修路由
        {
            path: '/tenant_repair/table',
            name: 'tenant_repair_table',
            component: () => import('../views/tenant_repair/table.vue'),
            meta: {
                index: 0,
                title: '租客报修列表'
            }
        },
        {
            path: '/tenant_repair/view',
            name: 'tenant_repair_view',
            component: () => import('../views/tenant_repair/view.vue'),
            meta: {
                index: 0,
                title: '租客报修详情'
            }
        },
						            // 业主投诉路由
        {
            path: '/owner_complaints/table',
            name: 'owner_complaints_table',
            component: () => import('../views/owner_complaints/table.vue'),
            meta: {
                index: 0,
                title: '业主投诉列表'
            }
        },
        {
            path: '/owner_complaints/view',
            name: 'owner_complaints_view',
            component: () => import('../views/owner_complaints/view.vue'),
            meta: {
                index: 0,
                title: '业主投诉详情'
            }
        },
						            // 租客投诉路由
        {
            path: '/tenant_complaints/table',
            name: 'tenant_complaints_table',
            component: () => import('../views/tenant_complaints/table.vue'),
            meta: {
                index: 0,
                title: '租客投诉列表'
            }
        },
        {
            path: '/tenant_complaints/view',
            name: 'tenant_complaints_view',
            component: () => import('../views/tenant_complaints/view.vue'),
            meta: {
                index: 0,
                title: '租客投诉详情'
            }
        },
						            // 物业费用路由
        {
            path: '/property_costs/table',
            name: 'property_costs_table',
            component: () => import('../views/property_costs/table.vue'),
            meta: {
                index: 0,
                title: '物业费用列表'
            }
        },
        {
            path: '/property_costs/view',
            name: 'property_costs_view',
            component: () => import('../views/property_costs/view.vue'),
            meta: {
                index: 0,
                title: '物业费用详情'
            }
        },
						            // 社区活动路由
        {
            path: '/community_activities/table',
            name: 'community_activities_table',
            component: () => import('../views/community_activities/table.vue'),
            meta: {
                index: 0,
                title: '社区活动列表'
            }
        },
        {
            path: '/community_activities/view',
            name: 'community_activities_view',
            component: () => import('../views/community_activities/view.vue'),
            meta: {
                index: 0,
                title: '社区活动详情'
            }
        },
						            // 活动类型路由
        {
            path: '/activity_type/table',
            name: 'activity_type_table',
            component: () => import('../views/activity_type/table.vue'),
            meta: {
                index: 0,
                title: '活动类型列表'
            }
        },
        {
            path: '/activity_type/view',
            name: 'activity_type_view',
            component: () => import('../views/activity_type/view.vue'),
            meta: {
                index: 0,
                title: '活动类型详情'
            }
        },
						            // 报名信息路由
        {
            path: '/enrollment_information/table',
            name: 'enrollment_information_table',
            component: () => import('../views/enrollment_information/table.vue'),
            meta: {
                index: 0,
                title: '报名信息列表'
            }
        },
        {
            path: '/enrollment_information/view',
            name: 'enrollment_information_view',
            component: () => import('../views/enrollment_information/view.vue'),
            meta: {
                index: 0,
                title: '报名信息详情'
            }
        },
						    	    // 用户路由
    {
        path: '/user/table',
        name: 'user_table',
        component: () => import('../views/user/table.vue'),
        meta: {
            index: 0,
            title: '用户列表'
        }
    },
    {
        path: '/user/view',
        name: 'user_view',
        component: () => import('../views/user/view.vue'),
        meta: {
            index: 0,
            title: '用户详情'
        }
    },
    {
        path: '/user/info',
        name: 'user_info',
        component: () => import('../views/user/info.vue'),
        meta: {
            index: 0,
            title: '个人信息'
        }
    },
    // 用户组路由
    {
        path: '/user_group/table',
        name: 'user_group_table',
        component: () => import('../views/user_group/table.vue'),
        meta: {
            index: 0,
            title: '用户组列表'
        }
    },
    {
        path: '/user_group/view',
        name: 'user_group_view',
        component: () => import('../views/user_group/view.vue'),
        meta: {
            index: 0,
            title: '用户组详情'
        }
    }
]

const router = new VueRouter({
    mode: 'hash',
    base: process.env.BASE_URL,
    routes
})

router.beforeEach((to, from, next) => {
    let token = to.query.token;
    if (token) {
        $.db.set("token", token, 120);
    }
    next();
})

router.afterEach((to, from, next) => {
    let title = "智慧社区管家物业服务平台-admin";
    document.title = title;
})

export default router
