<template>
  <div class="home">
    <div class="page-header">
      <h1>🎬 电影分享</h1>
      <p>发现和分享精彩的电影作品</p>
    </div>
    
    <div v-if="loading" class="loading">
      <p>正在加载电影列表...</p>
    </div>
    
    <div v-else-if="error" class="error">
      <p>加载失败：{{ error }}</p>
      <p>请检查Supabase配置是否正确</p>
    </div>
    
    <div v-else class="movies-grid">
      <div 
        v-for="movie in movies" 
        :key="movie.id" 
        class="movie-card"
        @click="$router.push(`/movie/${movie.id}`)"
      >
        <img 
          :src="movie.poster_url || 'https://placehold.co/300x400/1e293b/ffffff?text=No+Image'" 
          :alt="movie.title"
          class="movie-poster"
        />
        <div class="movie-info">
          <h3 class="movie-title">{{ movie.title }}</h3>
          <p class="movie-description">{{ movie.description || '暂无描述' }}</p>
          <div class="movie-meta">
            <span class="movie-year">{{ movie.release_year || '年份未知' }}</span>
            <span class="movie-genre">{{ movie.genres?.name || '未分类' }}</span>
          </div>
        </div>
      </div>
    </div>
    
    <div v-if="movies.length === 0 && !loading" class="no-movies">
      <p>暂无电影数据，请先配置Supabase并添加电影信息</p>
    </div>
  </div>
</template>

<script>
import { ref, onMounted } from 'vue'
import { moviesAPI } from '../supabase.js'

export default {
  name: 'Home',
  setup() {
    const movies = ref([])
    const loading = ref(true)
    const error = ref(null)

    const loadMovies = async () => {
      try {
        loading.value = true
        error.value = null
        
        // 真实数据从Supabase获取
        movies.value = await moviesAPI.getAllMovies()
        
      } catch (err) {
        console.error('加载电影失败:', err)
        error.value = err.message
      } finally {
        loading.value = false
      }
    }

    onMounted(() => {
      loadMovies()
    })

    return {
      movies,
      loading,
      error
    }
  }
}
</script>

<style scoped>
.home {
  min-height: 80vh;
}

.page-header {
  text-align: center;
  margin-bottom: 2rem;
  color: var(--text-primary);
}

.page-header h1 {
  font-size: 2.5rem;
  margin-bottom: 0.5rem;
}

.page-header p {
  font-size: 1.2rem;
  color: var(--text-secondary);
}

.movie-card {
  cursor: pointer;
  transition: all 0.3s ease;
}

.movie-card:hover {
  transform: translateY(-5px);
}

.no-movies {
  text-align: center;
  padding: 3rem;
  background: var(--bg-surface);
  border-radius: 12px;
  color: var(--text-muted);
}

.error {
  text-align: center;
  padding: 2rem;
  background: #fee;
  border-radius: 12px;
  color: #c33;
}
</style>