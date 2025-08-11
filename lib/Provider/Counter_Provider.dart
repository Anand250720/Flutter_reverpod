import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'Auth_provider.dart';


final firestoreProvider =
Provider<FirebaseFirestore>((ref) => FirebaseFirestore.instance);

final counterProvider =
StateNotifierProvider<CounterNotifier, AsyncValue<int>>((ref) {
  final uid = ref.watch(authStateProvider).value?.uid;
  if (uid == null) {
    return CounterNotifier(null);
  }
  return CounterNotifier(uid, ref.watch(firestoreProvider));
});

class CounterNotifier extends StateNotifier<AsyncValue<int>> {
  final String? uid;
  final FirebaseFirestore? _firestore;
  CounterNotifier(this.uid, [this._firestore])
      : super(const AsyncValue.loading()) {
    if (uid != null) {
      _listenToCounter();
    }
  }

  void _listenToCounter() {
    _firestore!.collection('counters').doc(uid).snapshots().listen((snapshot) {
      if (snapshot.exists) {
        final data = snapshot.data();
        if (data != null && data.containsKey('value')) {
          state = AsyncValue.data(data['value'] as int);
        } else {
          state = const AsyncValue.data(0);
        }
      } else {
        state = const AsyncValue.data(0);
      }
    });
  }

//Incerement Counter
  Future<void> increment() async {
    final current = state.value ?? 0;
    await _firestore!
        .collection('counters')
        .doc(uid)
        .set({'value': current + 1}, SetOptions(merge: true));
  }

  // Decrement Counter
  Future<void> decrement() async {
    final current = state.value ?? 0;
    await _firestore!
        .collection('counters')
        .doc(uid)
        .set({'value': current - 1}, SetOptions(merge: true));
  }

  //Reset Increment Counter
  Future<void> reset() async {
    await _firestore!
        .collection('counters')
        .doc(uid)
        .set({'value': 0}, SetOptions(merge: true));
  }
}