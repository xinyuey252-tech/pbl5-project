import api from './index'

// 获取菜谱列表
export const getRecipes = (params) => {
  return api.get('/recipes/', { params })
}

// 获取菜谱详情
export const getRecipeDetail = (id) => {
  return api.get(`/recipes/${id}/`)
}

// 创建菜谱
export const createRecipe = (data) => {
  return api.post('/recipes/', data)
}

// 更新菜谱
export const updateRecipe = (id, data) => {
  return api.patch(`/recipes/${id}/`, data)
}

// 删除菜谱
export const deleteRecipe = (id) => {
  return api.delete(`/recipes/${id}/`)
}

// 获取我的菜谱
export const getMyRecipes = (params) => {
  return api.get('/recipes/my/', { params })
}

// 点赞菜谱
export const likeRecipe = (id) => {
  return api.post(`/recipes/${id}/like/`)
}

// 取消点赞
export const unlikeRecipe = (id) => {
  return api.delete(`/recipes/${id}/like/`)
}

// 收藏菜谱
export const collectRecipe = (data) => {
  return api.post('/collections/items/', data)
}

// 取消收藏
export const uncollectRecipe = (recipeId, collectionId) => {
  return api.delete(`/collections/items/${collectionId}/recipes/${recipeId}/`)
}