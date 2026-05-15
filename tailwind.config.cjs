/** @type {import('tailwindcss').Config} */
module.exports = {
  content: [
    './app/frontend/**/*.{js,jsx}',
    './app/views/**/*.html.erb',
  ],
  theme: {
    extend: {
      colors: {
        green: {
          950: '#0d2e10',
        }
      }
    },
  },
  plugins: [],
}
