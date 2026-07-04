#!/usr/bin/env node
/**
 * run.js — Load count.wasm and print 1..10
 *
 * Usage: node run.js
 *        ./run.js    (if +x)
 */

const fs = require("fs");
const path = require("path");

(async () => {
  const wasmPath = path.join(__dirname, "count.wasm");
  const bytes = fs.readFileSync(wasmPath);

  const { instance } = await WebAssembly.instantiate(bytes, {});
  const { count, get, memory } = instance.exports;

  // Run the count — writes 1..10 into linear memory
  count();

  // Read results back via the exported get() function
  const numbers = [];
  for (let i = 0; i < 10; i++) {
    numbers.push(get(i));
  }

  // Print
  console.log("Counting from 1 to 10:\n");
  console.log(numbers.join(" → "));

  // Also read raw memory to verify
  const buf = new Uint32Array(memory.buffer, 0, 10);
  console.log("\nFrom linear memory:", Array.from(buf).join(" "));
})();
