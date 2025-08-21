// lib/main.dart
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    Platform.isIOS
        ? const CupertinoApp(
            home: DemoIndex(),
            debugShowCheckedModeBanner: false,
          )
        : MaterialApp(home: DemoIndex(), debugShowCheckedModeBanner: false),
  );
}

/// DemoIndex - a navigable gallery of demos for each widget
class DemoIndex extends StatelessWidget {
  const DemoIndex({super.key});

  final List<DemoItem> demos = const [
    // 1. Layout & Structure
    DemoItem('Scaffold / CupertinoPageScaffold', ScaffoldDemo()),
    DemoItem('AppBar / CupertinoNavigationBar', AppBarDemo()),
    DemoItem('BottomNavigationBar / CupertinoTabScaffold', BottomNavDemo()),
    DemoItem('Drawer / CupertinoSlidingPanel (demo)', DrawerDemo()),
    DemoItem('TabBar / TabBarView', TabBarDemo()),
    DemoItem('SliverAppBar', SliverAppBarDemo()),
    DemoItem('SafeArea', SafeAreaDemo()),
    DemoItem('SingleChildScrollView', SingleChildScrollDemo()),
    DemoItem('ListView', ListViewDemo()),
    DemoItem('GridView', GridViewDemo()),
    DemoItem('Stack & Positioned', StackDemo()),
    DemoItem('Card', CardDemo()),

    // 2. Input & Interaction
    DemoItem('Buttons (Elevated/Text/Outlined/Cupertino)', ButtonsDemo()),
    DemoItem('IconButton & FAB', IconFabDemo()),
    DemoItem('GestureDetector', GestureDetectorDemo()),
    DemoItem('TextField & Validation (Form)', TextFieldFormDemo()),
    DemoItem('Checkbox / Switch / Radio', CheckboxSwitchRadioDemo()),
    DemoItem('Slider', SliderDemo()),
    DemoItem('DropdownButton / CupertinoPicker', DropdownPickerDemo()),
    DemoItem('DatePicker & TimePicker', DateTimePickerDemo()),

    // 3. Feedback & Overlays
    DemoItem('Snackbar / Overlay-Toast', SnackbarToastDemo()),
    DemoItem('AlertDialog / CupertinoAlertDialog', AlertDialogDemo()),
    DemoItem('SimpleDialog', SimpleDialogDemo()),
    DemoItem(
      'Modal BottomSheet / CupertinoActionSheet',
      BottomSheetActionSheetDemo(),
    ),
    DemoItem('Persistent BottomSheet (Android)', PersistentBottomSheetDemo()),
    DemoItem('Progress Indicators', ProgressIndicatorsDemo()),

    // 4. Display & Text
    DemoItem('Text & RichText', TextRichTextDemo()),
    DemoItem('Image (asset & network)', ImageDemo()),
    DemoItem(
      'Icon, CircleAvatar, Chip, Divider, Tooltip',
      DisplayWidgetsDemo(),
    ),

    // 5. Navigation & Transitions
    DemoItem('Navigator push/pop', NavigatorPushPopDemo()),
    DemoItem('Named Routes', NamedRoutesDemo()),
    DemoItem('MaterialPageRoute / CupertinoPageRoute', PageRouteDemo()),
    DemoItem('PageRouteBuilder (fade/slide/scale)', CustomTransitionsDemo()),

    // 6. Scrolling & Effects
    DemoItem('ScrollController & RefreshIndicator', ScrollRefreshDemo()),
    DemoItem('AnimatedList', AnimatedListDemo()),
    DemoItem('ReorderableListView', ReorderableListDemo()),
    DemoItem('Hero Animation', HeroDemo()),
    DemoItem('Draggable & DragTarget', DragDropDemo()),
    DemoItem('AnimatedContainer & AnimatedOpacity', AnimatedDemo()),
  ];

  @override
  Widget build(BuildContext context) {
    final title = 'Adaptive Flutter Widget Library';
    return Platform.isIOS
        ? CupertinoPageScaffold(
            navigationBar: CupertinoNavigationBar(middle: Text(title)),
            child: SafeArea(child: _buildList(context)),
          )
        : Scaffold(
            appBar: AppBar(title: Text(title)),
            body: _buildList(context),
          );
  }

  Widget _buildList(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(8),
      itemCount: demos.length,
      separatorBuilder: (_, __) => const Divider(),
      itemBuilder: (context, index) {
        final demo = demos[index];
        return CupertinoListTile.notched(
          title: Text(demo.title),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            final route = Platform.isIOS
                ? CupertinoPageRoute(builder: (_) => demo.widget)
                : MaterialPageRoute(builder: (_) => demo.widget);
            Navigator.of(context).push(route);
          },
        );
      },
    );
  }
}

class DemoItem {
  final String title;
  final Widget widget;
  const DemoItem(this.title, this.widget);
}

/* -------------------------------------------------------------------------- */
/* ------------------------------- LAYOUT & STRUCTURE ------------------------ */
/* -------------------------------------------------------------------------- */

/* ------------------- Scaffold Demo -------------------
 Self-contained snippet:
 void main() => runApp(Platform.isIOS ? CupertinoApp(home: ScaffoldDemo()) : MaterialApp(home: ScaffoldDemo()));
 */
class ScaffoldDemo extends StatelessWidget {
  const ScaffoldDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // Shows Material Scaffold on Android, CupertinoPageScaffold on iOS
    return Platform.isIOS
        ? CupertinoPageScaffold(
            navigationBar: const CupertinoNavigationBar(
              middle: Text('CupertinoPageScaffold'),
            ),
            child: const Center(child: Text('iOS page scaffold')),
          )
        : Scaffold(
            appBar: AppBar(title: const Text('Material Scaffold')),
            body: const Center(child: Text('Android scaffold')),
            floatingActionButton: FloatingActionButton(
              onPressed: () {},
              child: const Icon(Icons.add),
            ),
          );
  }
}

/* ------------------- AppBar Demo -------------------
 Shows AppBar (Material) vs CupertinoNavigationBar (iOS) */
class AppBarDemo extends StatelessWidget {
  const AppBarDemo({super.key});
  @override
  Widget build(BuildContext context) {
    final body = const Center(child: Text('Platform-adaptive app bar'));
    return Platform.isIOS
        ? CupertinoPageScaffold(
            navigationBar: const CupertinoNavigationBar(
              middle: Text('Cupertino NavBar'),
            ),
            child: body,
          )
        : Scaffold(
            appBar: AppBar(title: const Text('AppBar')),
            body: body,
          );
  }
}

