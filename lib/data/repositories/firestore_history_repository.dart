import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/history_entry_model.dart';
import 'history_repository.dart';

class FirestoreHistoryRepository implements HistoryRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // We maintain a local cache so the UI can be synchronous where needed
  List<HistoryEntryModel> _cache = [];

  String? get _uid {
    try {
      return _auth.currentUser?.uid;
    } catch (_) {
      return null;
    }
  }

  CollectionReference<Map<String, dynamic>>? get _historyRef {
    try {
      final uid = _uid;
      if (uid == null) return null;
      return _firestore.collection('users').doc(uid).collection('history');
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> init() async {
    final ref = _historyRef;
    if (ref != null) {
      final snapshot = await ref.orderBy('createdAt', descending: true).get();
      _cache = snapshot.docs.map((doc) {
        final data = doc.data();
        return HistoryEntryModel(
          figureName: data['figureName'] as String? ?? '',
          biography: data['biography'] as String? ?? '',
          modelUsed: data['modelUsed'] as String? ?? '',
          createdAt: DateTime.fromMillisecondsSinceEpoch(data['createdAt'] as int? ?? 0),
        );
      }).toList();
    }
  }

  @override
  List<HistoryEntryModel> getAll() {
    return _cache;
  }

  @override
  Future<void> save(HistoryEntryModel entry) async {
    _cache.insert(0, entry); // Optimistic UI update
    
    final ref = _historyRef;
    if (ref != null) {
      await ref.doc(entry.createdAt.millisecondsSinceEpoch.toString()).set({
        'figureName': entry.figureName,
        'biography': entry.biography,
        'modelUsed': entry.modelUsed,
        'createdAt': entry.createdAt.millisecondsSinceEpoch,
      });
    }
  }

  @override
  Future<void> deleteAt(int index) async {
    if (index >= 0 && index < _cache.length) {
      final entry = _cache[index];
      _cache.removeAt(index);
      
      final ref = _historyRef;
      if (ref != null) {
        await ref.doc(entry.createdAt.millisecondsSinceEpoch.toString()).delete();
      }
    }
  }

  @override
  Future<void> clear() async {
    _cache.clear();
    
    final ref = _historyRef;
    if (ref != null) {
      final snapshot = await ref.get();
      for (var doc in snapshot.docs) {
        await doc.reference.delete();
      }
    }
  }
}
