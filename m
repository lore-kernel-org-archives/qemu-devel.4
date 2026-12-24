Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA50606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:50:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wVfhfdS6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgfSV-0008R5-GJ; Thu, 24 Dec 2026 04:50:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xgfSS-0008Pn-Ty
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 04:50:00 -0500
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xgfSQ-000262-RU
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 04:50:00 -0500
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f712c0186cso16978335ad.3
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 01:49:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798105797; x=1798710597; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7BGJ4a6a7F4jHCGF+opAFnb698UkXqcHGJANvVL7OeA=;
 b=wVfhfdS6dvTuQMq95YuK2sZ9t49UQQ/zWFEZ5nh4v6EQI6IRQ+EyG6CTLDEcmd9oW+
 2DREVaxJ+GIoblaAWLRseli7is7KVTXRTyzJ/63QQU6D9JZJuvc3Fq1pvlqpYVhz0WMv
 GX8AB4ysrA5KOW8dLfeXV0M4r+/25jZ3U0Gte/q/OXxYU3/6MXv/ZK/u8r+DP0+AcgmR
 kvtishJgUxLv738iZDHNQ1yiKofLP4vL0aKCk0lX51PMHndAZhvJzfpb7E02va4j5gU2
 DA/m1127Yr7JCIazWSSbqQ9G8/xz0p/VDKDW0nIIA3//Rs5XZwlW0MPe8pAAzvPchXQ7
 4meg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798105797; x=1798710597;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7BGJ4a6a7F4jHCGF+opAFnb698UkXqcHGJANvVL7OeA=;
 b=Oe8Q/H3Qhya77EP8M+kRt+4NyijqdG6tETgkhXGw+vIVU+zyIVWGGG64YkqofKHuuh
 2PjsWOM3bqR6n7MrBLEM8wYvINVGrsMFbOkLmfpz1mV5UeyARs9x2+IW0f3iyCsf7awo
 vG2kFDJ/8bdyNYbLZGeLDY+U3YThJAjonMDQflt9ueCfj0KiEVnx0ozpqsAoONZYyyVK
 Kk6B/A43wrafpetLYSQ5LvUH0WZjghm/t6dnF92VsStxYIPe2hD5WaWC5bV+kYcYoYhn
 IIwrq0pTwl+uSI7Q01yysEW2+BVKBFbP4rPXZHhQuaDJ8Bzl+KNBQGO4g+7SZqw9C92x
 2BUA==
X-Gm-Message-State: AB4q+uG9Co1jF78m5Y/657itngoPU5Zuec1UpTZWQaPmO8Js2zVBrLwW
 WPW5khwXBCEJ/lHZJlNhxdlC4eP09QMvnDkqv/ycVYXWX08EvVg1xUzo
X-Gm-Gg: AZFdTZf+ogKfRroW62pAzovq+HAy3V1TqCsaJcDYIjMcl6NVYKynOg6dV096GsZ87we
 hfu0q31SpG+2MHzuq3uPdK4ChRMHW7ynQeg98V+iSGwHdx8Vc/Z26WkqjT42Su/TuoOxENvd902
 nc9BrWF6Gm6UCdma7PtFQxIxNdFnTy4ronsrWXiGNqI3McNcizIuUGJuECL07jQYT1K3lMNfAk5
 FaWu3lsKSnwyskC3MH6s5PSbew1Go1QIhryRHfCSpkz3P33iqLMajp/wFr7R6WUrhV8f/xEeR5A
 2oj+S+uT99Elo/GI277Mt4+Wm8vgBAk3T4LpsRlbyo+9Dt+vEhRiixztGfifLGLBks7jsWMv1iI
 CDJwOYfQBJtuyCw8p7TrfRCgUO8E166c9Hluu0bNY00VAQ5BHlkPai4MY9N97RLP2nXJTHJulE5
 Mz8nYyenr1aKI80xQ0V9mcxj3YoxMY2eG1xSscu4vrB4sgoCgGXe6eriFRZt77impsfCCZA7FIu
 dmiJV4E/SNOTz7tHZxUdJ0BxjyNdmu5hRVqFGa71VxdAHil7GwKsVpuU5Z4+mdrhJ+wIqstSyDa
 KfKudCoz6X2+pn0MPyWHJ/BONGYuEBRh0aSMgsZpBZfbg0z4Fw==