/* ------------------- BottomNavigationBar / CupertinoTabScaffold Demo ------------------- */
class BottomNavDemo extends StatefulWidget {
  const BottomNavDemo({super.key});
  @override
  State<BottomNavDemo> createState() => _BottomNavDemoState();
}

class _BottomNavDemoState extends State<BottomNavDemo> {
  int _index = 0;
  @override
  Widget build(BuildContext context) {
    if (Platform.isIOS) {
      return CupertinoTabScaffold(
        tabBar: CupertinoTabBar(
          items: const [
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.settings),
              label: 'Settings',
            ),
          ],
        ),
        tabBuilder: (context, i) => CupertinoPageScaffold(
          navigationBar: CupertinoNavigationBar(
            middle: Text(i == 0 ? 'Home' : 'Settings'),
          ),
          child: Center(child: Text('Tab ${i + 1}')),
        ),
      );
    } else {
      return Scaffold(
        appBar: AppBar(title: const Text('BottomNavigationBar')),
        body: Center(child: Text('Tab ${_index + 1}')),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _index,
          onTap: (i) => setState(() => _index = i),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: 'Settings',
            ),
          ],
        ),
      );
    }
  }
}

/* ------------------- Drawer Demo -------------------
 Note: Cupertino has no built-in Drawer; demonstrate a simple alternative with a modal. */
class DrawerDemo extends StatelessWidget {
  const DrawerDemo({super.key});
  @override
  Widget build(BuildContext context) {
    if (Platform.isIOS) {
      return CupertinoPageScaffold(
        navigationBar: const CupertinoNavigationBar(
          middle: Text('Drawer (iOS demo)'),
        ),
        child: Center(
          child: CupertinoButton(
            onPressed: () {
              showCupertinoModalPopup(
                context: context,
                builder: (_) => SizedBox(
                  height: 250,
                  child: Column(
                    children: const [
                      ListTile(title: Text('Profile')),
                      ListTile(title: Text('Settings')),
                    ],
                  ),
                ),
              );
            },
            child: const Text('Open iOS modal menu'),
          ),
        ),
      );
    } else {
      return Scaffold(
        appBar: AppBar(title: const Text('Drawer')),
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: const [
              DrawerHeader(child: Text('Header')),
              ListTile(title: Text('Item 1')),
              ListTile(title: Text('Item 2')),
            ],
          ),
        ),
        body: const Center(child: Text('Swipe from left or use the menu')),
      );
    }
  }
}

/* ------------------- TabBar / TabBarView ------------------- */
class TabBarDemo extends StatelessWidget {
  const TabBarDemo({super.key});
  @override
  Widget build(BuildContext context) {
    if (Platform.isIOS) {
      // Cupertino uses CupertinoTabScaffold; we show a simple example instead
      return CupertinoTabScaffold(
        tabBar: CupertinoTabBar(
          items: const [
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.chat_bubble),
              label: 'A',
            ),
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.person),
              label: 'B',
            ),
          ],
        ),
        tabBuilder: (context, index) => CupertinoPageScaffold(
          navigationBar: CupertinoNavigationBar(
            middle: Text('Tab ${index + 1}'),
          ),
          child: Center(child: Text('Cupertino Tab ${index + 1}')),
        ),
      );
    } else {
      return DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            bottom: const TabBar(
              tabs: [
                Tab(text: 'One'),
                Tab(text: 'Two'),
              ],
            ),
          ),
          body: const TabBarView(
            children: [
              Center(child: Text('Tab 1')),
              Center(child: Text('Tab 2')),
            ],
          ),
        ),
      );
    }
  }
}

/* ------------------- SliverAppBar Demo ------------------- */
class SliverAppBarDemo extends StatelessWidget {
  const SliverAppBarDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // Slivers are Material-focused; on iOS we'll present a similar scrollable list without slivers
    if (Platform.isIOS) {
      return CupertinoPageScaffold(
        navigationBar: const CupertinoNavigationBar(
          middle: Text('Sliver Demo (iOS fallback)'),
        ),
        child: const Center(
          child: Text(
            'iOS – use CupertinoSliverNavigationBar in sliver contexts if needed',
          ),
        ),
      );
    } else {
      return Scaffold(
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 150,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                title: const Text('SliverAppBar'),
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (ctx, i) => ListTile(title: Text('Item $i')),
                childCount: 30,
              ),
            ),
          ],
        ),
      );
    }
  }
}

/* ------------------- SafeArea Demo ------------------- */
class SafeAreaDemo extends StatelessWidget {
  const SafeAreaDemo({super.key});
  @override
  Widget build(BuildContext context) {
    final child = SafeArea(
      child: Container(
        alignment: Alignment.center,
        child: const Text('Content inside SafeArea'),
      ),
    );
    return Platform.isIOS
        ? CupertinoPageScaffold(
            navigationBar: const CupertinoNavigationBar(
              middle: Text('SafeArea'),
            ),
            child: child,
          )
        : Scaffold(
            appBar: AppBar(title: const Text('SafeArea')),
            body: child,
          );
  }
}

/* ------------------- SingleChildScrollView Demo ------------------- */
class SingleChildScrollDemo extends StatelessWidget {
  const SingleChildScrollDemo({super.key});
  @override
  Widget build(BuildContext context) {
    final content = SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: List.generate(20, (i) => Text('Line ${i + 1}')).toList(),
      ),
    );
    return Platform.isIOS
        ? CupertinoPageScaffold(
            navigationBar: const CupertinoNavigationBar(middle: Text('Scroll')),
            child: content,
          )
        : Scaffold(
            appBar: AppBar(title: const Text('SingleChildScrollView')),
            body: content,
          );
  }
}

/* ------------------- ListView Demo ------------------- */
class ListViewDemo extends StatelessWidget {
  const ListViewDemo({super.key});
  @override
  Widget build(BuildContext context) {
    final items = List.generate(20, (i) => 'Item ${i + 1}');
    final body = ListView.builder(
      itemCount: items.length,
      itemBuilder: (_, i) => ListTile(title: Text(items[i])),
    );
    return Platform.isIOS
        ? CupertinoPageScaffold(
            navigationBar: const CupertinoNavigationBar(
              middle: Text('ListView'),
            ),
            child: body,
          )
        : Scaffold(
            appBar: AppBar(title: const Text('ListView')),
            body: body,
          );
  }
}

