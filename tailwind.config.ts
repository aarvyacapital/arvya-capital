import type { Config } from 'tailwindcss';
const config: Config = { content: ['./app/**/*.{ts,tsx}', './components/**/*.{ts,tsx}'], theme: { extend: { colors: { gold: '#d4af37', 'gold-2': '#f6d365', ink: '#050505', panel: '#101010' }, boxShadow: { gold: '0 0 35px rgba(212,175,55,.25)' } } }, plugins: [] };
export default config;
