import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../providers/chat_provider.dart';
import '../utils/theme.dart';

class VoiceWidget extends StatefulWidget {
  const VoiceWidget({super.key});

  @override
  State<VoiceWidget> createState() => _VoiceWidgetState();
}

class _VoiceWidgetState extends State<VoiceWidget> {
  bool _isListening = false;
  bool _isSpeaking = false;
  String _transcribedText = '';
  String _lastResponse = '';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: MediaQuery.of(context).size.height - 200, // Account for app bar and bottom nav
          ),
          child: IntrinsicHeight(
            child: Column(
              children: [
                const SizedBox(height: 40),
                
                // Voice Assistant Icon
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    gradient: _isListening || _isSpeaking 
                        ? AppTheme.accentGradient 
                        : AppTheme.primaryGradient,
                    borderRadius: BorderRadius.circular(60),
                    boxShadow: [
                      BoxShadow(
                        color: (_isListening || _isSpeaking ? AppTheme.accentColor : AppTheme.primaryColor)
                            .withOpacity(0.3),
                        blurRadius: _isListening || _isSpeaking ? 30 : 20,
                        spreadRadius: _isListening || _isSpeaking ? 10 : 5,
                      ),
                    ],
                  ),
                  child: Icon(
                    _isListening ? Icons.mic : Icons.mic_none,
                    color: Colors.white,
                    size: 60,
                  ),
                )
                    .animate(target: _isListening || _isSpeaking ? 1 : 0)
                    .scale(
                      duration: 600.ms,
                      curve: Curves.easeInOut,
                      begin: const Offset(1, 1),
                      end: const Offset(1.1, 1.1),
                    )
                    .then()
                    .scale(
                      duration: 600.ms,
                      curve: Curves.easeInOut,
                      begin: const Offset(1.1, 1.1),
                      end: const Offset(1, 1),
                    ),

                const SizedBox(height: 40),

                // Status Text
                Text(
                  _getStatusText(),
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: _isListening || _isSpeaking ? AppTheme.accentColor : AppTheme.primaryColor,
                  ),
                  textAlign: TextAlign.center,
                )
                    .animate()
                    .fadeIn(duration: 400.ms),

                const SizedBox(height: 12),

                // Subtitle
                Text(
                  _getSubtitleText(),
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Theme.of(context).textTheme.bodySmall?.color,
                  ),
                  textAlign: TextAlign.center,
                )
                    .animate()
                    .fadeIn(delay: 200.ms, duration: 400.ms),

                const SizedBox(height: 40),

                // Transcribed Text
                if (_transcribedText.isNotEmpty) ...[
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppTheme.primaryColor.withOpacity(0.2),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'You said:',
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            color: AppTheme.primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _transcribedText,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  )
                      .animate()
                      .fadeIn(duration: 400.ms)
                      .slideY(begin: 0.3, end: 0),
                  const SizedBox(height: 20),
                ],

                // AI Response
                if (_lastResponse.isNotEmpty) ...[
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: AppTheme.primaryGradient,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.psychology,
                              color: Colors.white,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Amy:',
                              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _lastResponse,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  )
                      .animate()
                      .fadeIn(duration: 400.ms)
                      .slideY(begin: 0.3, end: 0),
                  const SizedBox(height: 20),
                ],

                const Spacer(),

                // Voice Button
                SizedBox(
                  width: 80,
                  height: 80,
                  child: FloatingActionButton(
                    onPressed: _toggleVoice,
                    backgroundColor: _isListening ? AppTheme.errorColor : AppTheme.primaryColor,
                    child: Icon(
                      _isListening ? Icons.stop : Icons.mic,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                )
                    .animate()
                    .scale(duration: 300.ms, curve: Curves.easeInOut),

                const SizedBox(height: 24),

                // Instructions
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.grey.withOpacity(0.2),
                    ),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Voice Commands (Simulation)',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Voice features are currently in simulation mode for Android compatibility.',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey[600],
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      _buildCommandItem('"Set a reminder for..."', 'Create reminders'),
                      _buildCommandItem('"What\'s the weather?"', 'Get information'),
                      _buildCommandItem('"Help me write..."', 'Creative assistance'),
                      _buildCommandItem('"Tell me a joke"', 'Entertainment'),
                    ],
                  ),
                )
                    .animate()
                    .fadeIn(delay: 400.ms, duration: 600.ms)
                    .slideY(begin: 0.3, end: 0),

                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCommandItem(String command, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: AppTheme.primaryColor,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  command,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getStatusText() {
    if (_isListening) {
      return 'Listening...';
    } else if (_isSpeaking) {
      return 'Speaking...';
    } else {
      return 'Voice Assistant';
    }
  }

  String _getSubtitleText() {
    if (_isListening) {
      return 'Simulating voice recognition...';
    } else if (_isSpeaking) {
      return 'Amy is responding to your request';
    } else {
      return 'Tap the microphone to start simulation';
    }
  }

  void _toggleVoice() {
    if (_isListening) {
      _stopListening();
    } else {
      _startListening();
    }
  }

  void _startListening() {
    setState(() {
      _isListening = true;
    });

    // Simulate voice recognition
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _isListening = false;
          _transcribedText = 'Hello Amy, can you help me with a task?';
        });

        // Simulate AI response
        _simulateAIResponse();
      }
    });
  }

  void _stopListening() {
    setState(() {
      _isListening = false;
    });
  }

  void _simulateAIResponse() {
    setState(() {
      _isSpeaking = true;
    });

    // Simulate AI processing and response
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _isSpeaking = false;
          _lastResponse = 'Of course! I\'d be happy to help you with your task. What would you like me to assist you with?';
        });

        // Add to chat
        Provider.of<ChatProvider>(context, listen: false)
            .addUserMessage(_transcribedText);
        Provider.of<ChatProvider>(context, listen: false)
            .addAIMessage(_lastResponse);
      }
    });
  }
} 