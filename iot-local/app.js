"use strict";
// Dashboard​‌​​​‌‌​​‌‌​​​​‌​‌‌‌​​‌​​‌‌‌​‌​‌​‌‌‌​​​‌​​‌​​​​​​‌​​​​​‌​‌‌‌‌​‌​​‌‌​‌​​‌​‌‌‌‌​‌​​‌‌​​​​‌​‌‌​‌‌‌​​​‌​​​​​​‌​‌​​‌​​‌‌​‌​​‌​‌‌‌‌​​‌​‌‌​​​​‌​‌‌​‌‌‌​​‌‌‌​​‌‌​‌‌​​​​‌​​‌​​​​​​​‌‌​‌​‌​​‌‌​​​​​​‌‌​‌​​​​‌‌‌​​‌​​‌‌​​‌​​​‌‌​‌​‌​​‌‌​​​‌​​‌‌​​​​​​‌‌​‌​​​​‌‌​​‌‌: muat data pengukuran dan kontrol LED.
const tombol = document.querySelector('#muat');
const filter = document.querySelector('#perangkat');
const statusEl = document.querySelector('#status');
const jumlah = document.querySelector('#jumlah');
const tbody = document.querySelector('#baris');
async function muatData() {
tombol.disabled = true;
filter.disabled = true;
tbody.replaceChildren();
jumlah.textContent = '0';
statusEl.textContent = 'Memuat data...';
try {
const query = new URLSearchParams({perangkat: filter.value});
const response = await fetch(`api/data.php?${query}`, {
cache: 'no-store'
});
const hasil = await response.json();
if (!response.ok || !hasil.ok) {
throw new Error(hasil.message || 'Permintaan gagal');
}
if (!Array.isArray(hasil.data)) throw new Error('Format data salah');
for (const item of hasil.data) {
const tr = document.createElement('tr');
const nilai = [item.id, item.perangkat, item.suhu,
item.kelembapan, item.waktu];
for (const isi of nilai) {
const td = document.createElement('td');
td.textContent = String(isi);
tr.append(td);
}
tbody.append(tr);
}
jumlah.textContent = String(hasil.data.length);
statusEl.textContent = hasil.data.length
? 'Data berhasil dimuat.' : 'Data belum tersedia.';
} catch (error) {
statusEl.textContent = 'Gagal memuat data. Periksa API dan database.';
console.error(error);
} finally {
tombol.disabled = false;
filter.disabled = false;
}
}
tombol.addEventListener('click',muatData);
filter.addEventListener('change',muatData);
muatData();

const ledDevice = document.querySelector("#led-device");
const ledOn = document.querySelector("#led-on");
const ledOff = document.querySelector("#led-off");
const ledStatus = document.querySelector("#led-status");

async function readOrSetLed(desired) {
  const device = ledDevice.value;
  const query = new URLSearchParams({ aksi: "led", perangkat: device });
  const url = `api/data.php?${query}`;
  const options = { cache: "no-store" };

  if (desired !== undefined) {
    options.method = "POST";
    options.headers = { "X-LED-Request": "dashboard" };
    options.body = new URLSearchParams({ nyala: desired });
  }

  ledDevice.disabled = ledOn.disabled = ledOff.disabled = true;
  ledStatus.textContent = "Menghubungi server...";
  try {
    const response = await fetch(url, options);
    const state = (await response.text()).trim();
    if (!response.ok || !["0", "1"].includes(state)) {
      const type = response.headers.get("Content-Type") || "";
      const message = type.includes("application/json") ? JSON.parse(state).message : "";
      throw new Error(message || "HTTP " + response.status);
    }
    const label = state === "1" ? "ON" : "OFF";
    ledStatus.textContent = device + " | Perintah server: " + label;
  } catch (error) {
    ledStatus.textContent = "Status belum terverifikasi: " + error.message;
  } finally {
    ledDevice.disabled = ledOn.disabled = ledOff.disabled = false;
  }
}

ledDevice.addEventListener("change", () => readOrSetLed());
ledOn.addEventListener("click", () => readOrSetLed("1"));
ledOff.addEventListener("click", () => readOrSetLed("0"));
readOrSetLed();
