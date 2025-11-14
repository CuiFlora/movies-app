<template>
  <div class="movie-detail-page">
    <div v-if="loading" class="loading">
      <p>正在加载电影详情...</p>
    </div>
    
    <div v-else-if="error" class="error">
      <p>加载失败：{{ error }}</p>
      <button @click="$router.push('/')" class="btn">返回首页</button>
    </div>
    
    <div v-else-if="movie" class="movie-detail">
      <div class="detail-header">
        <img 
          :src="movie.poster_url || 'https://placehold.co/400x600/1e293b/ffffff?text=No+Image'" 
          :alt="movie.title"
          class="detail-poster"
        />
        <div class="detail-info">
          <h1 class="detail-title">{{ movie.title }}</h1>
          <div class="detail-meta">
            <span class="year">{{ movie.release_year || '年份未知' }}</span>
            <span class="genre">{{ movie.genres?.name || '未分类' }}</span>
          </div>
          <p class="detail-description">{{ movie.description || '暂无描述' }}</p>
          <button @click="$router.push('/add-review')" class="btn btn-primary">
            发表影评
          </button>
        </div>
      </div>
      
      <div class="reviews-section">
        <h2>观众评价 ({{ reviews.length }})</h2>
        
        <div v-if="reviewsLoading" class="loading">
          <p>正在加载评论...</p>
        </div>
        
        <div v-else-if="reviews.length === 0" class="no-reviews">
          <p>暂无评论，快来发表第一条影评吧！</p>
        </div>
        
        <div v-else class="reviews-list">
          <div 
            v-for="review in reviews" 
            :key="review.id" 
            class="review-card"
          >
            <div class="review-header">
              <span class="review-author">{{ review.user_name }}</span>
              <div class="review-rating">
                <span class="rating-stars">⭐</span>
                {{ review.rating }}/10
              </div>
            </div>
            <p class="review-text">{{ review.review_text }}</p>
            <div class="review-date">
              {{ formatDate(review.created_at) }}
            </div>
          </div>
        </div>
      </div>
    </div>
    
    <div v-else class="not-found">
      <h2>电影不存在</h2>
      <button @click="$router.push('/')" class="btn">返回首页</button>
    </div>
  </div>
</template>

<script>
import { ref, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { moviesAPI } from '../supabase.js'

export default {
  name: 'MovieDetail',
  setup() {
    const route = useRoute()
    const movie = ref(null)
    const reviews = ref([])
    const loading = ref(true)
    const reviewsLoading = ref(true)
    const error = ref(null)

    const loadMovieDetail = async () => {
      try {
        loading.value = true
        error.value = null
        
        const movieId = parseInt(route.params.id)
        
        // 真实数据从Supabase获取
        movie.value = await moviesAPI.getMovieById(movieId)
        reviews.value = await moviesAPI.getMovieReviews(movieId)
        
      } catch (err) {
        console.error('加载电影详情失败:', err)
        error.value = err.message
      } finally {
        loading.value = false
        reviewsLoading.value = false
      }
    }

    const formatDate = (dateString) => {
      const date = new Date(dateString)
      return date.toLocaleDateString('zh-CN', {
        year: 'numeric',
        month: 'long',
        day: 'numeric'
      })
    }

    onMounted(() => {
      loadMovieDetail()
    })

    return {
      movie,
      reviews,
      loading,
      reviewsLoading,
      error,
      formatDate
    }
  }
}
</script>

<style scoped>
.movie-detail-page {
  min-height: 80vh;
}

.detail-info {
  display: flex;
  flex-direction: column;
  gap: 1rem;
}

  .detail-meta {
    display: flex;
    gap: 1rem;
    color: var(--text-secondary);
  }

  .detail-description {
    font-size: 1.1rem;
    line-height: 1.8;
    color: var(--text-primary);
  }

  .btn-primary {
    align-self: flex-start;
    background: var(--secondary);
  }

  .btn-primary:hover {
    background: var(--secondary);
    filter: brightness(0.9);
  }

  .reviews-section h2 {
    margin-bottom: 1.5rem;
    color: var(--text-primary);
    border-bottom: 2px solid var(--primary);
    padding-bottom: 0.5rem;
  }

  .no-reviews {
    text-align: center;
    padding: 2rem;
    background: var(--bg-secondary);
    border-radius: 8px;
    color: var(--text-muted);
  }

  .review-date {
    margin-top: 1rem;
    font-size: 0.9rem;
    color: var(--text-muted);
  }

  .not-found {
    text-align: center;
    padding: 3rem;
    background: var(--bg-surface);
    border-radius: 12px;
    color: var(--text-muted);
  }
</style>