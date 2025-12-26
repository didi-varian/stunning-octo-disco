const admin = require("firebase-admin/app");
admin.initializeApp();

const updateProfile = require("./update_profile.js");
exports.updateProfile = updateProfile.updateProfile;
const getElevenlabApi = require("./get_elevenlab_api.js");
exports.getElevenlabApi = getElevenlabApi.getElevenlabApi;
const getAgentId = require("./get_agent_id.js");
exports.getAgentId = getAgentId.getAgentId;
