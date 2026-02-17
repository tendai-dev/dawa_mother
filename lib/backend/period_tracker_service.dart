import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class PeriodTrackerService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Get current user ID
  String? get userId => _auth.currentUser?.uid;

  // Save user settings
  Future<void> saveUserSettings({
    required int averageCycleLength,
    required int periodLength,
    required bool isRegular,
    DateTime? lastPeriodStart,
  }) async {
    if (userId == null) return;

    await _firestore
        .collection('users')
        .doc(userId)
        .collection('period_tracker_settings')
        .doc('settings')
        .set({
      'averageCycleLength': averageCycleLength,
      'periodLength': periodLength,
      'isRegular': isRegular,
      'lastPeriodStart': lastPeriodStart != null 
          ? Timestamp.fromDate(lastPeriodStart) 
          : null,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  // Load user settings
  Future<Map<String, dynamic>?> loadUserSettings() async {
    if (userId == null) return null;

    final doc = await _firestore
        .collection('users')
        .doc(userId)
        .collection('period_tracker_settings')
        .doc('settings')
        .get();

    if (doc.exists) {
      return doc.data();
    }
    return null;
  }

  // Save daily data (symptoms, notes, sexual activity)
  Future<void> saveDailyData({
    required DateTime date,
    List<String>? symptoms,
    List<String>? notes,
    List<Map<String, dynamic>>? sexualActivity,
  }) async {
    if (userId == null) return;

    // Normalize date to remove time
    final normalizedDate = DateTime(date.year, date.month, date.day);
    
    final data = <String, dynamic>{
      'date': Timestamp.fromDate(normalizedDate),
      'updatedAt': FieldValue.serverTimestamp(),
    };

    if (symptoms != null) {
      data['symptoms'] = symptoms;
    }

    if (notes != null) {
      data['notes'] = notes;
    }

    if (sexualActivity != null) {
      // Convert DateTime to Timestamp in sexual activity
      final formattedActivity = sexualActivity.map((activity) {
        return {
          'protected': activity['protected'],
          'time': Timestamp.fromDate(activity['time'] as DateTime),
        };
      }).toList();
      data['sexualActivity'] = formattedActivity;
    }

    await _firestore
        .collection('users')
        .doc(userId)
        .collection('period_tracker_data')
        .doc(_formatDateId(normalizedDate))
        .set(data, SetOptions(merge: true));
  }

  // Load daily data for a specific date
  Future<Map<String, dynamic>?> loadDailyData(DateTime date) async {
    if (userId == null) return null;

    final normalizedDate = DateTime(date.year, date.month, date.day);
    final doc = await _firestore
        .collection('users')
        .doc(userId)
        .collection('period_tracker_data')
        .doc(_formatDateId(normalizedDate))
        .get();

    if (doc.exists) {
      final data = doc.data();
      // Convert Firestore data back to Dart types
      if (data != null) {
        if (data['sexualActivity'] != null) {
          final activities = (data['sexualActivity'] as List)
              .map((activity) => {
                    'protected': activity['protected'],
                    'time': (activity['time'] as Timestamp).toDate(),
                  })
              .toList();
          data['sexualActivity'] = activities;
        }
        if (data['date'] != null) {
          data['date'] = (data['date'] as Timestamp).toDate();
        }
      }
      return data;
    }
    return null;
  }

  // Load all data for a date range
  Future<List<Map<String, dynamic>>> loadDateRangeData(
    DateTime startDate,
    DateTime endDate,
  ) async {
    if (userId == null) return [];

    final query = await _firestore
        .collection('users')
        .doc(userId)
        .collection('period_tracker_data')
        .where('date', isGreaterThanOrEqualTo: Timestamp.fromDate(startDate))
        .where('date', isLessThanOrEqualTo: Timestamp.fromDate(endDate))
        .get();

    return query.docs.map((doc) {
      final data = doc.data();
      // Convert Firestore data
      if (data['sexualActivity'] != null) {
        final activities = (data['sexualActivity'] as List)
            .map((activity) => {
                  'protected': activity['protected'],
                  'time': (activity['time'] as Timestamp).toDate(),
                })
            .toList();
        data['sexualActivity'] = activities;
      }
      if (data['date'] != null) {
        data['date'] = (data['date'] as Timestamp).toDate();
      }
      return data;
    }).toList();
  }

  // Load all period start dates
  Future<List<DateTime>> loadAllPeriodStarts() async {
    if (userId == null) return [];

    final settings = await loadUserSettings();
    if (settings != null && settings['lastPeriodStart'] != null) {
      final lastPeriodStart = (settings['lastPeriodStart'] as Timestamp).toDate();
      
      // In a real app, you might want to store all period starts separately
      // For now, we'll return just the last one
      return [lastPeriodStart];
    }
    return [];
  }

  // Helper method to format date as ID (YYYY-MM-DD)
  String _formatDateId(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }
}