/** @type {import('tailwindcss').Config} */
export default {
  content: ['./index.html', './src/**/*.{js,ts,jsx,tsx}'],
  darkMode: 'class',
  theme: {
    extend: {
      fontFamily: {
        display: ['"Space Grotesk"', '"Syne"', 'sans-serif'],
        sans: ['"Plus Jakarta Sans"', 'system-ui', 'sans-serif'],
        mono: ['"JetBrains Mono"', 'monospace'],
      },
      colors: {
        alabaster: '#F4F5F0',
        sage: '#CAD6CC',
        ink: '#141519',
        carbon: '#0D0E12',
        carbonCard: '#161821',
        carbonPill: '#222533',
        coral: '#F26444',
        periwinkle: '#6D74F2',
        butter: '#F7D154',
        mint: '#9BE15D',
      },
      borderRadius: {
        bento: '24px',
      },
    },
  },
  plugins: [],
}
