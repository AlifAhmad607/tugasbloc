abstract class BangundatarEvent {}

class HitungLuas extends BangundatarEvent {
  final double panjang;
  final double lebar;

  HitungLuas(this.panjang, this.lebar);
}

class HitungKeliling extends BangundatarEvent {
  final double panjang;
  final double lebar;

  HitungKeliling(this.panjang, this.lebar);
}

class ResetBangundatar extends BangundatarEvent {}
