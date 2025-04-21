/**
 * Import function triggers from their respective submodules:
 *
 * const {onCall} = require("firebase-functions/v2/https");
 * const {onDocumentWritten} = require("firebase-functions/v2/firestore");
 *
 * See a full list of supported triggers at https://firebase.google.com/docs/functions
 */
const functions = require("firebase-functions");
const admin = require("firebase-admin");

admin.initializeApp();

exports.sendNotification = functions.https.onRequest(async (req, res) => {
  try {
    const {token, title, body} = req.body;

    if (!token || !title || !body) {
      return res.status(400).json({error: "Missing fields"});
    }

    const message = {
      token,
      notification: {title, body},
    }; // ✅ Added trailing comma

    await admin.messaging().send(message);

    return res.status(200).json({
      success: true,
      msg: "Sent",
    }); // ✅ Added trailing comma
  } catch (error) {
    console.error("Error:", error.message);
    return res.status(500).json({error: "Failed"});
  }
});

// Create and deploy your first functions
// https://firebase.google.com/docs/functions/get-started

// exports.helloWorld = onRequest((request, response) => {
//   logger.info("Hello logs!", {structuredData: true});
//   response.send("Hello from Firebase!");
// });
