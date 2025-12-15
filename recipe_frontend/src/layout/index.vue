<template>
  <div class="layout-container">
    <el-container>
      <!-- 头部导航 -->
      <el-header class="header">
        <div class="header-content">
          <div class="logo">
            <router-link to="/home" class="logo-link">
              <el-icon size="30"><Bowl /></el-icon>
              <span class="logo-text">菜谱分享</span>
            </router-link>
          </div>

          <el-menu
            :default-active="$route.path"
            mode="horizontal"
            :router="true"
            class="nav-menu"
          >
            <el-menu-item index="/home">首页</el-menu-item>
            <el-menu-item index="/recipes">菜谱</el-menu-item>
            <el-menu-item index="/categories">分类</el-menu-item>
          </el-menu>

          <div class="header-actions">
            <!-- 搜索框 -->
            <el-input
              v-model="searchKeyword"
              placeholder="搜索菜谱..."
              class="search-input"
              @keyup.enter="handleSearch"
            >
              <template #suffix>
                <el-icon class="el-input__icon" @click="handleSearch">
                  <Search />
                </el-icon>
              </template>
            </el-input>

            <!-- 用户菜单 -->
            <div v-if="userStore.isLoggedIn" class="user-menu">
              <el-dropdown>
                <span class="user-info">
                  <el-avatar :size="35" :src="userStore.userInfo.avatar">
                    {{ userStore.userInfo.nickname?.[0] || 'U' }}
                  </el-avatar>
                  <span class="username">{{ userStore.userInfo.nickname || userStore.userInfo.username }}</span>
                  <el-icon class="el-icon--right">
                    <arrow-down />
                  </el-icon>
                </span>
                <template #dropdown>
                  <el-dropdown-menu>
                    <el-dropdown-item @click="$router.push('/profile')">
                      <el-icon><User /></el-icon>
                      个人中心
                    </el-dropdown-item>
                    <el-dropdown-item @click="$router.push('/my-recipes')">
                      <el-icon><Document /></el-icon>
                      我的菜谱
                    </el-dropdown-item>
                    <el-dropdown-item @click="$router.push('/collections')">
                      <el-icon><Star /></el-icon>
                      我的收藏
                    </el-dropdown-item>
                    <el-dropdown-item divided @click="handleLogout">
                      <el-icon><SwitchButton /></el-icon>
                      退出登录
                    </el-dropdown-item>
                  </el-dropdown-menu>
                </template>
              </el-dropdown>
            </div>

            <div v-else class="auth-buttons">
              <el-button type="primary" @click="$router.push('/login')">登录</el-button>
              <el-button @click="$router.push('/register')">注册</el-button>
            </div>
          </div>
        </div>
      </el-header>

      <!-- 主要内容 -->
      <el-main class="main-content">
        <router-view />
      </el-main>

      <!-- 页脚 -->
      <el-footer class="footer">
        <div class="footer-content">
          <p>&copy; 2024 菜谱分享系统. All rights reserved.</p>
        </div>
      </el-footer>
    </el-container>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import { useUserStore } from '@/stores/user'
import { ElMessageBox } from 'element-plus'
import { Search, ArrowDown, User, Document, Star, SwitchButton, Bowl } from '@element-plus/icons-vue'

const router = useRouter()
const userStore = useUserStore()
const searchKeyword = ref('')

// 搜索
const handleSearch = () => {
  if (searchKeyword.value.trim()) {
    router.push({
      name: 'Recipes',
      query: { search: searchKeyword.value }
    })
  }
}

// 退出登录
const handleLogout = () => {
  ElMessageBox.confirm('确定要退出登录吗？', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    userStore.logout()
    router.push('/home')
  })
}
</script>

<style scoped>
.layout-container {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

.header {
  background: #fff;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  padding: 0;
}

.header-content {
  height: 100%;
  max-width: 1200px;
  margin: 0 auto;
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 0 20px;
}

.logo {
  display: flex;
  align-items: center;
}

.logo-link {
  display: flex;
  align-items: center;
  text-decoration: none;
  color: #303133;
}

.logo-text {
  margin-left: 10px;
  font-size: 24px;
  font-weight: bold;
  color: #409eff;
}

.nav-menu {
  flex: 1;
  margin-left: 40px;
  border-bottom: none;
}

.header-actions {
  display: flex;
  align-items: center;
  gap: 20px;
}

.search-input {
  width: 300px;
}

.user-menu {
  cursor: pointer;
}

.user-info {
  display: flex;
  align-items: center;
  gap: 8px;
  color: #303133;
}

.username {
  font-size: 14px;
}

.auth-buttons {
  display: flex;
  gap: 10px;
}

.main-content {
  max-width: 1200px;
  margin: 0 auto;
  padding: 20px;
  flex: 1;
}

.footer {
  background: #545c64;
  color: #fff;
  padding: 20px 0;
}

.footer-content {
  max-width: 1200px;
  margin: 0 auto;
  text-align: center;
}
</style>