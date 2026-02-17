const admin = require('firebase-admin');

// Initialize Firebase Admin SDK using Application Default Credentials
// This works with Firebase CLI login
if (!admin.apps.length) {
  admin.initializeApp({
    projectId: 'dawa-ca263',
  });
}

const db = admin.firestore();

/**
 * Migration script to add user_id to existing encounter documents
 * based on the mother_id -> user_Id mapping in the mother collection
 */
async function migrateEncounters() {
  console.log('Starting encounter migration...');
  
  // Step 1: Build a map of mother document ID -> user_Id
  const motherSnapshot = await db.collection('mother').get();
  const motherToUserMap = new Map();
  
  motherSnapshot.forEach((doc) => {
    const data = doc.data();
    if (data.user_Id) {
      motherToUserMap.set(doc.ref.path, data.user_Id);
      console.log(`Mapped mother ${doc.id} -> user ${data.user_Id.path}`);
    }
  });
  
  console.log(`Found ${motherToUserMap.size} mothers with user_Id`);
  
  // Step 2: Get all encounters and update them with user_id
  const encounterSnapshot = await db.collection('encounter').get();
  let updatedCount = 0;
  let skippedCount = 0;
  let errorCount = 0;
  
  const batch = db.batch();
  let batchCount = 0;
  const BATCH_LIMIT = 500; // Firestore batch limit
  
  for (const doc of encounterSnapshot.docs) {
    const data = doc.data();
    
    // Skip if already has user_id
    if (data.user_id) {
      skippedCount++;
      continue;
    }
    
    // Get user_id from mother_id mapping
    if (data.mother_id) {
      const motherPath = data.mother_id.path;
      const userId = motherToUserMap.get(motherPath);
      
      if (userId) {
        batch.update(doc.ref, { user_id: userId });
        updatedCount++;
        batchCount++;
        
        // Commit batch if we hit the limit
        if (batchCount >= BATCH_LIMIT) {
          await batch.commit();
          console.log(`Committed batch of ${batchCount} updates`);
          batchCount = 0;
        }
      } else {
        console.warn(`No user_Id found for mother: ${motherPath}`);
        errorCount++;
      }
    } else {
      console.warn(`Encounter ${doc.id} has no mother_id`);
      errorCount++;
    }
  }
  
  // Commit remaining updates
  if (batchCount > 0) {
    await batch.commit();
    console.log(`Committed final batch of ${batchCount} updates`);
  }
  
  console.log('\n--- Migration Complete ---');
  console.log(`Updated: ${updatedCount}`);
  console.log(`Skipped (already had user_id): ${skippedCount}`);
  console.log(`Errors: ${errorCount}`);
}

// Run the migration
migrateEncounters()
  .then(() => {
    console.log('Migration finished successfully');
    process.exit(0);
  })
  .catch((error) => {
    console.error('Migration failed:', error);
    process.exit(1);
  });
