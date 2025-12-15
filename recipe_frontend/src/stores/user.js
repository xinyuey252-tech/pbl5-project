import { defineStore } from 'pinia'
import { ref, computed } from 'vue'
import { ElMessage } from 'element-plus'
import api from '@/api'

export const useUserStore = defineStore('user', () => {
  const token = ref(localStorage.getItem('token') || '')
  const userInfo = ref(JSON.parse(localStorage.getItem('userInfo') || '{}'))
  const isLoggedIn = computed(() => !!token.value)

  // 登录
  const login = async (credentials) => {
    try {
      const response = await api.post('/auth/login/', credentials)
      const { user, tokens } = response.data

      token.value = tokens.access
      userInfo.value = user

      localStorage.setItem('token', tokens.access)
      localStorage.setItem('refreshToken', tokens.refresh)
      localStorage.setItem('userInfo', JSON.stringify(user))

      ElMessage.success('登录成功')
      return response
    } catch (error) {
      ElMessage.error(error.response?.data?.message || '登录失败')
      throw error
    }
  }

  // 注册
  const register = async (userData) => {
    try {
      const response = await api.post('/auth/register/', userData)
      const { user, tokens } = response.data

      token.value = tokens.access
      userInfo.value = user

      localStorage.setItem('token', tokens.access)
      localStorage.setItem('refreshToken', tokens.refresh)
      localStorage.setItem('userInfo', JSON.stringify(user))

      ElMessage.success('注册成功')
      return response
    } catch (error) {
      ElMessage.error(error.response?.data?.message || '注册失败')
      throw error
    }
  }

  // 退出登录
  const logout = () => {
    token.value = ''
    userInfo.value = {}
    localStorage.removeItem('token')
    localStorage.removeItem('refreshToken')
    localStorage.removeItem('userInfo')
    ElMessage.success('已退出登录')
  }

  // 获取用户信息
  const fetchProfile = async () => {
    try {
      const response = await api.get('/auth/profile/')
      userInfo.value = response.data
      localStorage.setItem('userInfo', JSON.stringify(response.data))
      return response
    } catch (error) {
      console.error('获取用户信息失败:', error)
      throw error
    }
  }

  // 更新用户信息
  const updateProfile = async (data) => {
    try {
      const response = await api.patch('/auth/profile/', data)
      userInfo.value = { ...userInfo.value, ...response.data }
      localStorage.setItem('userInfo', JSON.stringify(userInfo.value))
      ElMessage.success('更新成功')
      return response
    } catch (error) {
      ElMessage.error(error.response?.data?.message || '更新失败')
      throw error
    }
  }

  return {
    token,
    userInfo,
    isLoggedIn,
    login,
    register,
    logout,
    fetchProfile,
    updateProfile
  }
})