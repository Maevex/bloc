abstract class MathEvent {}

// Event untuk Penjumlahan, membawa variable input
class EventTambah extends MathEvent {
  final int input;
  EventTambah(this.input);
}

// Event untuk Pengurangan
class EventKurang extends MathEvent {
  final int input;
  EventKurang(this.input);
}

// Event untuk Perkalian
class EventKali extends MathEvent {
  final int input;
  EventKali(this.input);
}