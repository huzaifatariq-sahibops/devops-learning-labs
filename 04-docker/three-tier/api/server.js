const http = require("http");
const { MongoClient } = require("mongodb");

const port = Number(process.env.PORT || 5000);
const client = new MongoClient(process.env.MONGO_URL);
let visits;

function send(res, code, body) {
  res.writeHead(code, { "Content-Type": "application/json" });
  res.end(JSON.stringify(body));
}

const server = http.createServer(async (req, res) => {
  try {
    if (req.url === "/api/health") return send(res, 200, { status: "ok" });
    if (req.url === "/api/visits") {
      const doc = await visits.findOneAndUpdate(
        { _id: "counter" }, { $inc: { count: 1 } },
        { upsert: true, returnDocument: "after" }
      );
      return send(res, 200, { visits: doc.count });
    }
    send(res, 404, { error: "not found" });
  } catch (err) {
    console.error(err);
    send(res, 500, { error: "server error" });
  }
});

async function main() {
  await client.connect();
  visits = client.db("app").collection("visits");
  server.listen(port, () => console.log(`API listening on ${port}`));
}

process.on("SIGTERM", async () => {
  server.close();
  await client.close();
  process.exit(0);
});

main().catch((err) => { console.error(err); process.exit(1); });