/* ------------------- GridView Demo ------------------- */
class GridViewDemo extends StatelessWidget {
  const GridViewDemo({super.key});
  @override
  Widget build(BuildContext context) {
    final grid = GridView.count(
      crossAxisCount: 2,
      padding: const EdgeInsets.all(8),
      children: List.generate(
        6,
        (i) => Card(child: Center(child: Text('Card ${i + 1}'))),
      ),
    );
    return Platform.isIOS
        ? CupertinoPageScaffold(
            navigationBar: const CupertinoNavigationBar(
              middle: Text('GridView'),
            ),
            child: grid,
          )
        : Scaffold(
            appBar: AppBar(title: const Text('GridView')),
            body: grid,
          );
  }
}

/* ------------------- Stack & Positioned Demo ------------------- */
class StackDemo extends StatelessWidget {
  const StackDemo({super.key});
  @override
  Widget build(BuildContext context) {
    final stack = Center(
      child: SizedBox(
        width: 200,
        height: 200,
        child: Stack(
          children: [
            Container(color: Colors.blue),
            Positioned(
              top: 10,
              left: 10,
              child: Container(color: Colors.red, width: 80, height: 80),
            ),
            const Positioned(bottom: 10, right: 10, child: Text('Bottom')),
          ],
        ),
      ),
    );
    return Platform.isIOS
        ? CupertinoPageScaffold(
            navigationBar: const CupertinoNavigationBar(middle: Text('Stack')),
            child: stack,
          )
        : Scaffold(
            appBar: AppBar(title: const Text('Stack & Positioned')),
            body: stack,
          );
  }
}

/* ------------------- Card Demo ------------------- */
class CardDemo extends StatelessWidget {
  const CardDemo({super.key});
  @override
  Widget build(BuildContext context) {
    final card = Center(
      child: Card(
        elevation: 4,
        child: SizedBox(
          width: 300,
          height: 100,
          child: Center(child: Text('A Card')),
        ),
      ),
    );
    return Platform.isIOS
        ? CupertinoPageScaffold(
            navigationBar: const CupertinoNavigationBar(middle: Text('Card')),
            child: card,
          )
        : Scaffold(
            appBar: AppBar(title: const Text('Card')),
            body: card,
          );
  }
}

/* -------------------------------------------------------------------------- */
/* --------------------------- INPUT & INTERACTION -------------------------- */
/* -------------------------------------------------------------------------- */

/* ------------------- Buttons (Elevated/Text/Outlined/Cupertino) -------------------
 Demonstrates Material buttons on Android and CupertinoButton on iOS. */
class ButtonsDemo extends StatelessWidget {
  const ButtonsDemo({super.key});
  @override
  Widget build(BuildContext context) {
    if (Platform.isIOS) {
      return CupertinoPageScaffold(
        navigationBar: const CupertinoNavigationBar(middle: Text('Buttons')),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CupertinoButton.filled(
                child: const Text('Cupertino Filled'),
                onPressed: () {},
              ),
              const SizedBox(height: 12),
              CupertinoButton(
                child: const Text('Cupertino Plain'),
                onPressed: () {},
              ),
            ],
          ),
        ),
      );
    } else {
      return Scaffold(
        appBar: AppBar(title: const Text('Buttons')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton(onPressed: () {}, child: const Text('Elevated')),
              const SizedBox(height: 8),
              TextButton(onPressed: () {}, child: const Text('Text')),
              const SizedBox(height: 8),
              OutlinedButton(onPressed: () {}, child: const Text('Outlined')),
            ],
          ),
        ),
      );
    }
  }
}

/* ------------------- IconButton & FloatingActionButton ------------------- */
class IconFabDemo extends StatelessWidget {
  const IconFabDemo({super.key});
  @override
  Widget build(BuildContext context) {
    if (Platform.isIOS) {
      return CupertinoPageScaffold(
        navigationBar: const CupertinoNavigationBar(middle: Text('Icon & FAB')),
        child: Center(
          child: CupertinoButton(
            child: const Icon(CupertinoIcons.star),
            onPressed: () {},
          ),
        ),
      );
    } else {
      return Scaffold(
        appBar: AppBar(title: const Text('IconButton & FAB')),
        body: Center(
          child: IconButton(icon: const Icon(Icons.thumb_up), onPressed: () {}),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          child: const Icon(Icons.add),
        ),
      );
    }
  }
}

/* ------------------- GestureDetector Demo ------------------- */
class GestureDetectorDemo extends StatefulWidget {
  const GestureDetectorDemo({super.key});
  @override
  State<GestureDetectorDemo> createState() => _GestureDetectorDemoState();
}

class _GestureDetectorDemoState extends State<GestureDetectorDemo> {
  String _msg = 'Tap the box';
  @override
  Widget build(BuildContext context) {
    final box = GestureDetector(
      onTap: () => setState(() => _msg = 'Tapped'),
      onDoubleTap: () => setState(() => _msg = 'Double Tapped'),
      child: Container(
        width: 150,
        height: 150,
        color: Colors.blue,
        child: Center(
          child: Text(_msg, style: const TextStyle(color: Colors.white)),
        ),
      ),
    );
    return Platform.isIOS
        ? CupertinoPageScaffold(
            navigationBar: const CupertinoNavigationBar(
              middle: Text('GestureDetector'),
            ),
            child: Center(child: box),
          )
        : Scaffold(
            appBar: AppBar(title: const Text('GestureDetector')),
            body: Center(child: box),
          );
  }
}

/* ------------------- TextField & Form Validation ------------------- */
class TextFieldFormDemo extends StatefulWidget {
  const TextFieldFormDemo({super.key});
  @override
  State<TextFieldFormDemo> createState() => _TextFieldFormDemoState();
}

