import 'package:material_ui/material_ui.dart';
import 'expanded_screen.dart';
import 'card_screen.dart';
import 'column_screen.dart';
import 'stack_screen.dart';
import 'wrap_screen.dart';
import 'grid_view_screen.dart';
import 'aspect_ratio_screen.dart';
import 'layout_builder_screen.dart';
import 'refresh_indicator_screen.dart';
import 'dismissible_screen.dart';
import 'reorderable_screen.dart';
import 'animated_container_screen.dart';
import 'animated_opacity_screen.dart';
import 'animated_switcher_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void openScreen(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => screen));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Widget Lessons'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Choose a lesson',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          ListTile(
            leading: const Icon(Icons.credit_card),
            title: const Text('Card Widget'),
            subtitle: const Text('Savings card example'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => openScreen(context, const CardScreen()),
          ),

          ListTile(
            leading: const Icon(Icons.view_column),
            title: const Text('Column Widget'),
            subtitle: const Text('Arrange widgets vertically'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => openScreen(context, const ColumnScreen()),
          ),
          ListTile(
            leading: const Icon(Icons.expand),
            title: const Text('Expanded Widget'),
            subtitle: const Text('Use the available space'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => openScreen(context, const ExpandedScreen()),
          ),
          ListTile(
            leading: const Icon(Icons.layers),
            title: const Text('Stack Widget'),
            subtitle: const Text('Layer widgets on top of each other'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => openScreen(context, const StackScreen()),
          ),
          ListTile(
            leading: const Icon(Icons.wrap_text),
            title: const Text('Wrap Widget'),
            subtitle: Text('Responsive arrangement of widgets'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => openScreen(context, const WrapScreen()),
          ),
          ListTile(
            leading: const Icon(Icons.grid_view),
            title: const Text('GridView Widget'),
            subtitle: const Text('Display items in rows and columns'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => openScreen(context, const GridViewScreen()),
          ),
          ListTile(
            leading: const Icon(Icons.aspect_ratio),
            title: const Text('AspectRatio Widget'),
            subtitle: const Text('Maintain consistent proportions'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => openScreen(context, const AspectRatioScreen()),
          ),
          ListTile(
            leading: const Icon(Icons.devices),
            title: const Text('LayoutBuilder Widget'),
            subtitle: const Text('Build responsive layouts'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => openScreen(context, const LayoutBuilderScreen()),
          ),
          ListTile(
            leading: const Icon(Icons.refresh),
            title: const Text('RefreshIndicator Widget'),
            subtitle: const Text('Pull down to refresh transactions'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => openScreen(context, const RefreshIndicatorScreen()),
          ),
          ListTile(
            leading: const Icon(Icons.swipe),
            title: const Text('Dismissible Widget'),
            subtitle: const Text('Swipe to dismiss notifications'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => openScreen(context, const DismissibleScreen()),
          ),
          ListTile(
            leading: const Icon(Icons.reorder),
            title: const Text('ReorderableListView'),
            subtitle: const Text('Drag to rearrange services'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => openScreen(context, const ReorderableScreen()),
          ),
          ListTile(
            leading: const Icon(Icons.animation),
            title: const Text('AnimatedContainerWidget'),
            subtitle: const Text('Create animated banking cards'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => openScreen(context, const AnimatedContainerScreen(),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.opacity),
            title: const Text('animatedOpacity Widget'),
            subtitle: const Text('Create fade-in and fade-out effects'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => openScreen(context, const AnimatedOpacityScreen()
            ),
          ),
          ListTile(
            leading: const Icon(Icons.swap_horiz),
            title: const Text('AnimatedSwitcher Widget'),
            subtitle: const Text('Animate between different widgets'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () =>  openScreen(context,
              const AnimatedSwitcherScreen(),
            ),
          ),
        ],
      ),
    );
  }
}
