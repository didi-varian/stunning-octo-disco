const functions = require("firebase-functions");
const admin = require("firebase-admin");
// To avoid deployment errors, do not call admin.initializeApp() in your code

exports.updateProfile = functions
  .region("asia-northeast1")
  .https.onCall(async (data, context) => {
    if (!context.auth.uid) {
      return {
        code: "unauthenticated",
        message: "User must be authenticated.",
        success: false,
      };
    }
    // Write your code below!

    const uid = context.auth.uid;
    const { photoUrl, fullName, furigana, phoneNumber, photoHash } = data;

    // Prepare update object
    const updateData = {};
    if (photoUrl !== undefined) updateData.photo_url = photoUrl;
    if (fullName !== undefined) updateData.display_name = fullName;
    if (furigana !== undefined) updateData.furigana = furigana;
    if (phoneNumber !== undefined) updateData.phone_number = phoneNumber;
    if (photoHash !== undefined) updateData.photo_hash = photoHash;

    try {
      await admin.firestore().collection("users").doc(uid).update(updateData);
      return {
        code: "ok",
        message: "Profile updated successfully.",
        success: true,
      };
    } catch (error) {
      return {
        code: "internal",
        message: error.message || "Failed to update profile.",
        success: false,
      };
    }
  });
