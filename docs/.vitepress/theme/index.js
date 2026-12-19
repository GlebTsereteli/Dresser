import DefaultTheme from 'vitepress/theme'
import ZoomImage from './components/ZoomImage.vue'
import './custom.css'
import './colors.css'

export default {
  ...DefaultTheme,
  enhanceApp({ app }) {
    app.component('ZoomImage', ZoomImage)
  }
}
