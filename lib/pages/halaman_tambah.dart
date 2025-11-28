import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flut_bloc/bloc/math_bloc.dart';
import 'package:flut_bloc/event/math_event.dart';
import 'package:flut_bloc/state/math_state.dart';

class HalamanTambah extends StatefulWidget {
  const HalamanTambah({super.key});

  @override
  State<HalamanTambah> createState() => _HalamanTambahState();
}

class _HalamanTambahState extends State<HalamanTambah> {
  
  final TextEditingController inputController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MathBloc, MathState>(
      builder: (context, state) {
        
        return _view(context, state.value);
      },
    );
  }

  Widget _view(BuildContext context, int currentNumber) {
    return Scaffold(
      appBar: AppBar(title: const Text("Halaman Penjumlahan")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Angka Saat Ini:", style: TextStyle(fontSize: 18)),
            
            Text(currentNumber.toString(),
                style: const TextStyle(fontSize: 50, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            
           
            TextField(
              controller: inputController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Masukkan angka untuk ditambah",
              ),
            ),
            const SizedBox(height: 20),

           
            ElevatedButton(
              onPressed: () {
               
                int inputVal = int.tryParse(inputController.text) ?? 0;
                
               
                context.read<MathBloc>().add(EventTambah(inputVal));
                
               
                inputController.clear();
              },
              child: const Text("TAMBAH"),
            ),
            const SizedBox(height: 20),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                 ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/kurang'), child: Text("Ke Pengurangan")),
                 ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/kali'), child: Text("Ke Perkalian")),
              ],
            )
          ],
        ),
      ),
    );
  }
}