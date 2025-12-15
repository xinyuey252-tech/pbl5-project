<template>
  <div class="recipes-container">
    <div class="recipes-header">
      <h1>菜谱列表</h1>
      <div class="filter-bar">
        <el-select v-model="filters.category" placeholder="选择分类" clearable>
          <el-option
            v-for="cat in categories"
            :key="cat.id"
            :label="cat.name"
            :value="cat.id"
          />
        </el-select>
        <el-select v-model="filters.difficulty" placeholder="难度" clearable>
          <el-option label="简单" :value="1" />
          <el-option label="中等" :value="2" />
          <el-option label="困难" :value="3" />
        </el-select>
        <el-button type="primary" @click="handleFilter">筛选</el-button>
        <el-button @click="handleReset">重置</el-button>
      </div>
    </div>

    <el-row :gutter="20" class="recipes-list">
      <el-col
        v-for="recipe in recipes"
        :key="recipe.id"
        :xs="24"
        :sm="12"
        :md="8"
        :lg="6"
        class="recipe-item"
      >
        <el-card :body-style="{ padding: '0px' }" shadow="hover" @click="viewRecipe(recipe.id)">
          <el-image :src="recipe.cover_image || '/images/default-recipe.jpg'" class="recipe-image" fit="cover" />
          <div class="recipe-info">
            <h3>{{ recipe.title }}</h3>
            <p class="recipe-desc">{{ recipe.description }}</p>
            <div class="recipe-meta">
              <span class="author">by {{ recipe.author?.nickname || '匿名' }}</span>
              <el-tag :type="getDifficultyType(recipe.difficulty)" size="small">
                {{ getDifficultyText(recipe.difficulty) }}
              </el-tag>
            </div>
            <div class="recipe-stats">
              <span><el-icon><View /></el-icon> {{ recipe.view_count }}</span>
              <span><el-icon><Star /></el-icon> {{ recipe.like_count }}</span>
              <span><el-icon><Clock /></el-icon> {{ recipe.cook_time }}分钟</span>
            </div>
          </div>
        </el-card>
      </el-col>
    </el-row>

    <div class="pagination-wrapper">
      <el-pagination
        v-model:current-page="pagination.page"
        v-model:page-size="pagination.size"
        :page-sizes="[12, 24, 36]"
        :total="pagination.total"
        layout="total, sizes, prev, pager, next, jumper"
        @size-change="handleSizeChange"
        @current-change="handleCurrentChange"
      />
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { View, Star, Clock } from '@element-plus/icons-vue'

const router = useRouter()

const recipes = ref([])
const categories = ref([])

const filters = reactive({
  category: '',
  difficulty: '',
  search: ''
})

const pagination = reactive({
  page: 1,
  size: 12,
  total: 0
})

const getDifficultyText = (difficulty) => {
  const map = { 1: '简单', 2: '中等', 3: '困难' }
  return map[difficulty] || '未知'
}

const getDifficultyType = (difficulty) => {
  const map = { 1: 'success', 2: 'warning', 3: 'danger' }
  return map[difficulty] || 'info'
}

const fetchRecipes = async () => {
  try {
    // TODO: 调用API获取菜谱列表
    // const params = { ...filters, page: pagination.page, page_size: pagination.size }
    // const response = await getRecipes(params)
    // recipes.value = response.data.results
    // pagination.total = response.data.count

    // 模拟数据
    recipes.value = [
      {
        id: 1,
        title: '宫保鸡丁',
        description: '经典川菜，酸甜可口',
        cover_image: '/images/recipes/gongbao.jpg',
        author: { nickname: '川菜大师' },
        difficulty: 2,
        view_count: 1234,
        like_count: 567,
        cook_time: 30
      }
    ]
    pagination.total = 50
  } catch (error) {
    console.error('获取菜谱列表失败:', error)
  }
}

const fetchCategories = async () => {
  try {
    // TODO: 调用API获取分类列表
    // const response = await getCategories()
    // categories.value = response.data

    // 模拟数据
    categories.value = [
      { id: 1, name: '川菜' },
      { id: 2, name: '粤菜' },
      { id: 3, name: '家常菜' }
    ]
  } catch (error) {
    console.error('获取分类失败:', error)
  }
}

const viewRecipe = (id) => {
  router.push(`/recipe/${id}`)
}

const handleFilter = () => {
  pagination.page = 1
  fetchRecipes()
}

const handleReset = () => {
  Object.assign(filters, {
    category: '',
    difficulty: '',
    search: ''
  })
  pagination.page = 1
  fetchRecipes()
}

const handleSizeChange = (val) => {
  pagination.size = val
  fetchRecipes()
}

const handleCurrentChange = (val) => {
  pagination.page = val
  fetchRecipes()
}

onMounted(() => {
  fetchCategories()
  fetchRecipes()
})
</script>

<style scoped>
.recipes-container {
  padding: 20px;
}

.recipes-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 30px;
}

.recipes-header h1 {
  margin: 0;
  color: #303133;
}

.filter-bar {
  display: flex;
  gap: 10px;
}

.recipes-list {
  margin-bottom: 30px;
}

.recipe-item {
  margin-bottom: 20px;
}

.recipe-info {
  padding: 15px;
}

.recipe-info h3 {
  margin: 0 0 10px 0;
  font-size: 16px;
  color: #303133;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.recipe-desc {
  color: #606266;
  font-size: 14px;
  margin: 0 0 10px 0;
  overflow: hidden;
  text-overflow: ellipsis;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
}

.recipe-meta {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 10px;
}

.author {
  color: #909399;
  font-size: 14px;
}

.recipe-stats {
  display: flex;
  gap: 15px;
  font-size: 14px;
  color: #909399;
}

.recipe-stats .el-icon {
  margin-right: 5px;
}

.pagination-wrapper {
  display: flex;
  justify-content: center;
}
</style>