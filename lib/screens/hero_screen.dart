import 'package:material_ui/material_ui.dart';

const String accountHeroTag = 'savings-account-hero';

class HeroScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  const Text('Hero Widget'),
      ),
      body: Padding(
          padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('My Accounts',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
            ),
            const SizedBox(height: 20),

            GestureDetector(
              onTap: (){
                Navigator.push(context,
                    MaterialPageRoute(builder: (context)
                    => AccountDetailScreen(),
                    ),
                );
              },
              child: Hero(
                tag: accountHeroTag,
                child: const AccountCard(

              ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AccountDetailScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold() ;
  }
}

class AccountCard extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Material();
  }
}
