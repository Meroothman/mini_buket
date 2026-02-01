import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'injection_container.dart' as di;
import 'features/bucket_list/presentation/cubit/bucket_cubit.dart';
import 'features/bucket_list/presentation/pages/bucket_list_page.dart';
import 'features/gratitude_jar/presentation/cubit/gratitude_cubit.dart';
import 'features/gratitude_jar/presentation/pages/gratitude_jar_page.dart';
import 'features/wheel/presentation/cubit/wheel_cubit.dart';
import 'features/wheel/presentation/pages/wheel_page.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      BlocProvider(
        create: (_) => di.sl<BucketCubit>(),
        child: const BucketListPage(),
      ),
      BlocProvider(
        create: (_) => di.sl<GratitudeCubit>(),
        child: const GratitudeJarPage(),
      ),
      BlocProvider(
        create: (_) => di.sl<WheelCubit>(),
        child: const WheelPage(),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: "Bucket List",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "Jar",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.casino),
            label: "Wheel",
          ),
        ],
      ),
    );
  }
}