class _TextFieldFormDemoState extends State<TextFieldFormDemo> {
  final _key = GlobalKey<FormState>();
  final _controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final form = Padding(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _key,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Platform.isIOS
                ? CupertinoTextField(
                    controller: _controller,
                    placeholder: 'Enter at least 3 chars',
                  )
                : TextFormField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Enter at least 3 chars',
                    ),
                    validator: (v) =>
                        (v == null || v.length < 3) ? 'Too short' : null,
                  ),
            const SizedBox(height: 12),
            Platform.isIOS
                ? CupertinoButton.filled(
                    child: const Text('Validate'),
                    onPressed: () {
                      final v = _controller.text;
                      final ok = v.length >= 3;
                      showCupertinoDialog(
                        context: context,
                        builder: (c) => CupertinoAlertDialog(
                          title: Text(ok ? 'OK' : 'Error'),
                          content: Text(ok ? 'Valid' : 'Too short'),
                          actions: [
                            CupertinoDialogAction(
                              child: const Text('Close'),
                              onPressed: () => Navigator.pop(c),
                            ),
                          ],
                        ),
                      );
                    },
                  )
                : ElevatedButton(
                    onPressed: () => _key.currentState?.validate(),
                    child: const Text('Validate'),
                  ),
          ],
        ),
      ),
    );
    return Platform.isIOS
        ? CupertinoPageScaffold(
            navigationBar: const CupertinoNavigationBar(
              middle: Text('TextField & Form'),
            ),
            child: form,
          )
        : Scaffold(
            appBar: AppBar(title: const Text('TextField & Form')),
            body: form,
          );
  }
}

/* ------------------- Checkbox / Switch / Radio ------------------- */
class CheckboxSwitchRadioDemo extends StatefulWidget {
  const CheckboxSwitchRadioDemo({super.key});
  @override
  State<CheckboxSwitchRadioDemo> createState() =>
      _CheckboxSwitchRadioDemoState();
}

class _CheckboxSwitchRadioDemoState extends State<CheckboxSwitchRadioDemo> {
  bool chk = false;
  bool sw = true;
  String radio = 'A';
  @override
  Widget build(BuildContext context) {
    final col = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Checkbox(
              value: chk,
              onChanged: (v) => setState(() => chk = v ?? false),
            ),
            const Text('Checkbox'),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Switch(value: sw, onChanged: (v) => setState(() => sw = v)),
            const Text('Switch'),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Radio<String>(
              value: 'A',
              groupValue: radio,
              onChanged: (v) => setState(() => radio = v!),
            ),
            const Text('A'),
            Radio<String>(
              value: 'B',
              groupValue: radio,
              onChanged: (v) => setState(() => radio = v!),
            ),
            const Text('B'),
          ],
        ),
      ],
    );
    return Platform.isIOS
        ? CupertinoPageScaffold(
            navigationBar: const CupertinoNavigationBar(
              middle: Text('Checkbox / Switch / Radio'),
            ),
            child: Center(child: col),
          )
        : Scaffold(
            appBar: AppBar(title: const Text('Checkbox / Switch / Radio')),
            body: Center(child: col),
          );
  }
}

/* ------------------- Slider Demo ------------------- */
class SliderDemo extends StatefulWidget {
  const SliderDemo({super.key});
  @override
  State<SliderDemo> createState() => _SliderDemoState();
}

class _SliderDemoState extends State<SliderDemo> {
  double val = 0.5;
  @override
  Widget build(BuildContext context) {
    return Platform.isIOS
        ? CupertinoPageScaffold(
            navigationBar: const CupertinoNavigationBar(
              middle: Text('Slider (Cupertino)'),
            ),
            child: Center(
              child: CupertinoSlider(
                value: val,
                onChanged: (v) => setState(() => val = v),
              ),
            ),
          )
        : Scaffold(
            appBar: AppBar(title: const Text('Slider')),
            body: Center(
              child: Slider(
                value: val,
                onChanged: (v) => setState(() => val = v),
              ),
            ),
          );
  }
}

/* ------------------- DropdownButton / CupertinoPicker ------------------- */
class DropdownPickerDemo extends StatefulWidget {
  const DropdownPickerDemo({super.key});
  @override
  State<DropdownPickerDemo> createState() => _DropdownPickerDemoState();
}

class _DropdownPickerDemoState extends State<DropdownPickerDemo> {
  String selected = 'One';
  @override
  Widget build(BuildContext context) {
    if (Platform.isIOS) {
      return CupertinoPageScaffold(
        navigationBar: const CupertinoNavigationBar(
          middle: Text('CupertinoPicker'),
        ),
        child: Center(
          child: CupertinoButton(
            child: Text(selected),
            onPressed: () {
              showCupertinoModalPopup(
                context: context,
                builder: (_) => SizedBox(
                  height: 200,
                  child: CupertinoPicker(
                    itemExtent: 32,
                    onSelectedItemChanged: (i) =>
                        setState(() => selected = ['One', 'Two', 'Three'][i]),
                    children: const [Text('One'), Text('Two'), Text('Three')],
                  ),
                ),
              );
            },
          ),
        ),
      );
    } else {
      return Scaffold(
        appBar: AppBar(title: const Text('DropdownButton')),
        body: Center(
          child: DropdownButton<String>(
            value: selected,
            items: [
              'One',
              'Two',
              'Three',
            ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
            onChanged: (v) => setState(() => selected = v!),
          ),
        ),
      );
    }
  }
}

/* ------------------- DatePicker & TimePicker ------------------- */
class DateTimePickerDemo extends StatefulWidget {
  const DateTimePickerDemo({super.key});
  @override
  State<DateTimePickerDemo> createState() => _DateTimePickerDemoState();
}

class _DateTimePickerDemoState extends State<DateTimePickerDemo> {
  DateTime? date;
  TimeOfDay? time;
  @override
  Widget build(BuildContext context) {
    final body = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('Date: ${date?.toIso8601String() ?? 'not set'}'),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () async {
            if (Platform.isIOS) {
              // show a simple Cupertino date picker in a modal
              showCupertinoModalPopup(
                context: context,
                builder: (_) => SizedBox(
                  height: 250,
                  child: CupertinoDatePicker(
                    mode: CupertinoDatePickerMode.date,
                    onDateTimeChanged: (d) => setState(() => date = d),
                  ),
                ),
              );
            } else {
              final d = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime(2000),
                lastDate: DateTime(2100),
              );
              if (d != null) setState(() => date = d);
            }
          },
          child: const Text('Pick Date'),
        ),
        const SizedBox(height: 12),
        Text('Time: ${time?.format(context) ?? 'not set'}'),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () async {
            if (Platform.isIOS) {
              showCupertinoModalPopup(
                context: context,
                builder: (_) => SizedBox(
                  height: 250,
                  child: CupertinoDatePicker(
                    mode: CupertinoDatePickerMode.time,
                    onDateTimeChanged: (t) => setState(
                      () => time = TimeOfDay(hour: t.hour, minute: t.minute),
                    ),
                  ),
                ),
              );
            } else {
              final t = await showTimePicker(
                context: context,
                initialTime: TimeOfDay.now(),
              );
              if (t != null) setState(() => time = t);
            }
          },
          child: const Text('Pick Time'),
        ),
      ],
    );
    return Platform.isIOS
        ? CupertinoPageScaffold(
            navigationBar: const CupertinoNavigationBar(
              middle: Text('Date & Time'),
            ),
            child: Center(child: body),
          )
        : Scaffold(
            appBar: AppBar(title: const Text('Date & Time')),
            body: Center(child: body),
          );
  }
}

