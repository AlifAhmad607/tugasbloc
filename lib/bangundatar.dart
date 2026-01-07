
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_blog/bloc/bloc.dart';
import 'package:flutter_blog/bloc/event.dart';
import 'package:flutter_blog/bloc/state.dart';

class BangundatarPage extends StatelessWidget {
  BangundatarPage({super.key});

  final TextEditingController panjangController = TextEditingController();
  final TextEditingController lebarController = TextEditingController();

  @override
Widget build(BuildContext context) {
  return BlocProvider(
    create: (_) => BangundatarBloc(),
    child: Builder(
      builder: (context) {
        return Scaffold(
          appBar: AppBar(
            title: const Text("Persegi Panjang"),
            centerTitle: true,
          ),
          body: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: panjangController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: "Masukkan Panjang",
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: lebarController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: "Masukkan Lebar",
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          final panjang =
                              double.tryParse(panjangController.text) ?? 0;
                          final lebar =
                              double.tryParse(lebarController.text) ?? 0;

                          context.read<BangundatarBloc>().add(
                                HitungLuas(panjang, lebar),
                              );
                        },
                        child: const Text("Luas"),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          final panjang =
                              double.tryParse(panjangController.text) ?? 0;
                          final lebar =
                              double.tryParse(lebarController.text) ?? 0;

                          context.read<BangundatarBloc>().add(
                                HitungKeliling(panjang, lebar),
                              );
                        },
                        child: const Text("Keliling"),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                const Text(
                  "HASIL",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                BlocBuilder<BangundatarBloc, BangundatarState>(
                  builder: (context, state) {
                    if (state is BangundatarResult) {
                      return Text(
                        state.hasil,
                        style: const TextStyle(fontSize: 18),
                      );
                    }
                    return const Text("-");
                  },
                ),

                const Spacer(),

                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {
                      panjangController.clear();
                      lebarController.clear();
                      context
                          .read<BangundatarBloc>()
                          .add(ResetBangundatar());
                    },
                    child: const Text("RESET"),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}
}