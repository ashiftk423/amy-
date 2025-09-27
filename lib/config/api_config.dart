class ApiConfig {
  // IMPORTANT: Add your OpenAI API key to environment variables
  // Get your API key from: https://platform.openai.com/api-keys
  // Set it as: OPENAI_API_KEY=your_actual_key_here
  static const String openaiApiKey = String.fromEnvironment('OPENAI_API_KEY', defaultValue: 'YOUR_API_KEY_HERE');
  
  // You can also add other API configurations here
  static const String openaiBaseUrl = 'https://api.openai.com/v1';
  static const String openaiModel = 'gpt-3.5-turbo';
}