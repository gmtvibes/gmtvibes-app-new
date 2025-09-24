const functions = require('firebase-functions');
const admin = require('firebase-admin');
admin.initializeApp();
exports.getLevelInfo = functions.https.onCall(async (data) => {
  const points = data.points || 0;
  const cfg = { basePoints:100, multiplier:1.3 };
  let level = 1;
  let threshold = cfg.basePoints;
  while(points >= threshold){
    level++;
    threshold = Math.floor(cfg.basePoints*Math.pow(cfg.multiplier, level-1));
  }
  const prev = Math.floor(cfg.basePoints*Math.pow(cfg.multiplier, level-2));
  return { level, prevThreshold: prev, nextThreshold: threshold };
});
