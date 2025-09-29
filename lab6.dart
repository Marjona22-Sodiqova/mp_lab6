import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CounterModel()),
        ChangeNotifierProvider(create: (_) => UserModel()),
        ChangeNotifierProvider(create: (_) => ThemeModel()),
        ChangeNotifierProvider(create: (_) => TodoListModel()),
        ChangeNotifierProvider(create: (_) => SettingsModel()),
        ChangeNotifierProvider(create: (_) => CartModel()),
        ChangeNotifierProvider(create: (_) => FavoriteModel()),
        ChangeNotifierProvider(create: (_) => AsyncDataModel()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeModel>(
      builder: (context, themeModel, child) {
        return MaterialApp(
          title: 'Lab 6 - Complete State Management',
          theme: themeModel.isDarkMode ? ThemeData.dark() : ThemeData.light(),
          home: const MainNavigationScreen(),
        );
      },
    );
  }
}

// ========== MODELS ==========
class CounterModel extends ChangeNotifier {
  int _count = 0;
  int get count => _count;

  void increment() {
    _count++;
    notifyListeners();
  }

  void decrement() {
    _count--;
    notifyListeners();
  }

  void reset() {
    _count = 0;
    notifyListeners();
  }
}

class UserModel extends ChangeNotifier {
  String _username = 'Guest';
  String get username => _username;

  void changeUsername(String newName) {
    _username = newName;
    notifyListeners();
  }

  void setAdmin() {
    _username = 'Admin';
    notifyListeners();
  }
}

class ThemeModel extends ChangeNotifier {
  bool _isDarkMode = false;
  bool get isDarkMode => _isDarkMode;

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }
}

class TodoListModel extends ChangeNotifier {
  final List<String> _tasks = [];
  List<String> get tasks => _tasks;

  void addTask(String task) {
    _tasks.add(task);
    notifyListeners();
  }

  void removeTask(int index) {
    _tasks.removeAt(index);
    notifyListeners();
  }
}

class SettingsModel extends ChangeNotifier {
  bool _notificationsEnabled = true;
  double _volumeLevel = 0.7;

  bool get notificationsEnabled => _notificationsEnabled;
  double get volumeLevel => _volumeLevel;

  void setNotificationsEnabled(bool value) {
    _notificationsEnabled = value;
    notifyListeners();
  }

  void setVolumeLevel(double value) {
    _volumeLevel = value;
    notifyListeners();
  }
}

class CartModel extends ChangeNotifier {
  final List<String> _items = [];
  List<String> get items => _items;

  void addItem(String item) {
    _items.add(item);
    notifyListeners();
  }

  void removeItem(int index) {
    _items.removeAt(index);
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}

class FavoriteModel extends ChangeNotifier {
  bool _isFavorited = false;
  bool get isFavorited => _isFavorited;

  void toggleFavorite() {
    _isFavorited = !_isFavorited;
    notifyListeners();
  }
}

class AsyncDataModel extends ChangeNotifier {
  bool _isLoading = false;
  String _data = '';

  bool get isLoading => _isLoading;
  String get data => _data;

  Future<void> fetchData() async {
    _isLoading = true;
    notifyListeners();

    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    _isLoading = false;
    _data = 'Fetched user data: John Doe (ID: 12345)';
    notifyListeners();
  }
}

// ========== MAIN NAVIGATION ==========
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const Section1Screen(),
    const Section2Screen(),
    const Section3Screen(),
    const Section4Screen(),
    const Section5Screen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab 6 - Complete State Management'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          Consumer<ThemeModel>(
            builder: (context, themeModel, child) {
              return IconButton(
                icon: Icon(themeModel.isDarkMode ? Icons.light_mode : Icons.dark_mode),
                onPressed: () => themeModel.toggleTheme(),
              );
            },
          ),
        ],
      ),
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        backgroundColor: Colors.blue,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.architecture), label: 'Sec 1'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Sec 2'),
          BottomNavigationBarItem(icon: Icon(Icons.share), label: 'Sec 3'),
          BottomNavigationBarItem(icon: Icon(Icons.build), label: 'Sec 4'),
          BottomNavigationBarItem(icon: Icon(Icons.extension), label: 'Sec 5'),
        ],
      ),
    );
  }
}

