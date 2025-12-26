const functions = require("firebase-functions");
const admin = require("firebase-admin");
// To avoid deployment errors, do not call admin.initializeApp() in your code

exports.getElevenlabApi = functions
  .region("asia-northeast1")
  .https.onCall((data, context) => {
    if (!context.auth.uid) {
      return;
    }
    const didiTekno =
      "c051abb3c5b4732324fa3005a9320d2c7be6f53981b191d575f5570bc218b49a";
    const didi908 = "sk_65d7713c050617dc6708ba0fa3f1fe79d4d8e5b696c2cf22";
    const didivarian = "sk_303f0e69b5ed1ccf03a2d2931c7f165e075c65a4d680ba5f";
    const nextlivin = "sk_473cd4f697ad3510d2f0e5675ef0dfdfaa13cc032dd3e508";

    return nextlivin;
  });
