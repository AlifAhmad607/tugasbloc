abstract class BangundatarState {}

class BangundatarInitial extends BangundatarState {}

class BangundatarResult extends BangundatarState {
  final String hasil;

  BangundatarResult(this.hasil);
}
