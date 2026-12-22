import 'package:material_ui/material_ui.dart';

class AnimatedSwitcherScreen extends StatefulWidget {
  const AnimatedSwitcherScreen({super.key});

  @override
  State<AnimatedSwitcherScreen> createState() => _AnimatedSwitcherScreenState();
}

class _AnimatedSwitcherScreenState extends State<AnimatedSwitcherScreen> {
  bool isSuccessful = false;

 Widget buildStatusCard() {
   return Container(
     key: ValueKey<bool>(isSuccessful),
     padding: const EdgeInsets.all(20),
     decoration: BoxDecoration(
       color: isSuccessful ? Colors.green.shade50 : Colors.orange.shade50,
       borderRadius: BorderRadius.circular(16),
       border: Border.all(
         color: isSuccessful ? Colors.green : Colors.orange,
       ),
     ),
     child: Row(
       children: [
         Icon(
           isSuccessful ? Icons.check_circle : Icons.hourglass_top,
           size: 45,
           color: isSuccessful ? Colors.green : Colors.orange,
         ),
         const SizedBox( width: 15),

         Expanded(
             child: Column(
               crossAxisAlignment: CrossAxisAlignment.start,
               children: [
                 Text(
                   isSuccessful ? "Transfer Successful" : "Transfer Pending",
                 style: const TextStyle(
                   fontSize: 18,
                   fontWeight: FontWeight.bold,
                 ),
                 ),
                 const SizedBox(height: 6),
                 Text(
                   isSuccessful
                       ? "Your transfer has being confirmed."
                       : "Waiting for transaction confirmation.",
                 ),
               ],

             ),
         ),

       ],
     ),

   );
 }

  @override
  Widget build(BuildContext context) {
   return Scaffold(
     appBar: AppBar(
       title: const  Text('AnimatedSwitcher Widget'),
       backgroundColor: Colors.blue,
       foregroundColor: Colors.white,
     ),
     body: Padding(
         padding: const EdgeInsets.all(20),
     child: Column(
       mainAxisAlignment: MainAxisAlignment.center,
       crossAxisAlignment: CrossAxisAlignment.stretch,
       children: [
         const Text('Transaction Status',
         textAlign: TextAlign.center,
           style: TextStyle(
             fontSize: 23,
             fontWeight: FontWeight.bold,
           ),
         ),
         const SizedBox(height: 25),

         AnimatedSwitcher(
             duration:const Duration(milliseconds: 600),
           switchInCurve: Curves.easeOut,
           switchOutCurve: Curves.easeIn,
           child: buildStatusCard(),
         ),

         const SizedBox(height: 25),

         ElevatedButton(
           onPressed: () {
             setState((){
               isSuccessful = !isSuccessful;
             });
           },
           child: Text(
             isSuccessful ? 'Show Pending Status'
                 : 'Show Successful Status',
           ),
         ),
       ],
     ),
     ),

   );

  }
}
