Kerjakan di repo C:/Users/Lenovo YOGA/Documents/Work/monorepo_stellar (cd ke sana untuk semua perintah git/npm). Jangan git pull atau checkout di checkout ini; cukup git fetch origin --prune, karena semua pengecekan branch memakai origin/<branch>.

Bahasa indonesia, tapi untuk feature name dan teknikal terms, use default name.
Bikin laporan harian dari GitLab pakai glab. Semua akses READ-ONLY: jangan push, komen, ubah label, atau checkout branch. Cukup git fetch.

## Setup
- Host: gitlab.att.id (export GITLAB_HOST=gitlab.att.id), project: hcga/monorepo_stellar (URL-encoded: hcga%2Fmonorepo_stellar), user: akhmad.
- Semua list pakai --paginate dan per_page=100.

## Rentang waktu
- Hitung pakai zona Asia/Jakarta (WIB, UTC+7).
- Hari ini Senin → START = Jumat lalu 00:00 WIB (mencakup Jumat, Sabtu, Minggu). Selain Senin → START = kemarin 00:00 WIB.
- API GitLab pakai UTC: 00:00 WIB = 17:00 UTC hari sebelumnya. Bandingkan semua timestamp dengan START versi UTC.

## Data yang diambil
1. Event saya: `glab api --paginate "events?after=<tanggal START dikurangi 1 hari>&per_page=100"` (parameter after bersifat eksklusif), lalu filter created_at >= START.
2. MR saya sejak START: `projects/:id/merge_requests?author_username=akhmad&state=all&updated_after=<START UTC>`. Klasifikasi pakai merged_at / created_at / closed_at >= START.
3. Untuk tiap MR saya yang masih open:
   - `merge_requests/:iid` → detailed_merge_status, head_pipeline.status, source_branch
   - `merge_requests/:iid/reviewers` → state tiap reviewer (unreviewed / reviewed / requested_changes / approved). Verdict terakhir = state reviewer yang paling baru berubah.
   - `merge_requests/:iid/approvals` → sudah approved atau belum
   - `merge_requests/:iid/discussions` → hitung thread yang resolvable dan belum resolved. Catat juga thread yang komentar terakhirnya dari akhmad dan belum dibalas reviewer.
   - `merge_requests/:iid/closes_issues` → issue yang terkait
4. Issue open yang di-assign ke saya: `projects/:id/issues?assignee_username=akhmad&state=opened`, ambil label workflow::*.
5. Issue workflow::ready tanpa assignee: `projects/:id/issues?labels=workflow::ready&assignee_id=None&state=opened`.
   - Buang yang parent: cek lewat GraphQL (workItems → widget HIERARCHY → hasChildren = true).
6. Blocked = punya label workflow::blocked, ATAU `issues/:iid/links` punya link_type is_blocked_by ke issue yang masih open.
7. Untuk tiap source_branch MR open (jalankan `git fetch origin --prune` dulu):
   - Ketinggalan: `git rev-list --count origin/<branch>..origin/main`
   - Conflict: `git merge-tree --write-tree --quiet origin/main origin/<branch>` (exit 1 = conflict). Cocokkan juga dengan detailed_merge_status.
   - Migrasi: `npm run check:migration-numbers -- --head origin/<branch>`, catat lolos/gagal beserta alasan singkatnya.

## Cara mengelompokkan
- Kelompokkan per FITUR, bukan per MR. Satu fitur bisa terdiri dari beberapa MR atau issue; gabungkan lewat closes_issues, issue terkait, atau epic yang sama.
- Nama fitur diambil dari judul atau deskripsi issue/epic, lalu ditulis ulang supaya dimengerti orang non-engineer. Tambahkan penjelasan singkat kalau namanya masih teknis.
- MR tanpa issue → pakai judul MR yang disederhanakan.
- Jangan mengarang tujuan atau isi fitur yang tidak tertulis di GitLab.

## Isi tiap bagian
- Udah kelar: MR yang merged sejak START, plus issue yang ditutup sejak START.
- Masih diberesin: MR open dan issue yang di-assign ke saya dengan workflow::in-progress / review (atau sejenisnya). Tulis apa yang kurang, ambil dari data: pipeline gagal, menunggu review, ada N thread belum resolved, conflict, ketinggalan N commit, cek migrasi gagal.
- Mau dikerjain: issue yang di-assign ke saya dan belum dimulai, lalu issue workflow::ready tanpa assignee dengan tanda "(belum ada yang pegang)". Jangan masukkan yang blocked atau parent.
  - Urutan: label priority::* (tertinggi dulu), lalu due date terdekat, lalu iid terkecil.

## Format output
Keluarkan HANYA laporan di bawah ini: tanpa penjelasan proses, tanpa tabel, siap paste. Bahasa Indonesia santai dan singkat, maksimal 1 baris per poin. Kalau suatu bagian kosong, tulis "- belum ada".

**Udah kelar**
- **<Fitur>**: <apa yang selesai>

**Masih diberesin**
- **<Fitur>**: <apa yang kurang> (#issue)

**Mau dikerjain**
- **<Fitur>**: <apa> (#issue)

**Catatan**
- Satu baris per kejanggalan. Contohnya: label workflow tidak sesuai kondisi (misalnya masih ready padahal MR sudah ada, atau ada 2 label workflow), MR conflict, cek migrasi gagal, reviewer belum merespons review request atau thread, pipeline gagal di MR yang sudah approved.
- Bagian Catatan dihilangkan kalau tidak ada kejanggalan.
