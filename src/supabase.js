import { createClient } from '@supabase/supabase-js'

// 请替换为你的 Supabase 项目配置
const supabaseUrl = 'https://vhjshsvpexqgjnfhsukg.supabase.co'
const supabaseKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InZoanNoc3ZwZXhxZ2puZmhzdWtnIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjMwOTc2MDcsImV4cCI6MjA3ODY3MzYwN30.BXUc3-ouwjcqOIthaFvpBCNkNDcUBzsr25_gP9gH4ik'

export const supabase = createClient(supabaseUrl, supabaseKey)

// 电影相关操作
export const moviesAPI = {
  // 获取所有电影
  async getAllMovies() {
    const { data, error } = await supabase
      .from('movies')
      .select(`
        *,
        genres (name)
      `)
    
    if (error) throw error
    return data
  },

  // 根据ID获取电影详情
  async getMovieById(id) {
    const { data, error } = await supabase
      .from('movies')
      .select(`
        *,
        genres (name)
      `)
      .eq('id', id)
      .single()
    
    if (error) throw error
    return data
  },

  // 获取电影的所有评论
  async getMovieReviews(movieId) {
    const { data, error } = await supabase
      .from('recommendations')
      .select('*')
      .eq('movie_id', movieId)
      .order('created_at', { ascending: false })
    
    if (error) throw error
    return data
  },

  // 添加新评论
  async addReview(reviewData) {
    const { data, error } = await supabase
      .from('recommendations')
      .insert([reviewData])
      .select()
    
    if (error) throw error
    return data
  }
}

// 电影类型相关操作
export const genresAPI = {
  // 获取所有电影类型
  async getAllGenres() {
    const { data, error } = await supabase
      .from('genres')
      .select('*')
      .order('name')
    
    if (error) throw error
    return data
  }
}