import axios from 'axios';

// Vite는 'import.meta.env.VITE_API_URL'을 사용해 환경 변수를 가져옵니다.
const baseURL = import.meta.env.VITE_API_URL;

const instance = axios.create({
  baseURL: baseURL,
  withCredentials: true,
});

export default instance;