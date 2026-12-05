import type { Config } from "tailwindcss";

const config: Config = {
  content: ["./src/**/*.{js,ts,jsx,tsx,mdx}"],
  theme: {
    extend: {
      colors: {
        navy: {
          DEFAULT: "#112250",
          50: "#EEF2FA",
          100: "#D8E1F4",
          600: "#1B3475",
          700: "#112250",
          800: "#0C183B"
        }
      }
    }
  },
  plugins: []
};
export default config;