// ========== SECTION 1: Understanding State Concept ==========
class Section1Screen extends StatelessWidget {
  const Section1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Section 1: Understanding State Concept', 
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          
          // Task 1
          const Text('Task 1: Stateless vs Stateful Widget', 
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const StateProfileCard(),
          const SizedBox(height: 8),
          const InteractiveProfileCard(),
          const SizedBox(height: 20),
          
          // Task 2
          const Text('Task 2: Product Card', 
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const ProductCard(productName: 'Flutter Book', price: 29.99),
          const SizedBox(height: 20),
          
          // Task 3
          const Text('Task 3: Like Button (Non-interactive)', 
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const LikeButtonNonInteractive(),
          const SizedBox(height: 20),
          
          // Task 4
          const Text('Task 4: Like Button (Interactive)', 
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const LikeButtonInteractive(),
          const SizedBox(height: 20),
          
          // Task 5
          const Text('Task 5: User Name Input', 
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const UserNameInput(),
        ],
      ),
    );
  }
}

// Task 1: StatelessWidget
class StateProfileCard extends StatelessWidget {
  const StateProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: ListTile(
        leading: Icon(Icons.person),
        title: Text('John Doe'),
        subtitle: Text('john.doe@email.com'),
      ),
    );
  }
}

// Task 1: StatefulWidget
class InteractiveProfileCard extends StatefulWidget {
  const InteractiveProfileCard({super.key});

  @override
  State<InteractiveProfileCard> createState() => _InteractiveProfileCardState();
}

class _InteractiveProfileCardState extends State<InteractiveProfileCard> {
  @override
  Widget build(BuildContext context) {
    return const Card(
      child: ListTile(
        leading: Icon(Icons.person),
        title: Text('Jane Smith'),
        subtitle: Text('jane.smith@email.com'),
      ),
    );
  }
}

// Task 2: ProductCard
class ProductCard extends StatelessWidget {
  final String productName;
  final double price;

  const ProductCard({
    super.key,
    required this.productName,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(productName, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('\$$price', style: const TextStyle(fontSize: 16, color: Colors.green)),
          ],
        ),
      ),
    );
  }
}

// Task 3: Like Button (non-interactive)
class LikeButtonNonInteractive extends StatefulWidget {
  const LikeButtonNonInteractive({super.key});

  @override
  State<LikeButtonNonInteractive> createState() => _LikeButtonNonInteractiveState();
}

class _LikeButtonNonInteractiveState extends State<LikeButtonNonInteractive> {
  bool _isLiked = false;

  @override
  Widget build(BuildContext context) {
    return Icon(
      _isLiked ? Icons.favorite : Icons.favorite_border,
      color: _isLiked ? Colors.red : Colors.grey,
      size: 40,
    );
  }
}

// Task 4: Like Button (interactive)
class LikeButtonInteractive extends StatefulWidget {
  const LikeButtonInteractive({super.key});

  @override
  State<LikeButtonInteractive> createState() => _LikeButtonInteractiveState();
}

class _LikeButtonInteractiveState extends State<LikeButtonInteractive> {
  bool _isLiked = false;

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
    });
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(_isLiked ? Icons.favorite : Icons.favorite_border,
          color: _isLiked ? Colors.red : Colors.grey),
      iconSize: 40,
      onPressed: _toggleLike,
    );
  }
}

// Task 5: User Name Input
class UserNameInput extends StatefulWidget {
  const UserNameInput({super.key});

  @override
  State<UserNameInput> createState() => _UserNameInputState();
}

class _UserNameInputState extends State<UserNameInput> {
  String _userName = '';

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(
          decoration: const InputDecoration(
            labelText: 'Enter your name',
            border: OutlineInputBorder(),
          ),
          onChanged: (value) {
            setState(() {
              _userName = value;
            });
          },
        ),
        const SizedBox(height: 16),
        Text('Current name: $_userName'),
      ],
    );
  }
}

