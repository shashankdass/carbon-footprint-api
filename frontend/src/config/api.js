// API configuration for different environments
const getApiBaseUrl = () => {
  // In production, use the deployed API URL
  if (process.env.NODE_ENV === 'production') {
    return process.env.REACT_APP_API_URL || 'https://carbon-footprint-api.fly.dev/api/v1';
  }
  
  // In development, use localhost
  return 'http://localhost:3000/api/v1';
};

export const API_BASE_URL = getApiBaseUrl(); 