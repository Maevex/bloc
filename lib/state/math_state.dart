abstract class MathState {
  final int value;
  MathState(this.value);
}


class MathStateInitial extends MathState {
  MathStateInitial() : super(1); 
}


class MathStateUpdate extends MathState {
  MathStateUpdate(int val) : super(val);
}