X-Received: by 2002:a17:903:41d2:b0:2e6:1828:59fa with SMTP id
 d9443c01a7336-2f77228e380mr73409525ad.18.1798105797271; 
 Thu, 24 Dec 2026 01:49:57 -0800 (PST)
Received: from [127.0.1.1] ([183.6.125.102]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a1a0120sm113122085ad.2.2026.12.24.01.49.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 01:49:56 -0800 (PST)
From: WX Chen <wxchen0913@gmail.com>
Date: Thu, 24 Dec 2026 17:49:28 +0800
Subject: [PATCH v2 4/5] tests/tcg/riscv64: test Ztso with FP and
 whole-register RVV accesses
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-fix-riscv-memory-ordering-20261211-v2-4-f0d2318dd7fa@gmail.com>
References: <20261224-fix-riscv-memory-ordering-20261211-v2-0-f0d2318dd7fa@gmail.com>
In-Reply-To: <20261224-fix-riscv-memory-ordering-20261211-v2-0-f0d2318dd7fa@gmail.com>
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, 
 Tao Tang <tangtao1634@phytium.com.cn>, qemu-riscv@nongnu.org, 
 WX Chen <wxchen0913@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798105776; l=8788;
 i=wxchen0913@gmail.com; s=20260725; h=from:subject:message-id;
 bh=g8Bfyh7WfbagtnNp/locUBIJhl8w/RK7//EOCxcEFZo=;
 b=CqLMgUPLRjmuUTmYz9GmwfJSRdTLGJIyihBJvFO9GeK7y9uXOFelI1rXxWRlDcbXy61/ztXVK
 dsNKFYzTdZwD0N2006go5JFt6r8AMWikbnbDvu33a2MbwLNlmPh2JhJ
X-Developer-Key: i=wxchen0913@gmail.com; a=ed25519;
 pk=FX63IRxmtz1BCNzHxOOWDPTo8L/D0YUxlIKc1WKi7wo=
Received-SPF: pass client-ip=2607:f8b0:4864:20::62c;
 envelope-from=wxchen0913@gmail.com; helo=mail-pl1-x62c.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a test for Ztso memory ordering, which requires R->R, R->W
and W->W ordering.

MP(Message Passing) litmus for W->W and R->R.
LB(Load Buffering) litmus for R->W.

Run this test on RK3576, Aarch64 Linux 6.1.118, 200000 iterations.
Here's the result:
MP:
        Before fix          After fix
FP      98502 (49.251%)     0 (0%)
RVV     87566 (43.783%)     0 (0%)

No forbidden outcomes were observed in the LB test, even after
increasing the number of iterations to 20000000.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
AI-used-for: tests
Signed-off-by: WX Chen <wxchen0913@gmail.com>
---
 tests/tcg/riscv64/meson.build |  20 ++++
 tests/tcg/riscv64/test-ztso.c | 216 ++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 236 insertions(+)

diff --git a/tests/tcg/riscv64/meson.build b/tests/tcg/riscv64/meson.build
index 68157aceec500b8c76c768c9b3f8eadde3049835..0eae651d7b91472c323aecfee3faa58a8e28810e 100644
--- a/tests/tcg/riscv64/meson.build
+++ b/tests/tcg/riscv64/meson.build
@@ -19,6 +19,23 @@ tests += {
   },
 }
 
+tests += {
+  'test-ztso.c': {
+    'exe_name': 'test-ztso-fp',
+    'cflags': ['-pthread', '-DTEST_FP'],
+    'qemu_args': ['-cpu', 'rv64,ztso=true'],
+  },
+}
+
+tests += {
+  'test-ztso.c': {
+    'exe_name': 'test-ztso-vec',
+    'cflags': ['-pthread', '-DTEST_VECTOR'],
+    'cc_feat': 'v',
+    'qemu_args': ['-cpu', 'rv64,ztso=true,v=true,vlen=128'],
+  },
+}
+
 if 'qemu-riscv64' in emulators
   tcg_tests += {
     'riscv64-linux-user': {
@@ -28,6 +45,9 @@ if 'qemu-riscv64' in emulators
       'folder': 'riscv64',
       'gdb_arch': 'riscv64',
       'qemu': emulators['qemu-riscv64'],
+      'cc_feat_cflags': {
+        'v': ['-march=rv64gcv'],
+      },
       'tests': tests,
     }
   }
