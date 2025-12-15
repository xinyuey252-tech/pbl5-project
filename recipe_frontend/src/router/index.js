import { createRouter, createWebHistory } from 'vue-router'
import { useUserStore } from '@/stores/user'

const routes = [
  {
    path: '/',
    name: 'Layout',
    component: () => import('@/layout/index.vue'),
    redirect: '/home',
    children: [
      {
        path: '/home',
        name: 'Home',
        component: () => import('@/views/home/index.vue'),
        meta: { title: '首页' }
      },
      {
        path: '/recipes',
        name: 'Recipes',
        component: () => import('@/views/recipes/index.vue'),
        meta: { title: '菜谱列表' }
      },
      {
        path: '/recipe/:id',
        name: 'RecipeDetail',
        component: () => import('@/views/recipes/detail.vue'),
        meta: { title: '菜谱详情' }
      },
      {
        path: '/categories',
        name: 'Categories',
        component: () => import('@/views/categories/index.vue'),
        meta: { title: '分类浏览' }
      },
      {
        path: '/profile',
        name: 'Profile',
        component: () => import('@/views/user/profile.vue'),
        meta: { title: '个人中心', requiresAuth: true }
      },
      {
        path: '/my-recipes',
        name: 'MyRecipes',
        component: () => import('@/views/user/my-recipes.vue'),
        meta: { title: '我的菜谱', requiresAuth: true }
      },
      {
        path: '/collections',
        name: 'Collections',
        component: () => import('@/views/user/collections.vue'),
        meta: { title: '我的收藏', requiresAuth: true }
      },
      {
        path: '/create-recipe',
        name: 'CreateRecipe',
        component: () => import('@/views/recipes/create.vue'),
        meta: { title: '发布菜谱', requiresAuth: true }
      },
      {
        path: '/edit-recipe/:id',
        name: 'EditRecipe',
        component: () => import('@/views/recipes/edit.vue'),
        meta: { title: '编辑菜谱', requiresAuth: true }
      }
    ]
  },
  {
    path: '/login',
    name: 'Login',
    component: () => import('@/views/auth/login.vue'),
    meta: { title: '登录' }
  },
  {
    path: '/register',
    name: 'Register',
    component: () => import('@/views/auth/register.vue'),
    meta: { title: '注册' }
  },
  {
    path: '/:pathMatch(.*)*',
    name: 'NotFound',
    component: () => import('@/views/error/404.vue'),
    meta: { title: '页面不存在' }
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

// 路由守卫
router.beforeEach((to, from, next) => {
  const userStore = useUserStore()
  const token = userStore.token

  if (to.meta.requiresAuth && !token) {
    next({ name: 'Login', query: { redirect: to.fullPath } })
  } else {
    next()
  }
})

export default router