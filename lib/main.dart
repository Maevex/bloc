import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flut_bloc/bloc/math_bloc.dart';
import 'package:flut_bloc/pages/halaman_tambah.dart';
import 'package:flut_bloc/pages/halaman_kurang.dart';
import 'package:flut_bloc/pages/halaman_kali.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<MathBloc>(create: (context) => MathBloc()),
      ],
      child: MaterialApp(
        title: 'Tugas BLoC Ilham',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
        ),
        // Route awal
        initialRoute: '/',
        routes: {
          '/': (context) => const HalamanTambah(),
          '/kurang': (context) => const HalamanKurang(),
          '/kali': (context) => const HalamanKali(),
        },
      ),
    );
  }
}