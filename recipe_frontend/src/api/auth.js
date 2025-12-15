import api from './index'

// 用户登录
export const login = (data) => {
  return api.post('/auth/login/', data)
}

// 用户注册
export const register = (data) => {
  return api.post('/auth/register/', data)
}

// 获取用户信息
export const getProfile = () => {
  return api.get('/auth/profile/')
}

// 更新用户信息
export const updateProfile = (data) => {
  return api.patch('/auth/profile/', data)
}

// 获取用户详情
export const getUserDetail = (id) => {
  return api.get(`/auth/users/${id}/`)
}

// 关注用户
export const followUser = (userId) => {
  return api.post('/auth/follows/', { following_id: userId })
}

// 取消关注
export const unfollowUser = (userId) => {
  return api.delete(`/auth/follows/${userId}/`)
}

// 获取关注列表
export const getFollowList = () => {
  return api.get('/auth/follows/')
}