// ========== SECTION 2: setState Management ==========
class Section2Screen extends StatelessWidget {
  const Section2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Section 2: setState Management', 
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          
          // Task 1 & 2
          const Text('Task 1 & 2: Counter with Increment/Decrement', 
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const CounterPage(),
          const SizedBox(height: 20),
          
          // Task 3
          const Text('Task 3: Visibility Toggle', 
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const VisibilityToggle(),
          const SizedBox(height: 20),
          
          // Task 4
          const Text('Task 4: List Manager', 
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const ListManager(),
          const SizedBox(height: 20),
          
          // Task 5
          const Text('Task 5: Color Box', 
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const ColorBox(),
        ],
      ),
    );
  }
}

// Task 1 & 2: Counter with both buttons
class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _decrementCounter() {
    setState(() {
      _counter--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Count: $_counter', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FloatingActionButton(
              onPressed: _decrementCounter,
              child: const Icon(Icons.remove),
            ),
            const SizedBox(width: 20),
            FloatingActionButton(
              onPressed: _incrementCounter,
              child: const Icon(Icons.add),
            ),
          ],
        ),
      ],
    );
  }
}

// Task 3: Visibility Toggle
class VisibilityToggle extends StatefulWidget {
  const VisibilityToggle({super.key});

  @override
  State<VisibilityToggle> createState() => _VisibilityToggleState();
}

class _VisibilityToggleState extends State<VisibilityToggle> {
  bool _isVisible = true;

  void _toggleVisibility() {
    setState(() {
      _isVisible = !_isVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton(
          onPressed: _toggleVisibility,
          child: Text(_isVisible ? 'Hide Text' : 'Show Text'),
        ),
        const SizedBox(height: 16),
        if (_isVisible)
          const Text('This text is visible!', style: TextStyle(fontSize: 18)),
      ],
    );
  }
}

// Task 4: List Manager
class ListManager extends StatefulWidget {
  const ListManager({super.key});

  @override
  State<ListManager> createState() => _ListManagerState();
}

class _ListManagerState extends State<ListManager> {
  final List<String> _items = [];
  final TextEditingController _controller = TextEditingController();

  void _addItem() {
    if (_controller.text.isNotEmpty) {
      setState(() {
        _items.add(_controller.text);
        _controller.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                decoration: const InputDecoration(
                  labelText: 'Enter item',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(width: 10),
            ElevatedButton(
              onPressed: _addItem,
              child: const Text('Add'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 200,
          child: ListView.builder(
            itemCount: _items.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(_items[index]),
                leading: const Icon(Icons.circle, size: 8),
              );
            },
          ),
        ),
      ],
    );
  }
}

// Task 5: Color Box
class ColorBox extends StatefulWidget {
  const ColorBox({super.key});

  @override
  State<ColorBox> createState() => _ColorBoxState();
}

class _ColorBoxState extends State<ColorBox> {
  Color _boxColor = Colors.grey;

