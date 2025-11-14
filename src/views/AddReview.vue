<template>
  <div class="add-review-page">
    <div class="page-header">
      <h1>📝 发表影评</h1>
      <p>分享你的观影感受</p>
    </div>
    
    <div class="review-form-container">
      <div v-if="loading" class="loading">
        <p>正在加载电影列表...</p>
      </div>
      
      <div v-else-if="error" class="error">
        <p>{{ error }}</p>
      </div>
      
      <form v-else @submit.prevent="submitReview" class="review-form">
        <div class="form-group">
          <label for="movie">选择电影：</label>
          <select 
            id="movie" 
            v-model="form.movie_id" 
            required
            class="form-select"
          >
            <option value="">请选择电影</option>
            <option 
              v-for="movie in movies" 
              :key="movie.id" 
              :value="movie.id"
            >
              {{ movie.title }} ({{ movie.release_year }})
            </option>
          </select>
        </div>
        
        <div class="form-group">
          <label for="username">用户名：</label>
          <input 
            id="username" 
            type="text" 
            v-model="form.user_name" 
            required
            placeholder="请输入你的用户名"
            class="form-input"
          />
        </div>
        
        <div class="form-group">
          <label for="rating">评分 (1-10分)：</label>
          <div class="rating-input">
            <input 
              id="rating" 
              type="range" 
              v-model="form.rating" 
              min="1" 
              max="10" 
              required
              class="slider"
            />
            <span class="rating-value">{{ form.rating }}/10</span>
          </div>
        </div>
        
        <div class="form-group">
          <label for="review">影评内容：</label>
          <textarea 
            id="review" 
            v-model="form.review_text" 
            required
            placeholder="请写下你的观影感受..."
            rows="6"
            class="form-textarea"
          ></textarea>
        </div>
        
        <div class="form-actions">
          <button 
            type="submit" 
            :disabled="submitting"
            class="btn btn-primary"
          >
            {{ submitting ? '提交中...' : '发表影评' }}
          </button>
          <button 
            type="button" 
            @click="$router.push('/')"
            class="btn btn-secondary"
          >
            取消
          </button>
        </div>
      </form>
    </div>
    
    <!-- 成功提示 -->
    <div v-if="success" class="success-message">
      <p>影评发表成功！</p>
      <button @click="resetForm" class="btn">继续发表</button>
      <button @click="$router.push('/')" class="btn btn-secondary">返回首页</button>
    </div>
  </div>
</template>

<script>
import { ref, onMounted, reactive } from 'vue'
import { useRouter } from 'vue-router'
import { moviesAPI } from '../supabase.js'

export default {
  name: 'AddReview',
  setup() {
    const router = useRouter()
    const movies = ref([])
    const loading = ref(true)
    const submitting = ref(false)
    const success = ref(false)
    const error = ref(null)
    
    const form = reactive({
      movie_id: '',
      user_name: '',
      rating: 5,
      review_text: ''
    })

    const loadMovies = async () => {
      try {
        loading.value = true
        error.value = null
        
        // 真实数据从Supabase获取
        movies.value = await moviesAPI.getAllMovies()
        
      } catch (err) {
        console.error('加载电影失败:', err)
        error.value = '加载电影列表失败，请检查网络连接'
      } finally {
        loading.value = false
      }
    }

    const submitReview = async () => {
      try {
        submitting.value = true
        error.value = null
        
        // 表单验证
        if (!form.movie_id || !form.user_name || !form.review_text) {
          throw new Error('请填写完整信息')
        }
        
        if (form.rating < 1 || form.rating > 10) {
          throw new Error('评分必须在1-10之间')
        }
        
        // 真实提交到Supabase
        await moviesAPI.addReview({
          movie_id: parseInt(form.movie_id),
          user_name: form.user_name,
          rating: parseInt(form.rating),
          review_text: form.review_text
        })
        
        success.value = true
        
      } catch (err) {
        console.error('提交影评失败:', err)
        error.value = err.message
      } finally {
        submitting.value = false
      }
    }

    const resetForm = () => {
      Object.assign(form, {
        movie_id: '',
        user_name: '',
        rating: 5,
        review_text: ''
      })
      success.value = false
      error.value = null
    }

    onMounted(() => {
      loadMovies()
    })

    return {
      movies,
      form,
      loading,
      submitting,
      success,
      error,
      submitReview,
      resetForm
    }
  }
}
</script>

<style scoped>
.add-review-page {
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

.review-form-container {
  background: white;
  border-radius: 12px;
  padding: 2rem;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
}

.form-select,
.form-input,
.form-textarea {
  width: 100%;
  padding: 0.75rem;
  border: 1px solid #ddd;
  border-radius: 4px;
  font-size: 1rem;
  transition: border-color 0.3s;
}

.form-select:focus,
.form-input:focus,
.form-textarea:focus {
  outline: none;
  border-color: #667eea;
}

.rating-input {
  display: flex;
  align-items: center;
  gap: 1rem;
}

.slider {
  flex: 1;
  height: 8px;
  border-radius: 4px;
  background: #ddd;
  outline: none;
}

.slider::-webkit-slider-thumb {
  appearance: none;
  width: 20px;
  height: 20px;
  border-radius: 50%;
  background: #667eea;
  cursor: pointer;
}

.rating-value {
  min-width: 50px;
  text-align: center;
  font-weight: bold;
  color: #667eea;
}

.form-actions {
  display: flex;
  gap: 1rem;
  justify-content: flex-end;
  margin-top: 2rem;
}

.btn-secondary {
  background: #6b7280;
}

.btn-secondary:hover {
  background: #4b5563;
}

.btn:disabled {
  opacity: 0.6;
  cursor: not-allowed;
}

.success-message {
  text-align: center;
  padding: 2rem;
  background: #ecfdf5;
  border-radius: 12px;
  color: #065f46;
  margin-top: 2rem;
}

.success-message p {
  font-size: 1.2rem;
  margin-bottom: 1rem;
}

@media (max-width: 768px) {
  .review-form-container {
    padding: 1rem;
  }
  
  .form-actions {
    flex-direction: column;
  }
}
</style>