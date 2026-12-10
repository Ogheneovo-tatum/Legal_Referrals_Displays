import 'package:material_ui/material_ui.dart';

class AnimatedContainerScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<AnimatedContainerScreen> createState() => _AnimatedContainerScreenState();
}

class _AnimatedContainerScreenState extends State<AnimatedContainerScreen> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AnimatedContainerWidget'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
            padding: const EdgeInsets.all(16),
        child: GestureDetector(
          onTap: () {
            setState(() {
                      isExpanded = !isExpanded;
                        });
          },
          child: AnimatedContainer(
              duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
            width: double.infinity,
            height: isExpanded? 220 : 140,

            padding: EdgeInsets.all(isExpanded?24 : 18,
            ),
            decoration: BoxDecoration(
              color: isExpanded
                  ?Colors.blue.shade900
                  :Colors.blue.shade600,

              borderRadius: BorderRadius.circular(
                isExpanded?28 : 16 ,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: SingleChildScrollView(
              physics: const NeverScrollableScrollPhysics(),
              child: Column(
                mainAxisAlignment:
                MainAxisAlignment.center,
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [
                  Row(
                    children: [
                      const Expanded(
                          child: Text(
                            'Savings goal',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                      ),
                      Icon(
                        isExpanded
                        ?Icons.keyboard_arrow_up
                            :Icons.keyboard_arrow_down,
                        color: Colors.white,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  const Text(
                    'Emergency fund',
                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                  const  SizedBox(height: 6),

                  const Text(
                    '₦250,000 saved',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if(isExpanded) ...[
                    const SizedBox(height: 14),

                    const Divider(
                      color: Colors.white30,
                    ),
                    const Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Target amount',
                          style: TextStyle(
                            color: Colors.white70,
                          ),
                        ),
                        Text(
                          '₦500,000',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    const Text(
                      'Tap the card to collapse',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
        ),
      ),
    ) ;
  }
}