  void _changeColor(Color color) {
    setState(() {
      _boxColor = color;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 200,
          height: 200,
          color: _boxColor,
          child: const Center(child: Text('Color Box')),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => _changeColor(Colors.red),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text('Red', style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(width: 10),
            ElevatedButton(
              onPressed: () => _changeColor(Colors.green),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              child: const Text('Green', style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(width: 10),
            ElevatedButton(
              onPressed: () => _changeColor(Colors.blue),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
              child: const Text('Blue', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ],
    );
  }
}

// ========== SECTION 3: Lifting State Up ==========
class Section3Screen extends StatelessWidget {
  const Section3Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Section 3: Lifting State Up', 
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          
          // Task 1
          const Text('Task 1: Switch Manager', 
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const SwitchManager(),
          const SizedBox(height: 20),
          
          // Task 2
          const Text('Task 2: Greeting', 
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const GreetingManager(),
          const SizedBox(height: 20),
          
          // Task 3
          const Text('Task 3: Temperature Converter', 
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const TemperatureConverter(),
          const SizedBox(height: 20),
          
          // Task 4
          const Text('Task 4: Satisfaction Survey', 
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const SatisfactionSurvey(),
          const SizedBox(height: 20),
          
          // Task 5
          const Text('Task 5: Prop Drilling Example', 
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const PropDrillingExample(),
        ],
      ),
    );
  }
}

// Task 1: Switch Manager
class SwitchManager extends StatefulWidget {
  const SwitchManager({super.key});

  @override
  State<SwitchManager> createState() => _SwitchManagerState();
}

class _SwitchManagerState extends State<SwitchManager> {
  bool _isActive = false;

  void _handleSwitchChanged(bool newValue) {
    setState(() {
      _isActive = newValue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('The Switch is: ${_isActive ? "ON" : "OFF"}'),
        InteractiveSwitch(
          isActive: _isActive,
          onChanged: _handleSwitchChanged,
        ),
      ],
    );
  }
}

class InteractiveSwitch extends StatelessWidget {
  final bool isActive;
  final ValueChanged<bool> onChanged;

  const InteractiveSwitch({
    super.key,
    required this.isActive,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: isActive,
      onChanged: onChanged,
    );
  }
}

// Task 2: Greeting
class GreetingManager extends StatefulWidget {
  const GreetingManager({super.key});

  @override
  State<GreetingManager> createState() => _GreetingManagerState();
}

class _GreetingManagerState extends State<GreetingManager> {
  String _name = "Guest";

  @override
  Widget build(BuildContext context) {
    return Greeting(name: _name);
  }
}

class Greeting extends StatelessWidget {
  final String name;

  const Greeting({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Text('Hello, $name', style: const TextStyle(fontSize: 18));
  }
}

// Task 3: Temperature Converter
class TemperatureConverter extends StatefulWidget {
  const TemperatureConverter({super.key});

  @override
  State<TemperatureConverter> createState() => _TemperatureConverterState();
}

class _TemperatureConverterState extends State<TemperatureConverter> {
  double _celsius = 0.0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CelsiusInput(
          celsius: _celsius,
          onChanged: (value) {
            setState(() {
              _celsius = value;
            });
          },
        ),
        FahrenheitDisplay(celsius: _celsius),
      ],
    );
  }
}

class CelsiusInput extends StatelessWidget {
  final double celsius;
  final ValueChanged<double> onChanged;

  const CelsiusInput({
    super.key,
    required this.celsius,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: const InputDecoration(
        labelText: 'Celsius',
        border: OutlineInputBorder(),
      ),
      keyboardType: TextInputType.number,
      onChanged: (value) {
        final doubleValue = double.tryParse(value) ?? 0.0;
        onChanged(doubleValue);
      },
    );
  }
}

class FahrenheitDisplay extends StatelessWidget {
  final double celsius;

  const FahrenheitDisplay({super.key, required this.celsius});

  @override
  Widget build(BuildContext context) {
    final fahrenheit = (celsius * 9 / 5) + 32;
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Text('$celsius°C = ${fahrenheit.toStringAsFixed(1)}°F',
        style: const TextStyle(fontSize: 18)),
    );
  }
}

// Task 4: Satisfaction Survey
class SatisfactionSurvey extends StatefulWidget {
  const SatisfactionSurvey({super.key});

  @override
  State<SatisfactionSurvey> createState() => _SatisfactionSurveyState();
}

class _SatisfactionSurveyState extends State<SatisfactionSurvey> {
  double _satisfaction = 5.0;

  String _getSatisfactionText() {
    if (_satisfaction < 3) return "Awful";
    if (_satisfaction < 7) return "Okay";
    return "Great!";
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Slider(
          value: _satisfaction,
          min: 0,
          max: 10,
          divisions: 10,
          onChanged: (value) {
            setState(() {
              _satisfaction = value;
            });
          },
        ),
        Text('Satisfaction: ${_satisfaction.toStringAsFixed(1)} - ${_getSatisfactionText()}',
          style: const TextStyle(fontSize: 18)),
      ],
    );
  }
}

// Task 5: Prop Drilling
class PropDrillingExample extends StatefulWidget {
  const PropDrillingExample({super.key});

  @override
  State<PropDrillingExample> createState() => _PropDrillingExampleState();
}

class _PropDrillingExampleState extends State<PropDrillingExample> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Grandparent Counter: $_counter', style: const TextStyle(fontSize: 18)),
        const SizedBox(height: 16),
        ParentWidget(
          counter: _counter,
          onIncrement: _incrementCounter,
        ),
      ],
    );
  }
}

