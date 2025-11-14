import { createRouter, createWebHistory } from 'vue-router'
import Home from '../views/Home.vue'
import MovieDetail from '../views/MovieDetail.vue'
import AddReview from '../views/AddReview.vue'
import Genres from '../views/Genres.vue'

const routes = [
  {
    path: '/',
    name: 'Home',
    component: Home
  },
  {
    path: '/movie/:id',
    name: 'MovieDetail',
    component: MovieDetail
  },
  {
    path: '/add-review',
    name: 'AddReview',
    component: AddReview
  },
  {
    path: '/genres',
    name: 'Genres',
    component: Genres
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

export default router