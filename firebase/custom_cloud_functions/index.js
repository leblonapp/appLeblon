const admin = require("firebase-admin/app");
admin.initializeApp();

const syncToAlgolia = require("./sync_to_algolia.js");
exports.syncToAlgolia = syncToAlgolia.syncToAlgolia;
