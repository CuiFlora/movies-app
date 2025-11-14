<template>
  <div class="genres-page">
    <div class="page-header">
      <h1>🎭 电影分类</h1>
      <p>按类型浏览你喜欢的电影</p>
    </div>
    
    <div v-if="loading" class="loading">
      <p>正在加载分类信息...</p>
    </div>
    
    <div v-else-if="error" class="error">
      <p>加载失败：{{ error }}</p>
      <button @click="loadGenres" class="btn">重新加载</button>
    </div>
    
    <div v-else class="genres-container">
      <!-- 分类导航 -->
      <div class="genres-nav">
        <button 
          v-for="genre in genres" 
          :key="genre.id"
          :class="['genre-tab', { active: selectedGenreId === genre.id }]"
          @click="selectGenre(genre.id)"
        >
          {{ genre.name }}
        </button>
      </div>
      
      <!-- 电影列表 -->
      <div v-if="moviesLoading" class="loading">
        <p>正在加载电影...</p>
      </div>
      
      <div v-else-if="filteredMovies.length === 0" class="no-movies">
        <p v-if="selectedGenreId">该分类下暂无电影</p>
        <p v-else>请选择一个分类</p>
      </div>
      
      <div v-else class="movies-grid">
        <div 
          v-for="movie in filteredMovies" 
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
    </div>
  </div>
</template>

<script>
import { ref, onMounted, computed } from 'vue'
import { genresAPI, moviesAPI } from '../supabase.js'

export default {
  name: 'Genres',
  setup() {
    const genres = ref([])
    const allMovies = ref([])
    const selectedGenreId = ref(null)
    const loading = ref(true)
    const moviesLoading = ref(false)
    const error = ref(null)

    const loadGenres = async () => {
      try {
        loading.value = true
        error.value = null
        
        // 加载所有电影类型
        genres.value = await genresAPI.getAllGenres()
        
        // 如果存在类型，默认选择第一个
        if (genres.value.length > 0) {
          selectedGenreId.value = genres.value[0].id
        }
        
      } catch (err) {
        console.error('加载分类失败:', err)
        error.value = err.message
      } finally {
        loading.value = false
      }
    }

    const loadMovies = async () => {
      try {
        moviesLoading.value = true
        
        // 加载所有电影
        allMovies.value = await moviesAPI.getAllMovies()
        
      } catch (err) {
        console.error('加载电影失败:', err)
      } finally {
        moviesLoading.value = false
      }
    }

    const selectGenre = (genreId) => {
      selectedGenreId.value = genreId
    }

    // 计算属性：根据选择的类型筛选电影
    const filteredMovies = computed(() => {
      if (!selectedGenreId.value) return []
      
      return allMovies.value.filter(movie => 
        movie.genre_id === selectedGenreId.value
      )
    })

    onMounted(async () => {
      await loadGenres()
      await loadMovies()
    })

    return {
      genres,
      selectedGenreId,
      filteredMovies,
      loading,
      moviesLoading,
      error,
      loadGenres,
      selectGenre
    }
  }
}
</script>

<style scoped>
.genres-page {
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

  .genres-nav {
    display: flex;
    flex-wrap: wrap;
    gap: 0.5rem;
    justify-content: center;
    margin-bottom: 2rem;
    padding: 1rem;
    background: var(--bg-secondary);
    border-radius: 12px;
    border: 1px solid var(--border-light);
  }

  .genre-tab {
    padding: 0.75rem 1.5rem;
    border: 2px solid var(--primary);
    background: transparent;
    color: var(--primary);
    border-radius: 25px;
    cursor: pointer;
    transition: all 0.3s ease;
    font-weight: 500;
  }

  .genre-tab:hover {
    background: rgba(79, 70, 229, 0.1);
    transform: translateY(-2px);
  }

  .genre-tab.active {
    background: var(--primary);
    color: white;
    box-shadow: var(--shadow-md);
  }

.genres-container {
  max-width: 1200px;
  margin: 0 auto;
}

.movies-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
  gap: 2rem;
  padding: 1rem 0;
}

  .movie-card {
    background: var(--bg-card);
    border-radius: 12px;
    overflow: hidden;
    border: 1px solid var(--border-light);
    box-shadow: var(--shadow-md);
    cursor: pointer;
    transition: all 0.3s ease;
  }

  .movie-card:hover {
    transform: translateY(-5px);
    box-shadow: var(--shadow-xl);
    border-color: var(--primary-light);
  }

.movie-poster {
  width: 100%;
  height: 400px;
  object-fit: cover;
}

.movie-info {
  padding: 1.5rem;
}

  .movie-title {
    font-size: 1.3rem;
    font-weight: bold;
    margin-bottom: 0.5rem;
    color: var(--text-primary);
  }

  .movie-description {
    color: var(--text-secondary);
    line-height: 1.6;
    margin-bottom: 1rem;
    display: -webkit-box;
    -webkit-line-clamp: 3;
    -webkit-box-orient: vertical;
    overflow: hidden;
  }

  .movie-meta {
    display: flex;
    justify-content: space-between;
    color: var(--text-muted);
    font-size: 0.9rem;
  }

  .no-movies {
    text-align: center;
    padding: 3rem;
    background: var(--bg-card);
    border-radius: 12px;
    color: var(--text-muted);
    margin-top: 2rem;
    border: 1px solid var(--border-light);
  }

@media (max-width: 768px) {
  .genres-nav {
    flex-direction: column;
    align-items: center;
  }
  
  .genre-tab {
    width: 100%;
    text-align: center;
  }
  
  .movies-grid {
    grid-template-columns: 1fr;
    gap: 1rem;
  }
  
  .movie-card {
    margin: 0 1rem;
  }
}
</style>