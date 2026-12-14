import 'package:material_ui/material_ui.dart';

class AnimatedOpacityScreen extends StatefulWidget {
  const AnimatedOpacityScreen({super.key});

  @override
  State<AnimatedOpacityScreen> createState() => _AnimatedOpacityScreenState();
}

class _AnimatedOpacityScreenState extends State<AnimatedOpacityScreen> {
  bool showConfirmation = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AnimatedOpacityWidget'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
            padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Transfer Confirmation',
            style: TextStyle(fontSize: 23,
            fontWeight: FontWeight.bold
            ),
            ),

            const SizedBox(height: 25),

            ElevatedButton(
                onPressed: () {
                  setState(() {
                    showConfirmation = !showConfirmation;
                                    });
                },
              child: Text(
                showConfirmation ? 'Hide confirmation' : 'show confirmation',
              ),
            ),
            const SizedBox( height: 25),

            AnimatedOpacity(
              opacity: showConfirmation ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 700),
              curve: Curves.easeInOut,
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: Colors.green.shade300,
                  ),
                ),
                child: const Column(
                  children: [
                    Icon(Icons.check_circle,
                    color: Colors.green,
                    size: 55,
                    ),

                    SizedBox( height: 12),

                    Text('Transfer Successful!',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color:Colors.green,
                    ),
                    ),

                    SizedBox(height: 8),

                    Text('₦25,000 has been transferred successfully.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        ),
      ),
    );
  }
}