class ParentWidget extends StatelessWidget {
  final int counter;
  final VoidCallback onIncrement;

  const ParentWidget({
    super.key,
    required this.counter,
    required this.onIncrement,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.grey[200],
      child: Column(
        children: [
          Text('Parent (counter: $counter)'),
          const SizedBox(height: 16),
          ChildWidget(
            counter: counter,
            onIncrement: onIncrement,
          ),
        ],
      ),
    );
  }
}

class ChildWidget extends StatelessWidget {
  final int counter;
  final VoidCallback onIncrement;

  const ChildWidget({
    super.key,
    required this.counter,
    required this.onIncrement,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.grey[300],
      child: Column(
        children: [
          Text('Child (counter: $counter)'),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: onIncrement,
            child: const Text('Increment in Grandparent'),
          ),
        ],
      ),
    );
  }
}

// ========== SECTION 4: Provider ==========
class Section4Screen extends StatelessWidget {
  const Section4Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Section 4: Provider State Management', 
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          
          // Task 1
          const Text('Task 1: Provider Counter', 
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const ProviderCounter(),
          const SizedBox(height: 20),
          
          // Task 2
          const Text('Task 2: User Model', 
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const UserModelWidget(),
          const SizedBox(height: 20),
          
          // Task 3
          const Text('Task 3: Extended Counter', 
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const ExtendedCounter(),
          const SizedBox(height: 20),
          
          // Task 4
          const Text('Task 4: Theme Switcher', 
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const ThemeSwitcher(),
          const SizedBox(height: 20),
          
          // Task 5
          const Text('Task 5: Todo List', 
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const TodoListWidget(),
        ],
      ),
    );
  }
}

// Task 1: Provider Counter
class ProviderCounter extends StatelessWidget {
  const ProviderCounter({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Consumer<CounterModel>(
          builder: (context, counter, child) => Text(
            'Count: ${counter.count}',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
        const SizedBox(height: 16),
        FloatingActionButton(
          onPressed: () {
            Provider.of<CounterModel>(context, listen: false).increment();
          },
          child: const Icon(Icons.add),
        ),
      ],
    );
  }
}

// Task 2: User Model
class UserModelWidget extends StatelessWidget {
  const UserModelWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Consumer<UserModel>(
          builder: (context, user, child) => Text(
            'Username: ${user.username}',
            style: const TextStyle(fontSize: 18),
          ),
        ),
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: () {
            Provider.of<UserModel>(context, listen: false).setAdmin();
          },
          child: const Text('Set as Admin'),
        ),
      ],
    );
  }
}

// Task 3: Extended Counter
class ExtendedCounter extends StatelessWidget {
  const ExtendedCounter({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Consumer<CounterModel>(
          builder: (context, counter, child) => Text(
            'Count: ${counter.count}',
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Provider.of<CounterModel>(context, listen: false).decrement(),
              child: const Text('--'),
            ),
            const SizedBox(width: 16),
            ElevatedButton(
              onPressed: () => Provider.of<CounterModel>(context, listen: false).increment(),
              child: const Text('++'),
            ),
            const SizedBox(width: 16),
            ElevatedButton(
              onPressed: () => Provider.of<CounterModel>(context, listen: false).reset(),
              child: const Text('Reset'),
            ),
          ],
        ),
      ],
    );
  }
}

// Task 4: Theme Switcher
class ThemeSwitcher extends StatelessWidget {
  const ThemeSwitcher({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeModel>(
      builder: (context, theme, child) {
        return SwitchListTile(
          title: const Text('Dark Mode'),
          value: theme.isDarkMode,
          onChanged: (value) => theme.toggleTheme(),
        );
      },
    );
  }
}

// Task 5: Todo List
class TodoListWidget extends StatefulWidget {
  const TodoListWidget({super.key});