/* -------------------------------------------------------------------------- */
/* --------------------------- FEEDBACK & OVERLAYS --------------------------- */
/* -------------------------------------------------------------------------- */

/* ------------------- Snackbar / Toast (OverlayEntry) -------------------
 Simple toast implementation using OverlayEntry to avoid third-party packages. */
class SnackbarToastDemo extends StatelessWidget {
  const SnackbarToastDemo({super.key});

  void _showToast(BuildContext context, String text) {
    final overlay = Overlay.of(context);
    final entry = OverlayEntry(
      builder: (ctx) => Positioned(
        bottom: 50,
        left: 20,
        right: 20,
        child: Material(
          elevation: 6,
          borderRadius: BorderRadius.circular(8),
          child: Padding(padding: const EdgeInsets.all(12), child: Text(text)),
        ),
      ),
    );
    overlay?.insert(entry);
    Future.delayed(const Duration(seconds: 2), () => entry.remove());
  }

  @override
  Widget build(BuildContext context) {
    if (Platform.isIOS) {
      return CupertinoPageScaffold(
        navigationBar: const CupertinoNavigationBar(
          middle: Text('iOS Notice (Alert)'),
        ),
        child: Center(
          child: CupertinoButton(
            child: const Text('Show iOS Notice'),
            onPressed: () => showCupertinoDialog(
              context: context,
              builder: (_) => CupertinoAlertDialog(
                title: const Text('Notice'),
                content: const Text('This is a notice.'),
                actions: [
                  CupertinoDialogAction(
                    child: const Text('OK'),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    } else {
      return Scaffold(
        appBar: AppBar(title: const Text('Snackbar & Toast (overlay)')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton(
                onPressed: () => ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text('Hello Snackbar'))),
                child: const Text('Show Snackbar'),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () =>
                    _showToast(context, 'Simple toast via OverlayEntry'),
                child: const Text('Show Toast (Overlay)'),
              ),
            ],
          ),
        ),
      );
    }
  }
}

/* ------------------- AlertDialog & CupertinoAlertDialog ------------------- */
class AlertDialogDemo extends StatelessWidget {
  const AlertDialogDemo({super.key});
  @override
  Widget build(BuildContext context) {
    if (Platform.isIOS) {
      return CupertinoPageScaffold(
        navigationBar: const CupertinoNavigationBar(
          middle: Text('Cupertino Alert'),
        ),
        child: Center(
          child: CupertinoButton(
            child: const Text('Show Alert'),
            onPressed: () => showCupertinoDialog(
              context: context,
              builder: (_) => CupertinoAlertDialog(
                title: const Text('Alert'),
                content: const Text('iOS-style alert'),
                actions: [
                  CupertinoDialogAction(
                    child: const Text('OK'),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    } else {
      return Scaffold(
        appBar: AppBar(title: const Text('AlertDialog')),
        body: Center(
          child: ElevatedButton(
            child: const Text('Show Alert'),
            onPressed: () => showDialog(
              context: context,
              builder: (_) => AlertDialog(
                title: const Text('Alert'),
                content: const Text('Material alert'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('OK'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }
  }
}

/* ------------------- SimpleDialog ------------------- */
class SimpleDialogDemo extends StatelessWidget {
  const SimpleDialogDemo({super.key});
  @override
  Widget build(BuildContext context) {
    final showSimple = () => showDialog(
      context: context,
      builder: (_) => SimpleDialog(
        title: const Text('Choose'),
        children: [
          SimpleDialogOption(
            child: const Text('One'),
            onPressed: () => Navigator.pop(context),
          ),
          SimpleDialogOption(
            child: const Text('Two'),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
    return Platform.isIOS
        ? CupertinoPageScaffold(
            navigationBar: const CupertinoNavigationBar(
              middle: Text('SimpleDialog (iOS fallback)'),
            ),
            child: Center(
              child: CupertinoButton(
                child: const Text('Show'),
                onPressed: showSimple,
              ),
            ),
          )
        : Scaffold(
            appBar: AppBar(title: const Text('SimpleDialog')),
            body: Center(
              child: ElevatedButton(
                child: const Text('Show SimpleDialog'),
                onPressed: showSimple,
              ),
            ),
          );
  }
}

/* ------------------- Modal BottomSheet / CupertinoActionSheet ------------------- */
class BottomSheetActionSheetDemo extends StatelessWidget {
  const BottomSheetActionSheetDemo({super.key});
  @override
  Widget build(BuildContext context) {
    if (Platform.isIOS) {
      return CupertinoPageScaffold(
        navigationBar: const CupertinoNavigationBar(
          middle: Text('CupertinoActionSheet'),
        ),
        child: Center(
          child: CupertinoButton(
            child: const Text('Show Action Sheet'),
            onPressed: () => showCupertinoModalPopup(
              context: context,
              builder: (_) => CupertinoActionSheet(
                title: const Text('Pick'),
                actions: [
                  CupertinoActionSheetAction(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('One'),
                  ),
                ],
                cancelButton: CupertinoActionSheetAction(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
              ),
            ),
          ),
        ),
      );
    } else {
      return Scaffold(
        appBar: AppBar(title: const Text('Bottom Sheet')),
        body: Center(
          child: ElevatedButton(
            child: const Text('Show Bottom Sheet'),
            onPressed: () => showModalBottomSheet(
              context: context,
              builder: (_) => SizedBox(
                height: 150,
                child: Center(child: Text('Hello Bottom Sheet')),
              ),
            ),
          ),
        ),
      );
    }
  }
}

/* ------------------- Persistent BottomSheet (Android) ------------------- */
class PersistentBottomSheetDemo extends StatelessWidget {
  const PersistentBottomSheetDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // Persistent bottom sheet is material-specific; on iOS show a modal message
    if (Platform.isIOS) {
      return CupertinoPageScaffold(
        navigationBar: const CupertinoNavigationBar(
          middle: Text('Persistent BottomSheet (iOS fallback)'),
        ),
        child: Center(
          child: CupertinoButton(
            child: const Text('Show Modal'),
            onPressed: () => showCupertinoModalPopup(
              context: context,
              builder: (_) => SizedBox(
                height: 150,
                child: Center(child: Text('iOS fallback')),
              ),
            ),
          ),
        ),
      );
    } else {
      return Scaffold(
        appBar: AppBar(title: const Text('Persistent BottomSheet')),
        body: Center(
          child: ElevatedButton(
            child: const Text('Show Persistent BottomSheet'),
            onPressed: () {
              Scaffold.of(context).showBottomSheet(
                (ctx) => Container(
                  height: 150,
                  color: Colors.grey[200],
                  child: const Center(child: Text('Persistent BottomSheet')),
                ),
              );
            },
          ),
        ),
      );
    }
  }
}

/* ------------------- Progress Indicators ------------------- */
class ProgressIndicatorsDemo extends StatelessWidget {
  const ProgressIndicatorsDemo({super.key});
  @override
  Widget build(BuildContext context) {
    final widget = Column(
      mainAxisSize: MainAxisSize.min,
      children: const [
        CircularProgressIndicator(),
        SizedBox(height: 12),
        LinearProgressIndicator(value: 0.6),
      ],
    );
    return Platform.isIOS
        ? CupertinoPageScaffold(
            navigationBar: const CupertinoNavigationBar(
              middle: Text('Progress'),
            ),
            child: Center(child: CupertinoActivityIndicator(radius: 16)),
          )
        : Scaffold(
            appBar: AppBar(title: const Text('Progress Indicators')),
            body: Center(child: widget),
          );
  }
}

/* -------------------------------------------------------------------------- */
/* ------------------------------- DISPLAY & TEXT --------------------------- */
/* -------------------------------------------------------------------------- */

/* ------------------- Text & RichText ------------------- */
class TextRichTextDemo extends StatelessWidget {
  const TextRichTextDemo({super.key});
  @override
  Widget build(BuildContext context) {
    final rich = RichText(
      text: const TextSpan(
        children: [
          TextSpan(
            text: 'Normal ',
            style: TextStyle(color: Colors.black),
          ),
          TextSpan(
            text: 'Bold',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
          ),
          TextSpan(
            text: ' Italic',
            style: TextStyle(fontStyle: FontStyle.italic, color: Colors.black),
          ),
        ],
      ),
    );
    return Platform.isIOS
        ? CupertinoPageScaffold(
            navigationBar: const CupertinoNavigationBar(
              middle: Text('Text & RichText'),
            ),
            child: Center(child: rich),
          )
        : Scaffold(
            appBar: AppBar(title: const Text('Text & RichText')),
            body: Center(child: rich),
          );
  }
}

/* ------------------- Image Demo ------------------- */
class ImageDemo extends StatelessWidget {
  const ImageDemo({super.key});
  @override
  Widget build(BuildContext context) {
    final col = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Asset - ensure you add an asset if testing, else errorBuilder shows message
        Image.asset(
          'assets/sample.png',
          width: 150,
          height: 100,
          errorBuilder: (ctx, e, s) => const Text('Asset not found'),
        ),
        const SizedBox(height: 12),
        Image.network(
          'https://via.placeholder.com/150',
          width: 150,
          height: 100,
        ),
      ],
    );
    return Platform.isIOS
        ? CupertinoPageScaffold(
            navigationBar: const CupertinoNavigationBar(middle: Text('Image')),
            child: Center(child: col),
          )
        : Scaffold(
            appBar: AppBar(title: const Text('Image')),
            body: Center(child: col),
          );
  }
}

/* ------------------- Icon, CircleAvatar, Chip, Divider, Tooltip ------------------- */
class DisplayWidgetsDemo extends StatelessWidget {
  const DisplayWidgetsDemo({super.key});
  @override
  Widget build(BuildContext context) {
    final row = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.favorite),
        const SizedBox(height: 8),
        const CircleAvatar(child: Text('A')),
        const SizedBox(height: 8),
        const Chip(label: Text('Chip')),
        const SizedBox(height: 8),
        const Divider(),
        Tooltip(
          message: 'This is a tooltip',
          child: const Text('Hover or long press to see tooltip'),
        ),
      ],
    );
    return Platform.isIOS
        ? CupertinoPageScaffold(
            navigationBar: const CupertinoNavigationBar(
              middle: Text('Display Widgets'),
            ),
            child: Center(child: row),
          )
        : Scaffold(
            appBar: AppBar(title: const Text('Display Widgets')),
            body: Center(child: row),
          );
  }
}

/* -------------------------------------------------------------------------- */
/* ------------------------ NAVIGATION & PAGE TRANSITIONS -------------------- */
/* -------------------------------------------------------------------------- */

/* ------------------- Navigator push/pop (simple) ------------------- */
class NavigatorPushPopDemo extends StatelessWidget {
  const NavigatorPushPopDemo({super.key});
  @override
  Widget build(BuildContext context) {
    final go = () {
      Navigator.of(context).push(
        Platform.isIOS
            ? CupertinoPageRoute(
                builder: (_) => const SimplePage('Pushed page (iOS)'),
              )
            : MaterialPageRoute(
                builder: (_) => const SimplePage('Pushed page (Android)'),
              ),
      );
    };
    return Platform.isIOS
        ? CupertinoPageScaffold(
            navigationBar: const CupertinoNavigationBar(
              middle: Text('Navigator'),
            ),
            child: Center(
              child: CupertinoButton(child: const Text('Push'), onPressed: go),
            ),
          )
        : Scaffold(
            appBar: AppBar(title: const Text('Navigator push/pop')),
            body: Center(
              child: ElevatedButton(child: const Text('Push'), onPressed: go),
            ),
          );
  }
}

class SimplePage extends StatelessWidget {
  final String title;
  const SimplePage(this.title, {super.key});
  @override
  Widget build(BuildContext context) => Platform.isIOS
      ? CupertinoPageScaffold(
          navigationBar: CupertinoNavigationBar(middle: Text(title)),
          child: Center(
            child: CupertinoButton(
              child: const Text('Pop'),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        )
      : Scaffold(
          appBar: AppBar(title: Text(title)),
          body: Center(
            child: ElevatedButton(
              child: const Text('Pop'),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        );
}

/* ------------------- Named Routes Demo ------------------- */
class NamedRoutesDemo extends StatelessWidget {
  const NamedRoutesDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // This demonstrates how to set up named routes; copy for a standalone example.
    return Platform.isIOS
        ? CupertinoPageScaffold(
            navigationBar: const CupertinoNavigationBar(
              middle: Text('Named Routes (see code)'),
            ),
            child: Center(
              child: CupertinoButton(
                child: const Text('Open named route'),
                onPressed: () => Navigator.push(
                  context,
                  CupertinoPageRoute(builder: (_) => const NamedTarget()),
                ),
              ),
            ),
          )
        : Scaffold(
            appBar: AppBar(title: const Text('Named Routes')),
            body: Center(
              child: ElevatedButton(
                child: const Text('Open named route'),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const NamedTarget()),
                ),
              ),
            ),
          );
  }
}

class NamedTarget extends StatelessWidget {
  const NamedTarget({super.key});
  @override
  Widget build(BuildContext context) => Platform.isIOS
      ? CupertinoPageScaffold(
          navigationBar: const CupertinoNavigationBar(
            middle: Text('Named Target'),
          ),
          child: Center(child: Text('Named route target')),
        )
      : Scaffold(
          appBar: AppBar(title: const Text('Named Target')),
          body: const Center(child: Text('Named route target')),
        );
}

/* ------------------- PageRouteBuilder - custom transitions ------------------- */
class CustomTransitionsDemo extends StatelessWidget {
  const CustomTransitionsDemo({super.key});

  void _open(
    BuildContext context,
    Widget page,
    RouteTransitionsBuilder transition,
  ) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => page,
        transitionsBuilder: transition,
        transitionDuration: const Duration(milliseconds: 400),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final fade = (context, a, sa, child) =>
        FadeTransition(opacity: a, child: child);
    final slide = (context, a, sa, child) => SlideTransition(
      position: Tween(begin: const Offset(1, 0), end: Offset.zero).animate(a),
      child: child,
    );
    final scale = (context, a, sa, child) =>
        ScaleTransition(scale: a, child: child);

    final body = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ElevatedButton(
          onPressed: () => _open(context, const SimplePage('Fade'), fade),
          child: const Text('Fade'),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () => _open(context, const SimplePage('Slide'), slide),
          child: const Text('Slide'),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () => _open(context, const SimplePage('Scale'), scale),
          child: const Text('Scale'),
        ),
      ],
    );

    return Platform.isIOS
        ? CupertinoPageScaffold(
            navigationBar: const CupertinoNavigationBar(
              middle: Text('Transitions'),
            ),
            child: Center(child: body),
          )
        : Scaffold(
            appBar: AppBar(title: const Text('Custom Transitions')),
            body: Center(child: body),
          );
  }
}

/* ------------------- MaterialPageRoute & CupertinoPageRoute Demo ------------------- */
class PageRouteDemo extends StatelessWidget {
  const PageRouteDemo({super.key});
  @override
  Widget build(BuildContext context) {
    final go = () => Navigator.of(context).push(
      Platform.isIOS
          ? CupertinoPageRoute(
              builder: (_) => const SimplePage('CupertinoRoute'),
            )
          : MaterialPageRoute(
              builder: (_) => const SimplePage('MaterialRoute'),
            ),
    );
    return Platform.isIOS
        ? CupertinoPageScaffold(
            navigationBar: const CupertinoNavigationBar(
              middle: Text('Platform Routes'),
            ),
            child: Center(
              child: CupertinoButton(
                child: const Text('Open route'),
                onPressed: go,
              ),
            ),
          )
        : Scaffold(
            appBar: AppBar(title: const Text('Platform Routes')),
            body: Center(
              child: ElevatedButton(
                child: const Text('Open route'),
                onPressed: go,
              ),
            ),
          );
  }
}

/* -------------------------------------------------------------------------- */
/* -------------------------- SCROLLING & EFFECTS --------------------------- */
/* -------------------------------------------------------------------------- */

/* ------------------- ScrollController & RefreshIndicator ------------------- */
class ScrollRefreshDemo extends StatefulWidget {
  const ScrollRefreshDemo({super.key});
  @override
  State<ScrollRefreshDemo> createState() => _ScrollRefreshDemoState();
}

class _ScrollRefreshDemoState extends State<ScrollRefreshDemo> {
  final ScrollController _ctrl = ScrollController();
  List<int> items = List.generate(20, (i) => i);

  @override
  void initState() {
    super.initState();
    _ctrl.addListener(() {
      // Example: print position (could be used for infinite scrolling)
      // print(_ctrl.position.pixels);
    });
  }

  Future<void> _refresh() async {
    await Future.delayed(const Duration(seconds: 1));
    setState(() => items = List.generate(20, (i) => i + items.length));
  }

  @override
  Widget build(BuildContext context) {
    final list = RefreshIndicator(
      onRefresh: _refresh,
      child: ListView.builder(
        controller: _ctrl,
        itemCount: items.length,
        itemBuilder: (_, i) => ListTile(title: Text('Item ${items[i]}')),
      ),
    );
    return Platform.isIOS
        ? CupertinoPageScaffold(
            navigationBar: const CupertinoNavigationBar(
              middle: Text('Scroll & Refresh'),
            ),
            child: SafeArea(child: list),
          )
        : Scaffold(
            appBar: AppBar(title: const Text('Scroll & Refresh')),
            body: list,
          );
  }
}

/* ------------------- AnimatedList ------------------- */
class AnimatedListDemo extends StatefulWidget {
  const AnimatedListDemo({super.key});
  @override
  State<AnimatedListDemo> createState() => _AnimatedListDemoState();
}

class _AnimatedListDemoState extends State<AnimatedListDemo> {
  final GlobalKey<AnimatedListState> _key = GlobalKey();
  final List<int> _items = List.generate(5, (i) => i);

  void _add() {
    final idx = _items.length;
    _items.add(idx);
    _key.currentState?.insertItem(idx);
  }

  void _remove() {
    if (_items.isEmpty) return;
    final removed = _items.removeLast();
    _key.currentState?.removeItem(
      _items.length,
      (context, animation) => SizeTransition(
        sizeFactor: animation,
        child: ListTile(title: Text('Removed $removed')),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final list = AnimatedList(
      key: _key,
      initialItemCount: _items.length,
      itemBuilder: (ctx, i, anim) => SizeTransition(
        sizeFactor: anim,
        child: ListTile(title: Text('Item ${_items[i]}')),
      ),
    );
    final controls = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(onPressed: _add, child: const Text('Add')),
        const SizedBox(width: 8),
        ElevatedButton(onPressed: _remove, child: const Text('Remove')),
      ],
    );
    return Platform.isIOS
        ? CupertinoPageScaffold(
            navigationBar: const CupertinoNavigationBar(
              middle: Text('AnimatedList'),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                controls,
                Expanded(child: list),
              ],
            ),
          )
        : Scaffold(
            appBar: AppBar(title: const Text('AnimatedList')),
            body: Column(
              children: [
                controls,
                Expanded(child: list),
              ],
            ),
          );
  }
}

/* ------------------- ReorderableListView ------------------- */
class ReorderableListDemo extends StatefulWidget {
  const ReorderableListDemo({super.key});
  @override
  State<ReorderableListDemo> createState() => _ReorderableListDemoState();
}

class _ReorderableListDemoState extends State<ReorderableListDemo> {
  List<String> items = List.generate(6, (i) => 'Item ${i + 1}');
  @override
  Widget build(BuildContext context) {
    final list = ReorderableListView.builder(
      itemBuilder: (ctx, i) =>
          ListTile(key: ValueKey(items[i]), title: Text(items[i])),
      itemCount: items.length,
      onReorder: (o, n) {
        setState(() {
          final it = items.removeAt(o);
          items.insert(n > o ? n - 1 : n, it);
        });
      },
    );
    return Platform.isIOS
        ? CupertinoPageScaffold(
            navigationBar: const CupertinoNavigationBar(
              middle: Text('ReorderableList'),
            ),
            child: SafeArea(child: list),
          )
        : Scaffold(
            appBar: AppBar(title: const Text('ReorderableList')),
            body: list,
          );
  }
}

/* ------------------- Hero Animation ------------------- */
class HeroDemo extends StatelessWidget {
  const HeroDemo({super.key});
  @override
  Widget build(BuildContext context) {
    return Platform.isIOS
        ? CupertinoPageScaffold(
            navigationBar: const CupertinoNavigationBar(middle: Text('Hero')),
            child: Center(
              child: GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  CupertinoPageRoute(builder: (_) => const HeroSecond()),
                ),
                child: const Hero(
                  tag: 'hero',
                  child: Icon(CupertinoIcons.star, size: 64),
                ),
              ),
            ),
          )
        : Scaffold(
            appBar: AppBar(title: const Text('Hero')),
            body: Center(
              child: GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const HeroSecond()),
                ),
                child: const Hero(
                  tag: 'hero',
                  child: Icon(Icons.star, size: 64),
                ),
              ),
            ),
          );
  }
}

class HeroSecond extends StatelessWidget {
  const HeroSecond({super.key});
  @override
  Widget build(BuildContext context) => Platform.isIOS
      ? CupertinoPageScaffold(
          navigationBar: const CupertinoNavigationBar(
            middle: Text('Hero second'),
          ),
          child: const Center(
            child: Hero(
              tag: 'hero',
              child: Icon(CupertinoIcons.star, size: 150),
            ),
          ),
        )
      : Scaffold(
          appBar: AppBar(title: const Text('Hero second')),
          body: const Center(
            child: Hero(tag: 'hero', child: Icon(Icons.star, size: 150)),
          ),
        );
}

/* ------------------- Draggable & DragTarget ------------------- */
class DragDropDemo extends StatefulWidget {
  const DragDropDemo({super.key});
  @override
  State<DragDropDemo> createState() => _DragDropDemoState();
}

class _DragDropDemoState extends State<DragDropDemo> {
  Color targetColor = Colors.grey.shade200;
  @override
  Widget build(BuildContext context) {
    final drag = Draggable<Color>(
      data: Colors.blue,
      feedback: Container(width: 80, height: 80, color: Colors.blue),
      child: Container(width: 80, height: 80, color: Colors.blue),
    );
    final target = DragTarget<Color>(
      onAccept: (c) => setState(() => targetColor = c),
      builder: (ctx, can, rej) => Container(
        width: 120,
        height: 120,
        color: targetColor,
        child: const Center(child: Text('Drop here')),
      ),
    );
    final body = Column(
      mainAxisSize: MainAxisSize.min,
      children: [drag, const SizedBox(height: 20), target],
    );
    return Platform.isIOS
        ? CupertinoPageScaffold(
            navigationBar: const CupertinoNavigationBar(
              middle: Text('Drag & Drop'),
            ),
            child: Center(child: body),
          )
        : Scaffold(
            appBar: AppBar(title: const Text('Drag & Drop')),
            body: Center(child: body),
          );
  }
}

/* ------------------- AnimatedContainer & AnimatedOpacity ------------------- */
class AnimatedDemo extends StatefulWidget {
  const AnimatedDemo({super.key});
  @override
  State<AnimatedDemo> createState() => _AnimatedDemoState();
}

class _AnimatedDemoState extends State<AnimatedDemo> {
  double size = 100;
  double opacity = 1.0;
  @override
  Widget build(BuildContext context) {
    final body = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          width: size,
          height: size,
          color: Colors.green,
        ),
        const SizedBox(height: 12),
        AnimatedOpacity(
          duration: const Duration(milliseconds: 400),
          opacity: opacity,
          child: const Text('Animated opacity'),
        ),
        const SizedBox(height: 12),
        ElevatedButton(
          onPressed: () => setState(() => size = size == 100 ? 150 : 100),
          child: const Text('Toggle Size'),
        ),
        ElevatedButton(
          onPressed: () => setState(() => opacity = opacity == 1 ? 0.2 : 1),
          child: const Text('Toggle Opacity'),
        ),
      ],
    );
    return Platform.isIOS
        ? CupertinoPageScaffold(
            navigationBar: const CupertinoNavigationBar(
              middle: Text('Animated widgets'),
            ),
            child: Center(child: body),
          )
        : Scaffold(
            appBar: AppBar(title: const Text('Animated widgets')),
            body: Center(child: body),
          );
  }
}
