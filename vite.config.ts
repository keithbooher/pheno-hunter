import { defineConfig } from 'vite';
import RubyPlugin from 'vite-plugin-ruby';
import react from '@vitejs/plugin-react';

export default defineConfig(({ mode }) => ({
  plugins: [RubyPlugin(), react({ include: /\.(jsx?|tsx?)$/ })],
  esbuild: {
    include: /.*\.(jsx?|tsx?)$/,
    loader: 'jsx',
    exclude: [],
  },
  resolve: {
    dedupe: ['react', 'react-dom'],
  },
  optimizeDeps: {
    esbuildOptions: {
      loader: { '.js': 'jsx' },
    },
  },
  build: {
    rollupOptions: {},
  },
  server: {
    host: 'localhost',
    port: 3037,
  },
}));
