import 'package:cloud_firestore/cloud_firestore.dart';

/// Migration function to add user_id to existing encounter documents
/// Call this function once from your app (e.g., from a button or on startup)
Future<void> migrateEncountersToAddUserId() async {
  print('Starting encounter migration...');
  
  final db = FirebaseFirestore.instance;
  
  // Step 1: Build a map of mother document path -> user_Id
  final motherSnapshot = await db.collection('mother').get();
  final Map<String, DocumentReference> motherToUserMap = {};
  
  for (final doc in motherSnapshot.docs) {
    final data = doc.data();
    if (data['user_Id'] != null) {
      motherToUserMap[doc.reference.path] = data['user_Id'] as DocumentReference;
      print('Mapped mother ${doc.id} -> user ${(data['user_Id'] as DocumentReference).path}');
    }
  }
  
  print('Found ${motherToUserMap.length} mothers with user_Id');
  
  // Step 2: Get all encounters and update them with user_id
  final encounterSnapshot = await db.collection('encounter').get();
  int updatedCount = 0;
  int skippedCount = 0;
  int errorCount = 0;
  
  for (final doc in encounterSnapshot.docs) {
    final data = doc.data();
    
    // Skip if already has user_id
    if (data['user_id'] != null) {
      skippedCount++;
      continue;
    }
    
    // Get user_id from mother_id mapping
    if (data['mother_id'] != null) {
      final motherRef = data['mother_id'] as DocumentReference;
      final userId = motherToUserMap[motherRef.path];
      
      if (userId != null) {
        await doc.reference.update({'user_id': userId});
        updatedCount++;
        print('Updated encounter ${doc.id} with user_id');
      } else {
        print('WARNING: No user_Id found for mother: ${motherRef.path}');
        errorCount++;
      }
    } else {
      print('WARNING: Encounter ${doc.id} has no mother_id');
      errorCount++;
    }
  }
  
  print('\n--- Migration Complete ---');
  print('Updated: $updatedCount');
  print('Skipped (already had user_id): $skippedCount');
  print('Errors: $errorCount');
}
