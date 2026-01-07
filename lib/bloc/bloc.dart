import 'package:bloc/bloc.dart';
import 'package:flutter_blog/bloc/event.dart';
import 'package:flutter_blog/bloc/state.dart';


class BangundatarBloc extends Bloc<BangundatarEvent, BangundatarState> {
  BangundatarBloc() : super(BangundatarInitial()) {
    on<HitungLuas>((event, emit) {
      final luas = event.panjang * event.lebar;
      emit(BangundatarResult("Luas = $luas"));
    });

    on<HitungKeliling>((event, emit) {
      final keliling = 2 * (event.panjang + event.lebar);
      emit(BangundatarResult("Keliling = $keliling"));
    });

    on<ResetBangundatar>((event, emit) {
      emit(BangundatarInitial());
    });
  }
}