diff --git a/tests/tcg/riscv64/test-ztso.c b/tests/tcg/riscv64/test-ztso.c
new file mode 100644
index 0000000000000000000000000000000000000000..3ce05a73e65cedc29597ece9b0c88ded9d021118
--- /dev/null
+++ b/tests/tcg/riscv64/test-ztso.c
@@ -0,0 +1,216 @@
+/*
+ * Ztso ordering with floating-point or vector memory accesses.
+ * Ztso provides default memory ordering of R->R, R->W and W->W.
+ * Message passing (MP) exercises W->W and R->R.
+ * Load buffering (LB) exercises R->W.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include <stdio.h>
+#include <assert.h>
+#include <stdint.h>
+#include <pthread.h>
+#include <sched.h>
+
+#if defined(TEST_FP) == defined(TEST_VECTOR)
+#error "Define exactly one of TEST_FP or TEST_VECTOR"
+#endif
+
+#define ROUNDS 200000
+
+/*
+ * Keep the locations on separate cache lines. Whole-register accesses
+ * transfer 16 bytes at VLEN=128, but only the first word is observed.
+ */
+static _Alignas(128) uint32_t data[4];
+static _Alignas(128) uint32_t flag[4];
+
+/* Two peers are cache line aligned. */
+static struct {
+    _Alignas(128) unsigned int seq;
+    uint32_t value;
+} peer[2];
+
+static unsigned int mp_failures, lb_failures;
+
+/*
+ * Two threads wait for each other before starting a test and before
+ * reset flag & data.
+ *
+ * thread_id: current thread id.
+ * seq: current thread token, which another thread is waiting for.
+ */
+static void sync_peer(unsigned int thread_id, unsigned int seq)
+{
+    unsigned int spins = 0;
+
+    __atomic_store_n(&peer[thread_id].seq, seq, __ATOMIC_RELEASE);
+    while (__atomic_load_n(&peer[1 - thread_id].seq, __ATOMIC_ACQUIRE) < seq) {
+        /* Let the peer run if both threads share a CPU. */
+        if (++spins == 256) {
+            sched_yield();
+            spins = 0;
+        }
+    }
+}
+
+/*
+ * Delay the first memory access without changing its address.
+ * This increases the likelihood of observing a memory ordering
+ * violation if the required ordering is not enforced.
+ */
+static const volatile uintptr_t factor = 1;
+#define DELAY_ADDR ".rept 8\n\t"                    \
+                   "mul %[addr], %[addr], %[k]\n\t" \
+                   ".endr\n\t"
+
+static void mp_write(void)
+{
+    uint32_t *addr = data;
+
+#ifdef TEST_VECTOR
+    asm volatile("vsetivli zero, 4, e32, m1, ta, ma\n\t"
+                 "vmv.v.i v8, 1\n\t"
+                 DELAY_ADDR
+                 "sw %[one], 0(%[addr])\n\t"
+                 "vs1r.v v8, (%[flag])"
+                 : [addr] "+&r" (addr)
+                 : [k] "r" (factor), [one] "r" (1), [flag] "r" (flag)
+                 : "v8", "memory");
+#elif defined(TEST_FP)
+    asm volatile("fmv.w.x ft0, %[one]\n\t"
+                 DELAY_ADDR
+                 "sw %[one], 0(%[addr])\n\t"
+                 "fsw ft0, 0(%[flag])"
+                 : [addr] "+&r" (addr)
+                 : [k] "r" (factor), [one] "r" (1), [flag] "r" (flag)
+                 : "ft0", "memory");
+#endif
+}
+
+static void mp_read(void)
+{
+    uint32_t *addr = flag;
+    uint32_t seen_flag, seen_data;
+
+#ifdef TEST_VECTOR
+    asm volatile("vsetivli zero, 4, e32, m1, ta, ma\n\t"
+                 DELAY_ADDR
+                 "vl1re32.v v8, (%[addr])\n\t"
+                 "lw %[data], 0(%[data_addr])\n\t"
+                 "vmv.x.s %[flag], v8"
+                 : [addr] "+&r" (addr), [flag] "=r" (seen_flag),
+                   [data] "=r" (seen_data)
+                 : [k] "r" (factor), [data_addr] "r" (data)
+                 : "v8", "memory");
+#elif defined(TEST_FP)
+    asm volatile(DELAY_ADDR
+                 "flw ft0, 0(%[addr])\n\t"
+                 "lw %[data], 0(%[data_addr])\n\t"
+                 "fmv.x.w %[flag], ft0"
+                 : [addr] "+&r" (addr), [flag] "=r" (seen_flag),
+                   [data] "=r" (seen_data)
+                 : [k] "r" (factor), [data_addr] "r" (data)
+                 : "ft0", "memory");
+#endif
+
+    if (seen_flag == 1 && seen_data == 0) {
+        mp_failures++;
+    }
+}
+
+/*
+ * LB: each thread reads one location and writes 1 to the other.
+ */
+static uint32_t lb_access(const uint32_t *src, uint32_t *dst)
+{
+    uint32_t value;
+
+#ifdef TEST_VECTOR
+    asm volatile("vsetivli zero, 4, e32, m1, ta, ma\n\t"
+                 "vmv.v.i v9, 1\n\t"
+                 DELAY_ADDR
+                 "vl1re32.v v8, (%[addr])\n\t"
+                 "vs1r.v v9, (%[dst])\n\t"
+                 "vmv.x.s %[value], v8"
+                 : [addr] "+&r" (src), [value] "=r" (value)
+                 : [k] "r" (factor), [dst] "r" (dst)
+                 : "v8", "v9", "memory");
+#elif defined(TEST_FP)
+    asm volatile("fmv.w.x ft1, %[one]\n\t"
+                 DELAY_ADDR
+                 "flw ft0, 0(%[addr])\n\t"
+                 "fsw ft1, 0(%[dst])\n\t"
+                 "fmv.x.w %[value], ft0"
+                 : [addr] "+&r" (src), [value] "=r" (value)
+                 : [k] "r" (factor), [dst] "r" (dst), [one] "r" (1)
+                 : "ft0", "ft1", "memory");
+#endif
+    return value;
+}
+
+static void *worker(void *arg)
+{
+    unsigned int id = (uintptr_t)arg;
+    unsigned int seq = 0;
+    uint32_t *src = id ? flag : data;
+    uint32_t *dst = id ? data : flag;
+
+    for (int round = 0; round < ROUNDS; round++) {
+        /* Let the reader own the data line and the writer own the flag. */
+        *dst = 0;
+        sync_peer(id, ++seq);
+        if (id) {
+            mp_read();
+        } else {
+            mp_write();
+        }
+        sync_peer(id, ++seq);
+    }
+
+    for (int round = 0; round < ROUNDS; round++) {
+        *dst = 0;
+        sync_peer(id, ++seq);
+        peer[id].value = lb_access(src, dst);
+        sync_peer(id, ++seq);
+
+        /* Under Ztso at least one load must see the initial zero. */
+        if (!id && peer[0].value == 1 && peer[1].value == 1) {
+            lb_failures++;
+        }
+    }
+    return NULL;
+}
+
+int main(void)
+{
+    pthread_t thread;
+    int ret;
+
+#ifdef TEST_VECTOR
+    uintptr_t vlenb;
+
+    asm volatile("csrr %0, vlenb" : "=r" (vlenb));
+    if (vlenb != sizeof(flag)) {
+        fprintf(stderr, "Ztso vector test requires VLEN=128\n");
+        return 1;
+    }
+#endif
+
+    ret = pthread_create(&thread, NULL, worker, (void *)1);
+    assert(ret == 0);
+    worker(NULL);
+    ret = pthread_join(thread, NULL);
+    assert(ret == 0);
+
+    if (mp_failures) {
+        fprintf(stderr, "Ztso MP: flag=1, data=0 in %u of %d samples\n",
+                mp_failures, ROUNDS);
+    }
+    if (lb_failures) {
+        fprintf(stderr, "Ztso LB: r1=1, r2=1 in %u of %d samples\n",
+                lb_failures, ROUNDS);
+    }
+    return mp_failures || lb_failures;
+}

-- 
2.48.1


