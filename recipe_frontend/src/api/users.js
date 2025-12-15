import api from './index'

// 收藏相关
export const getCollections = () => {
  return api.get('/collections/')
}

export const createCollection = (data) => {
  return api.post('/collections/', data)
}

export const updateCollection = (id, data) => {
  return api.patch(`/collections/${id}/`, data)
}

export const deleteCollection = (id) => {
  return api.delete(`/collections/${id}/`)
}

// 评论相关
export const getReviews = (recipeId) => {
  return api.get(`/reviews/?recipe=${recipeId}`)
}

export const createReview = (data) => {
  return api.post('/reviews/', data)
}

export const updateReview = (id, data) => {
  return api.patch(`/reviews/${id}/`, data)
}

export const deleteReview = (id) => {
  return api.delete(`/reviews/${id}/`)
}