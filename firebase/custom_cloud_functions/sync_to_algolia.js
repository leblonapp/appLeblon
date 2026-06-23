const functions = require("firebase-functions");
const admin = require("firebase-admin");
// To avoid deployment errors, do not call admin.initializeApp() in your code
// Importação correta para o Firebase Functions v2
const { onDocumentWritten } = require("firebase-functions/v2/firestore");
const { setGlobalOptions } = require("firebase-functions/v2");

// Importação correta para Algolia v5
const { algoliasearch } = require("algoliasearch");

// Firebase Admin
const { initializeApp } = require("firebase-admin/app");

// Inicializa Firebase
initializeApp();

// Configuração de região
setGlobalOptions({ region: "us-central1" });

// Suas credenciais do Leblon App
const APP_ID = "E6EGNWE7PE";
const ADMIN_API_KEY = "037c88d88c58999f2d0b4ba382dcf97b";

const client = algoliasearch(APP_ID, ADMIN_API_KEY);

exports.syncToAlgolia = onDocumentWritten("users/{userId}", async (event) => {
  const snapshot = event.data;
  const objectID = event.params.userId;

  // Caso o documento tenha sido deletado no Firestore
  if (!snapshot.after.exists) {
    console.log(`Deletando usuário: ${objectID}`);

    return client.deleteObject({
      indexName: "users",
      objectID: objectID,
    });
  }

  // Caso tenha sido criado ou editado
  const data = snapshot.after.data();

  console.log(`Sincronizando usuário: ${objectID}`);

  return client.saveObject({
    indexName: "users",
    body: {
      objectID: objectID,
      ...data,
    },
  });
});
