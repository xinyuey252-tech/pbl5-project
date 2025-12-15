import api from './index'

// 获取分类列表
export const getCategories = () => {
  return api.get('/categories/')
}

// 获取分类详情
export const getCategoryDetail = (id) => {
  return api.get(`/categories/${id}/`)
}

// 获取分类下的菜谱
export const getCategoryRecipes = (id, params) => {
  return api.get(`/categories/${id}/recipes/`, { params })
}