const functions = require("firebase-functions");
const admin = require("firebase-admin");
// To avoid deployment errors, do not call admin.initializeApp() in your code

exports.getAgentId = functions
  .region("asia-northeast1")
  .https.onCall((data, context) => {
    if (!context.auth.uid) {
      return;
    }
    // Write your code below!
    const didi908 = "agent_9001k6wp61fweksaf5kmtfh1w3fx";
    const didiTekno = "agent_0501k41rq85wedqbv85qxmkfvedv";
    const didivarian = "agent_1601k742wx65fgsrhw1m6mhm7aqf";
    const nextlivin = "agent_6601k71h0h79epdamfyg4avq4d3f";

    // Write your code above!
    return nextlivin;
  });
