const functions = require("firebase-functions");
const admin = require("firebase-admin");
const Razorpay = require("razorpay");
const crypto = require("crypto");
const express = require("express");
const bodyParser = require("body-parser");

admin.initializeApp();
const db = admin.firestore();

const razor = new Razorpay({
  key_id: functions.config().rzp.key,
  key_secret: functions.config().rzp.secret,
});

const app = express();

/* -------------------------------------------------- */
/* CREATE SELLER LINKED ACCOUNT (ROUTE) */
/* -------------------------------------------------- */

exports.createSellerAccount = functions.https.onCall(async (data, ctx) => {

  if (!ctx.auth) throw new functions.https.HttpsError("unauthenticated");

  const acc = await razor.accounts.create({
    email: data.email,
    contact: data.phone,
    type: "route",
    legal_business_name: data.name,
  });

  await db.collection("sellers").doc(ctx.auth.uid).update({
    razorpayAccountId: acc.id,
    kycStatus: "created"
  });

  return { accountId: acc.id };
});


/* -------------------------------------------------- */
/* CREATE SPLIT PAYMENT ORDER */
/* -------------------------------------------------- */

exports.createSplitOrder = functions.https.onCall(async (data, ctx) => {

  if (!ctx.auth) throw new functions.https.HttpsError("unauthenticated");

  const {
    orderId,
    amount,
    sellerAccountId
  } = data;

  const platformFee = Math.floor(amount * 0.10);
  const sellerAmount = amount - platformFee;

  const order = await razor.orders.create({
    amount: amount,
    currency: "INR",
    receipt: orderId,

    transfers: [
      {
        account: sellerAccountId,
        amount: sellerAmount,
        currency: "INR",
      }
    ]
  });

  await db.collection("orders").doc(orderId).update({
    razorOrderId: order.id,
    platformFee: platformFee / 100,
    sellerAmount: sellerAmount / 100,
    payoutStatus: "pending"
  });

  return order;
});


/* -------------------------------------------------- */
/* RAZORPAY WEBHOOK (VERIFY + UPDATE ORDER) */
/* -------------------------------------------------- */

app.post("/razorpay-webhook", bodyParser.raw({ type: "*/*" }), async (req, res) => {

  const secret = functions.config().rzp.webhook;

  const signature = req.headers["x-razorpay-signature"];

  const expected = crypto
    .createHmac("sha256", secret)
    .update(req.body)
    .digest("hex");

  if (signature !== expected) {
    console.log("Invalid signature");
    return res.status(400).send("Invalid");
  }

  const event = JSON.parse(req.body.toString());

  /* PAYMENT SUCCESS */
  if (event.event === "payment.captured") {

    const payment = event.payload.payment.entity;
    const receipt = payment.order_id;

    const snap = await db
      .collection("orders")
      .where("razorOrderId", "==", receipt)
      .limit(1)
      .get();

    if (!snap.empty) {
      await snap.docs[0].ref.update({
        paymentStatus: "paid",
        payoutStatus: "processing",
        razorpayPaymentId: payment.id
      });
    }
  }

  /* TRANSFER SUCCESS */
  if (event.event === "transfer.processed") {
    const transfer = event.payload.transfer.entity;

    await db.collection("transfers")
      .doc(transfer.id)
      .set(transfer);

    // you can also update order payoutStatus = transferred
  }

  res.json({ ok: true });
});

exports.api = functions.https.onRequest(app);










// /**
//  * Import function triggers from their respective submodules:
//  *
//  * const {onCall} = require("firebase-functions/v2/https");
//  * const {onDocumentWritten} = require("firebase-functions/v2/firestore");
//  *
//  * See a full list of supported triggers at https://firebase.google.com/docs/functions
//  */

// const {setGlobalOptions} = require("firebase-functions");
// const {onRequest} = require("firebase-functions/https");
// const logger = require("firebase-functions/logger");

// // For cost control, you can set the maximum number of containers that can be
// // running at the same time. This helps mitigate the impact of unexpected
// // traffic spikes by instead downgrading performance. This limit is a
// // per-function limit. You can override the limit for each function using the
// // `maxInstances` option in the function's options, e.g.
// // `onRequest({ maxInstances: 5 }, (req, res) => { ... })`.
// // NOTE: setGlobalOptions does not apply to functions using the v1 API. V1
// // functions should each use functions.runWith({ maxInstances: 10 }) instead.
// // In the v1 API, each function can only serve one request per container, so
// // this will be the maximum concurrent request count.
// setGlobalOptions({ maxInstances: 10 });

// // Create and deploy your first functions
// // https://firebase.google.com/docs/functions/get-started

// // exports.helloWorld = onRequest((request, response) => {
// //   logger.info("Hello logs!", {structuredData: true});
// //   response.send("Hello from Firebase!");
// // });
