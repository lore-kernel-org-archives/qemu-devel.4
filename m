Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8542606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=Gl7sDCGV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgJZm-0005xf-CW; Wed, 23 Dec 2026 05:28:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xgJZk-0005xG-MX
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:28:04 -0500
Received: from msg-1.mailo.com ([213.182.54.11] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xgJZi-0004bZ-Hp
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:28:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798021680; bh=AzpqDxmVvusFFfjzzB5gzYJYmtGRWwQcrHnpTyBy4/8=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=Gl7sDCGVYTAbgz0Mz9kqBn+rDrAgghPG0Lk/dt+uBExU/7tdukodM5P6fpCNXhqad
 CMOZAm6NP1bCCh0PgNG21iMz5wLAuG771WF/1JYemExWyXBKLTFt47NbavZyqud3A3
 er9IGNwqhffbf3AxpVgzhk03Qvw0wiF7cWuiS5nA=
Received: by be1-5.in.mailobj.net [192.168.91.15] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Wed, 23 Dec 2026 11:28:00 +0100 (CET)
X-EA-Auth: zDM833qs4AbYEivmx599K6uV8RLnxhqUAruvQpvuVLKIWBS19MhfXCP6HGtIhu+md3NoIY3AD8aFAR/q8f8ehWdkPzKhTOUF
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v2 5/7] tests/bench: Add tb-hash-bench
Date: Wed, 23 Dec 2026 11:27:38 +0100
Message-ID: <20261223102740.80448-6-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261223102740.80448-1-philmd@mailo.com>
References: <20261223102740.80448-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.11; envelope-from=philmd@mailo.com;
 helo=mailo.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

Measure latency, throughput, bucket distribution and avalanche
effect of the tb_hash_func() variants.

Baseline on an Apple M1 Pro (median):

  latency 12.3 ns,
  throughput 2.9 ns,
  worst input bit flips 15.94 of 32 output bits.

