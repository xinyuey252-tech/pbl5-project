<template>
  <div class="home-container">
    <!-- 轮播图 -->
    <el-carousel :interval="4000" type="card" height="400px" class="carousel">
      <el-carousel-item v-for="item in carouselItems" :key="item.id">
        <div class="carousel-item" :style="{ backgroundImage: `url(${item.image})` }">
          <div class="carousel-content">
            <h2>{{ item.title }}</h2>
            <p>{{ item.description }}</p>
            <el-button type="primary" @click="$router.push(`/recipe/${item.id}`)">
              查看详情
            </el-button>
          </div>
        </div>
      </el-carousel-item>
    </el-carousel>

    <!-- 分类导航 -->
    <div class="categories-section">
      <h2 class="section-title">菜谱分类</h2>
      <el-row :gutter="20">
        <el-col
          v-for="category in categories"
          :key="category.id"
          :span="4"
          class="category-col"
        >
          <div class="category-card" @click="handleCategoryClick(category.id)">
            <el-image :src="category.icon" fit="cover" class="category-icon" />
            <span class="category-name">{{ category.name }}</span>
          </div>
        </el-col>
      </el-row>
    </div>

    <!-- 推荐菜谱 -->
    <div class="recommend-section">
      <h2 class="section-title">推荐菜谱</h2>
      <el-row :gutter="20">
        <el-col
          v-for="recipe in recommendRecipes"
          :key="recipe.id"
          :span="6"
          class="recipe-col"
        >
          <el-card :body-style="{ padding: '0px' }" class="recipe-card" shadow="hover">
            <el-image :src="recipe.cover_image" class="recipe-image" fit="cover" />
            <div class="recipe-info">
              <h3 class="recipe-title">{{ recipe.title }}</h3>
              <div class="recipe-meta">
                <span class="recipe-author">{{ recipe.author.nickname }}</span>
                <span class="recipe-difficulty">{{ getDifficultyText(recipe.difficulty) }}</span>
              </div>
              <div class="recipe-stats">
                <el-icon><View /></el-icon>
                <span>{{ recipe.view_count }}</span>
                <el-icon><Star /></el-icon>
                <span>{{ recipe.like_count }}</span>
              </div>
            </div>
          </el-card>
        </el-col>
      </el-row>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { View, Star } from '@element-plus/icons-vue'

const router = useRouter()

// 轮播图数据
const carouselItems = ref([
  {
    id: 1,
    title: '宫保鸡丁',
    description: '经典川菜，酸甜可口，营养丰富',
    image: '/images/recipes/gongbao.jpg'
  },
  {
    id: 2,
    title: '西红柿炒鸡蛋',
    description: '家常菜，简单易学，营养丰富',
    image: '/images/recipes/tomato-egg.jpg'
  },
  {
    id: 3,
    title: '麻婆豆腐',
    description: '四川传统名菜，麻辣鲜香',
    image: '/images/recipes/mapo-tofu.jpg'
  }
])

// 分类数据
const categories = ref([
  { id: 1, name: '川菜', icon: '/images/categories/chuancai.jpg' },
  { id: 2, name: '粤菜', icon: '/images/categories/yuecai.jpg' },
  { id: 3, name: '湘菜', icon: '/images/categories/xiangcai.jpg' },
  { id: 4, name: '家常菜', icon: '/images/categories/jiachangcai.jpg' },
  { id: 5, name: '西餐', icon: '/images/categories/xican.jpg' },
  { id: 6, name: '甜品', icon: '/images/categories/tianpin.jpg' }
])

// 推荐菜谱数据
const recommendRecipes = ref([
  {
    id: 1,
    title: '红烧肉',
    cover_image: '/images/recipes/hongshaorou.jpg',
    author: { nickname: '美食达人' },
    difficulty: 2,
    view_count: 1234,
    like_count: 567
  },
  {
    id: 2,
    title: '清蒸鲈鱼',
    cover_image: '/images/recipes/qingzheng-luyu.jpg',
    author: { nickname: '厨艺大师' },
    difficulty: 3,
    view_count: 987,
    like_count: 432
  },
  {
    id: 3,
    title: '糖醋排骨',
    cover_image: '/images/recipes/tangcu-paigu.jpg',
    author: { nickname: '厨房新手' },
    difficulty: 2,
    view_count: 2345,
    like_count: 890
  },
  {
    id: 4,
    title: '蒜蓉粉丝蒸扇贝',
    cover_image: '/images/recipes/suanrong-fensi.jpg',
    author: { nickname: '海鲜料理师' },
    difficulty: 3,
    view_count: 765,
    like_count: 321
  }
])

// 获取难度文本
const getDifficultyText = (difficulty) => {
  const map = {
    1: '简单',
    2: '中等',
    3: '困难'
  }
  return map[difficulty] || '未知'
}

// 点击分类
const handleCategoryClick = (categoryId) => {
  router.push({
    name: 'Recipes',
    query: { category: categoryId }
  })
}

onMounted(() => {
  // TODO: 从API获取真实数据
})
</script>

<style scoped>
.home-container {
  padding: 20px 0;
}

.carousel {
  margin-bottom: 40px;
}

.carousel-item {
  height: 100%;
  background-size: cover;
  background-position: center;
  border-radius: 10px;
  display: flex;
  align-items: flex-end;
}

.carousel-content {
  background: rgba(0, 0, 0, 0.5);
  color: white;
  padding: 30px;
  border-radius: 0 0 10px 10px;
  width: 100%;
}

.carousel-content h2 {
  margin: 0 0 10px 0;
  font-size: 28px;
}

.carousel-content p {
  margin: 0 0 20px 0;
  font-size: 16px;
}

.section-title {
  font-size: 24px;
  color: #303133;
  margin-bottom: 20px;
  padding-left: 10px;
  border-left: 4px solid #409eff;
}

.categories-section {
  margin-bottom: 40px;
}

.category-col {
  margin-bottom: 20px;
}

.category-card {
  display: flex;
  flex-direction: column;
  align-items: center;
  cursor: pointer;
  transition: all 0.3s;
  padding: 15px;
  border-radius: 10px;
  background: #fff;
  box-shadow: 0 2px 12px 0 rgba(0, 0, 0, 0.1);
}

.category-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 5px 15px 0 rgba(0, 0, 0, 0.2);
}

.category-icon {
  width: 60px;
  height: 60px;
  border-radius: 50%;
  margin-bottom: 10px;
}

.category-name {
  font-size: 14px;
  color: #303133;
}

.recommend-section {
  margin-bottom: 40px;
}

.recipe-col {
  margin-bottom: 20px;
}

.recipe-card {
  cursor: pointer;
  transition: all 0.3s;
}

.recipe-card:hover {
  transform: translateY(-5px);
}

.recipe-image {
  width: 100%;
  height: 200px;
}

.recipe-info {
  padding: 15px;
}

.recipe-title {
  font-size: 16px;
  color: #303133;
  margin: 0 0 10px 0;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.recipe-meta {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 10px;
  font-size: 14px;
  color: #909399;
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
</style>