  @override
  State<TodoListWidget> createState() => _TodoListWidgetState();
}

class _TodoListWidgetState extends State<TodoListWidget> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                decoration: const InputDecoration(
                  labelText: 'New task',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(width: 10),
            ElevatedButton(
              onPressed: () {
                if (_controller.text.isNotEmpty) {
                  Provider.of<TodoListModel>(context, listen: false).addTask(_controller.text);
                  _controller.clear();
                }
              },
              child: const Text('Add'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Consumer<TodoListModel>(
          builder: (context, todoList, child) {
            return SizedBox(
              height: 200,
              child: ListView.builder(
                itemCount: todoList.tasks.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(todoList.tasks[index]),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => todoList.removeTask(index),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ],
    );
  }
}

// ========== SECTION 5: Optional Tasks ==========
class Section5Screen extends StatelessWidget {
  const Section5Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Section 5: Optional Tasks', 
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          
          // Task 2
          const Text('Task 2: Favorite with Provider', 
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const FavoriteWithProvider(),
          const SizedBox(height: 20),
          
          // Task 3
          const Text('Task 3: Shopping Cart', 
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const ShoppingCartDemo(),
          const SizedBox(height: 20),
          
          // Task 4
          const Text('Task 4: Async Data Fetching', 
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const AsyncDataWidget(),
          const SizedBox(height: 20),
          
          // Task 5
          const Text('Task 5: Settings Screen', 
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const SettingsScreen(),
        ],
      ),
    );
  }
}

// Task 2: Favorite with Provider
class FavoriteWithProvider extends StatelessWidget {
  const FavoriteWithProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<FavoriteModel>(
      builder: (context, favorite, child) {
        return Column(
          children: [
            IconButton(
              icon: Icon(
                favorite.isFavorited ? Icons.favorite : Icons.favorite_border,
                color: favorite.isFavorited ? Colors.red : Colors.grey,
                size: 40,
              ),
              onPressed: () => favorite.toggleFavorite(),
            ),
            Text(favorite.isFavorited ? 'Favorited!' : 'Not Favorited'),
          ],
        );
      },
    );
  }
}

// Task 3: Shopping Cart
class ShoppingCartDemo extends StatelessWidget {
  const ShoppingCartDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text('Products', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ProductItem(name: 'Product A'),
            ProductItem(name: 'Product B'),
            ProductItem(name: 'Product C'),
          ],
        ),
        const SizedBox(height: 16),
        const Text('Cart', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Consumer<CartModel>(
          builder: (context, cart, child) {
            return Column(
              children: [
                Text('Items in cart: ${cart.items.length}'),
                if (cart.items.isNotEmpty)
                  ...cart.items.map((item) => ListTile(
                    title: Text(item),
                    trailing: IconButton(
                      icon: const Icon(Icons.remove_shopping_cart),
                      onPressed: () {
                        final index = cart.items.indexOf(item);
                        cart.removeItem(index);
                      },
                    ),
                  )).toList(),
              ],
            );
          },
        ),
      ],
    );
  }
}

class ProductItem extends StatelessWidget {
  final String name;

  const ProductItem({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(name),
        ElevatedButton(
          onPressed: () {
            Provider.of<CartModel>(context, listen: false).addItem(name);
          },
          child: const Text('Add to Cart'),
        ),
      ],
    );
  }
}

// Task 4: Async Data Fetching
class AsyncDataWidget extends StatelessWidget {
  const AsyncDataWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AsyncDataModel>(
      builder: (context, asyncData, child) {
        return Column(
          children: [
            ElevatedButton(
              onPressed: () => asyncData.fetchData(),
              child: const Text('Fetch Data'),
            ),
            const SizedBox(height: 16),
            if (asyncData.isLoading)
              const Column(
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 8),
                  Text('Loading...'),
                ],
              ),
            if (!asyncData.isLoading && asyncData.data.isNotEmpty)
              Text(asyncData.data),
          ],
        );
      },
    );
  }
}

// Task 5: Settings Screen
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsModel>(
      builder: (context, settings, child) {
        return Column(
          children: [
            SwitchListTile(
              title: const Text('Notifications'),
              value: settings.notificationsEnabled,
              onChanged: (value) => settings.setNotificationsEnabled(value),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Volume Level'),
                  Slider(
                    value: settings.volumeLevel,
                    onChanged: (value) => settings.setVolumeLevel(value),
                  ),
                  Text('Volume: ${(settings.volumeLevel * 100).toInt()}%'),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}