AI-used-for: tests
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 MAINTAINERS                 |   1 +
 tests/bench/tb-hash-bench.c | 180 ++++++++++++++++++++++++++++++++++++
 tests/bench/meson.build     |   5 +
 3 files changed, 186 insertions(+)
 create mode 100644 tests/bench/tb-hash-bench.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 0215b232c581..48f8535bd8ec 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -190,6 +190,7 @@ F: host/include/*/host/cpuinfo.h
 F: util/cpuinfo-*.c
 F: include/tcg/
 F: tests/decode/
+F: tests/bench/tb-hash-bench.c
 
 FPU emulation
 M: Aurelien Jarno <aurelien@aurel32.net>
diff --git a/tests/bench/tb-hash-bench.c b/tests/bench/tb-hash-bench.c
new file mode 100644
index 000000000000..5084604baa13
--- /dev/null
+++ b/tests/bench/tb-hash-bench.c
@@ -0,0 +1,180 @@
+/*
+ * Compare the variants of tb_hash_func().
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#include "qemu/osdep.h"
+#include "qemu/atomic.h"
+#include "qemu/host-utils.h"
+#include "qemu/timer.h"
+#include "../../accel/tcg/tb-hash-func.h"
+
+#define N      30000000ull
+#define ROUNDS 9
+#define SAMPLES 20000
+#define BITS   15
+#define MASK   ((1u << BITS) - 1)
+
+typedef uint32_t (*hash_fn)(uint64_t, uint64_t, uint64_t, uint64_t, uint32_t);
+
+static uint32_t sink;
+
+/*
+ * Not static, and read atomically, so that the compiler cannot compute
+ * parts of the hash outside the loops.
+ */
+uint64_t bench_flags = 0x12345678abcdull;
+uint64_t bench_flags2 = 7;
+
+static QEMU_ALWAYS_INLINE void measure(hash_fn fn, double *lat, double *thr)
+{
+    uint32_t h = 0, x = 0;
+    int64_t t = get_clock();
+
+    /* each result feeds the next input: latency bound */
+    for (uint64_t i = 0; i < N; i++) {
+        h = fn(i << 12, 0x80000000 + h, qatomic_read(&bench_flags),
+               qatomic_read(&bench_flags2), i & 3);
+    }
+    *lat = (get_clock() - t) / (double)N;
+
+    /* independent inputs: throughput bound */
+    t = get_clock();
+    for (uint64_t i = 0; i < N; i++) {
+        x ^= fn(i << 12, 0x80000000 + i * 4, qatomic_read(&bench_flags),
+               qatomic_read(&bench_flags2), i & 3);
+    }
+    *thr = (get_clock() - t) / (double)N;
+    sink += h + x;
+}
+
+/*
+ * Each variant gets its own wrapper, so that measure() is inlined with
+ * a constant hash function, like the real callers of tb_hash_func().
+ */
+#define VARIANT(n, f) \
+    static void measure_##n(double *lat, double *thr) \
+    { \
+        measure(f, lat, thr); \
+    }
+VARIANT(xxhash, tb_hash_func_xxhash)
+
+static const struct {
+    const char *name;
+    hash_fn fn;
+    void (*measure)(double *lat, double *thr);
+} variants[] = {
+    { "xxhash", tb_hash_func_xxhash, measure_xxhash },
+};
+
+static int cmp_double(const void *a, const void *b)
+{
+    double x = *(const double *)a, y = *(const double *)b;
+
+    return (x > y) - (x < y);
+}
+
+/*
+ * Run the variants interleaved, so that clock drift hits all of them
+ * alike, and report the min and median of each.
+ */
+static void bench_all(void)
+{
+    double lat[ARRAY_SIZE(variants)][ROUNDS];
+    double thr[ARRAY_SIZE(variants)][ROUNDS];
+
+    for (int r = -1; r < ROUNDS; r++) { /* round -1 is a warm-up */
+        for (int v = 0; v < ARRAY_SIZE(variants); v++) {
+            double l, t;
+
+            variants[v].measure(&l, &t);
+            if (r >= 0) {
+                lat[v][r] = l;
+                thr[v][r] = t;
+            }
+        }
+    }
+    for (int v = 0; v < ARRAY_SIZE(variants); v++) {
+        qsort(lat[v], ROUNDS, sizeof(double), cmp_double);
+        qsort(thr[v], ROUNDS, sizeof(double), cmp_double);
+        printf("%-8s latency min %.2f med %.2f ns, "
+               "throughput min %.2f med %.2f ns\n", variants[v].name,
+               lat[v][0], lat[v][ROUNDS / 2], thr[v][0], thr[v][ROUNDS / 2]);
+    }
+}
+
+static void distribution(const char *name, hash_fn fn)
+{
+    uint32_t *cnt = g_new0(uint32_t, MASK + 1);
+    unsigned n = 0, max = 0;
+    double chi = 0, e;
+
+    for (uint64_t pg = 0; pg < 2048; pg++) {
+        for (uint64_t o = 0; o < 4096; o += 64) {
+            for (int cf = 0; cf < 2; cf++) {
+                uint64_t fl = (pg & 1) ? 0x8000000000000000ull : 0x1234;
+
+                cnt[fn(0x40000000 + pg * 4096 + o,
+                       0xffffffff80000000ull + pg * 4096 + o,
+                       fl, pg & 3, cf) & MASK]++;
+                n++;
+            }
+        }
+    }
+    e = (double)n / (MASK + 1);
+    for (unsigned i = 0; i <= MASK; i++) {
+        chi += (cnt[i] - e) * (cnt[i] - e) / e;
+        max = MAX(max, cnt[i]);
+    }
+    printf("%-8s %u inputs, %u buckets: chi2/dof %.3f, max chain %u\n",
+           name, n, MASK + 1, chi / MASK, max);
+    g_free(cnt);
+}
+
+/*
+ * Flip each of the 288 input bits and count the output bits that change,
+ * 16 being ideal.  A worst case near 0 means an input bit is ignored.
+ */
+static void avalanche(const char *name, hash_fn fn)
+{
+    GRand *rand = g_rand_new_with_seed(1);
+    double sum = 0, worst = 32;
+    int worst_bit = 0;
+
+    for (int bit = 0; bit < 288; bit++) {
+        uint64_t flips = 0;
+        double mean;
+
+        for (int i = 0; i < SAMPLES; i++) {
+            uint64_t in[5];
+            uint32_t h;
+
+            for (int j = 0; j < ARRAY_SIZE(in); j++) {
+                in[j] = (uint64_t)g_rand_int(rand) << 32 | g_rand_int(rand);
+            }
+            h = fn(in[0], in[1], in[2], in[3], in[4]);
+            in[bit / 64] ^= 1ull << (bit % 64);
+            h ^= fn(in[0], in[1], in[2], in[3], in[4]);
+            flips += ctpop32(h);
+        }
+        mean = (double)flips / SAMPLES;
+        sum += mean;
+        if (mean < worst) {
+            worst = mean;
+            worst_bit = bit;
+        }
+    }
+    printf("%-8s avalanche mean %.2f, worst %.2f (input bit %d)\n",
+           name, sum / 288, worst, worst_bit);
+    g_rand_free(rand);
+}
+
+int main(void)
+{
+    bench_all();
+    for (int i = 0; i < ARRAY_SIZE(variants); i++) {
+        distribution(variants[i].name, variants[i].fn);
+        avalanche(variants[i].name, variants[i].fn);
+    }
+    return sink == 1;
+}
diff --git a/tests/bench/meson.build b/tests/bench/meson.build
index 4cd7a2f6b526..10810d46e46a 100644
--- a/tests/bench/meson.build
+++ b/tests/bench/meson.build
@@ -17,6 +17,11 @@ executable('atomic64-bench',
            dependencies: [qemuutil],
            build_by_default: false)
 
+executable('tb-hash-bench',
+           sources: files('tb-hash-bench.c'),
+           dependencies: [qemuutil],
+           build_by_default: false)
+
 benchs = {}
 
 if have_block
-- 
2.55.0




