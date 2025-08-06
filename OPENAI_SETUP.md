# OpenAI GPT Integration Setup

## Getting Your OpenAI API Key

1. **Visit OpenAI Platform**: Go to [https://platform.openai.com/api-keys](https://platform.openai.com/api-keys)

2. **Sign In/Up**: Create an account or sign in to your existing OpenAI account

3. **Create API Key**: 
   - Click "Create new secret key"
   - Give it a name (e.g., "Amy AI Assistant")
   - Copy the generated API key (it starts with `sk-`)

4. **Add Credits**: Make sure you have credits in your OpenAI account (they offer free credits for new users)

## Configure the App

1. **Open the config file**: Navigate to `lib/config/api_config.dart`

2. **Replace the API key**: 
   ```dart
   static const String openaiApiKey = 'YOUR_ACTUAL_API_KEY_HERE';
   ```

3. **Save the file**

## Features Now Available

✅ **Real AI Conversations**: Amy will respond with actual GPT-3.5-turbo responses  
✅ **Context Awareness**: Amy remembers your conversation history  
✅ **Smart Reminder Responses**: Amy gives personalized responses when you create reminders  
✅ **Loading States**: Beautiful loading indicators while Amy thinks  
✅ **Error Handling**: Graceful fallbacks if the API is unavailable  

## Usage Tips

- **Start Simple**: Try asking "Hello" or "How are you?"
- **Ask for Help**: "Can you help me with coding?" or "I need help with writing"
- **Create Reminders**: Amy will give you encouraging responses when you set reminders
- **Conversation Flow**: Amy remembers what you've talked about in the same session

## Cost Considerations

- **GPT-3.5-turbo**: Very affordable (~$0.002 per 1K tokens)
- **Free Credits**: New OpenAI accounts get free credits
- **Token Usage**: Each message typically uses 50-200 tokens
- **Monitoring**: Check your usage at [https://platform.openai.com/usage](https://platform.openai.com/usage)

## Troubleshooting

**"API key not valid"**: 
- Make sure you copied the full API key (starts with `sk-`)
- Check that you have credits in your OpenAI account

**"Rate limit exceeded"**: 
- Wait a moment and try again
- Consider upgrading your OpenAI plan if you're using it heavily

**"Network error"**: 
- Check your internet connection
- The app will show a fallback message if OpenAI is unavailable

## Security Note

⚠️ **Never commit your API key to version control!**
- The API key is currently in the code for simplicity
- For production apps, use environment variables or secure storage
- Consider using a backend service to proxy API calls 