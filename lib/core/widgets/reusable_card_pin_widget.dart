import 'package:flutter/material.dart';

class ReusableCardPinWidget extends StatefulWidget {
  final String title;
  final String subtitle;
  final int pinLength;
  final ValueChanged<String>? onPinCompleted;

  const ReusableCardPinWidget({
    super.key,
    this.title = 'Create 4-Digit Card PIN',
    this.subtitle = 'Used for local POS terminals, ATM withdrawals, and global contactless taps.',
    this.pinLength = 4,
    this.onPinCompleted,
  });

  @override
  State<ReusableCardPinWidget> createState() => _ReusableCardPinWidgetState();
}

class _ReusableCardPinWidgetState extends State<ReusableCardPinWidget> {
  String _enteredPin = '';

  void _onKeyPress(String val) {
    if (_enteredPin.length < widget.pinLength) {
      setState(() {
        _enteredPin += val;
      });
      if (_enteredPin.length == widget.pinLength && widget.onPinCompleted != null) {
        widget.onPinCompleted!(_enteredPin);
      }
    }
  }

  void _onBackspace() {
    if (_enteredPin.isNotEmpty) {
      setState(() {
        _enteredPin = _enteredPin.substring(0, _enteredPin.length - 1);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF111729),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(widget.title, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: const Color(0xFF132B32), borderRadius: BorderRadius.circular(6)),
                child: const Text('Tier-1 HSM', style: TextStyle(color: Color(0xFF00E5FF), fontSize: 9, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            widget.subtitle,
            style: const TextStyle(color: Colors.white60, fontSize: 11),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(widget.pinLength, (index) {
              bool isFilled = index < _enteredPin.length;
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 6),
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isFilled ? const Color(0xFF00E5FF) : Colors.white12,
                  border: Border.all(color: isFilled ? const Color(0xFF00E5FF) : Colors.white24, width: 1.5),
                ),
              );
            }),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.lock_outline, color: Color(0xFF00E5FF), size: 12),
              const SizedBox(width: 4),
              Text(
                _enteredPin.length == widget.pinLength ? 'PIN Set & Encrypted' : 'Enter digit ${_enteredPin.length + 1}',
                style: const TextStyle(color: Colors.white60, fontSize: 10),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF0A0E1A),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('HSM SECURITY CHECKLIST', style: TextStyle(color: Colors.white54, fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
                SizedBox(height: 8),
                ChecklistItem(text: 'Not sequential sequence (e.g., 1234, 9876)'),
                SizedBox(height: 4),
                ChecklistItem(text: 'No repeated identical digits (e.g., 1111, 7777)'),
                SizedBox(height: 4),
                ChecklistItem(text: 'Does not match registered birth year or BVN digits'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 2.2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
            ),
            itemCount: 12,
            itemBuilder: (context, index) {
              if (index == 9) {
                return const KeypadButton(
                  onTap: null,
                  child: Icon(Icons.fingerprint, color: Colors.white54, size: 18),
                );
              } else if (index == 10) {
                return KeypadButton(
                  onTap: () => _onKeyPress('0'),
                  child: const Text('0', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                );
              } else if (index == 11) {
                return KeypadButton(
                  onTap: _onBackspace,
                  child: const Icon(Icons.backspace_outlined, color: Colors.white54, size: 16),
                );
              }
              final digit = '${index + 1}';
              return KeypadButton(
                onTap: () => _onKeyPress(digit),
                child: Text(digit, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              );
            },
          ),
        ],
      ),
    );
  }
}

class ChecklistItem extends StatelessWidget {
  final String text;

  const ChecklistItem({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.check_circle, color: Color(0xFF00E5FF), size: 14),
        const SizedBox(width: 8),
        Expanded(child: Text(text, style: const TextStyle(color: Colors.white70, fontSize: 10))),
      ],
    );
  }
}

class KeypadButton extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;

  const KeypadButton({super.key, required this.child, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF162035),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(child: child),
      ),
    );
  }
}
