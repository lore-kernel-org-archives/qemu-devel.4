Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A35F5606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z9qP7Spi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgfSY-0008U0-Qv; Thu, 24 Dec 2026 04:50:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xgfSW-0008RC-4n
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 04:50:04 -0500
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xgfST-0002Nb-W6
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 04:50:03 -0500
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-2f72cbf9d45so20029645ad.0
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 01:50:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798105801; x=1798710601; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LnYArzSUs7y+ZElPh9uddYhVyc6MYrcA/RZWKoN6tDw=;
 b=Z9qP7Spi8ZEcLnvIYsBOszN9IBorJjRccyAeHS0A+YpSGl9i/U2wN5JQotFqz7QCYQ
 JhPZa3DDzJIho9L5AxczsVM801YP+90ViCCvXf56/np2/G9EeHR6lLyzA90+klIPSOwm
 8DevhsSK8xkoJNvsoICUa9vdbW6ZF0IsqEBlIUWgrHGBsLRa24lD8+gZmLfVBJnGt7/Y
 Q6bbU6zmg55UP9GLq3uJXxsU/UBNjEtJuu+AgJr+qBGVM9xvFw/E4SggUlMyphqR31VK
 OYGjzDnMA7WLkkX+L2mAWzWCrUOpbkWwKqQC71C1R6b/SVOCs7YCx99fW+Qp7D823Mks
 xauA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798105801; x=1798710601;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LnYArzSUs7y+ZElPh9uddYhVyc6MYrcA/RZWKoN6tDw=;
 b=fjD/xnnThb33EGwI2jCMjcAq2j7FMBYGqlumhZVQCYeqm7bXV3y2fYKXNqzFKjD/dG
 4KkhXA0smtWPr6xpZluKo+CR7vL4Bu1XtBc9ZwxEhUbxuYNb9WSxJuYZlA6xUL2ZN+ns
 q4zo0eV4Ic8gvGiQidAG1AUyUpt5+EVUYjCgLtoUg2n4IF8Xt7vtpHM3QHKDDtluVapV
 iMAs//dBld3K96sledRkYFm/1zG0wNB8HwQr8sFyIA8tyMCm9xVz2qZGDWc/igeuuR6X
 pUA5tDSe0kYHiRcedukpj255zN2xOTja5v6XxXcl9udFhTZkmhr+5XUrzBAsC/nm1KHi
 IibA==
X-Gm-Message-State: AB4q+uFmhEVsOPAgWFfizq5PswKgedPktR9W2ClKcMaJ9pQi1UxKqnBO
 b1Tyn8KZ+28ogZngo75RvbipWz5biicM3LvRb7+w3HyaxowPWJB2s6iV
X-Gm-Gg: AZFdTZf9bVUmToJosBfNWE1UH8WoWtBZiSR2Mj2gEg+TT9yjeL6UJ/1iV1YXm2O7Lqq
 Hv65IgPKZ8Cwd+Tg3LKhlJzFfjk3d5osCLj3/f+TorgXIw6Fy21OOpUJIrBZWsTJWO4mkbgc8mW
 SjWpGHcXBxmV4V/6kxbij6WUJFnlABw/SKvL9CvyRZSHbjI9Im+r5mGKGVCzm6ozQd9ddslK38h
 Q/hmlzq+ElS7Vj4I1crpwv6szoC9uW1+D+jz2UoWfrF6r6eAcUYj5+RwB7H01IbmEKdDP+EsIdi
 Z4BZDGP3wnwfs7ms9U6Ykv2DApFHw3sdRb+Y98aBEWDkFEWNmVcEd+fluv9S/4LmoatOVYtMzCF
 5f9Cy2qUq/wl6l2CRl+33rUa/IslsBdHr69z2arqne6RJqJv+/PIB//3S6V8ghRxLDdQXAOaPm0
 n/+TIePBfi8ZhvzF0lNkhwpDyR5XyOLhfDuqub+29fMREKOF8/aRv9b6peSlQqsE+/nOthTSYrf
 /JpMACGkMe6sgajESx9WIBYa8rGRUsXt564rZi/A/58fdXCrPnzbZ34pbT5QzB1Aod7ix0PmL9b
 LLA2xL+feLiVmiw9zpIMPGFMPXZ4nelTVJ3ZGHgjeeQQyRWiQA==
X-Received: by 2002:a17:902:e74f:b0:2f7:34a0:8e86 with SMTP id
 d9443c01a7336-2f772267ee7mr67946605ad.66.1798105800596; 
 Thu, 24 Dec 2026 01:50:00 -0800 (PST)
Received: from [127.0.1.1] ([183.6.125.102]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a1a0120sm113122085ad.2.2026.12.24.01.49.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 01:50:00 -0800 (PST)
From: WX Chen <wxchen0913@gmail.com>
Date: Thu, 24 Dec 2026 17:49:29 +0800
Subject: [PATCH v2 5/5] tests/tcg/riscv64: test Zalasr load release
 ordering
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-fix-riscv-memory-ordering-20261211-v2-5-f0d2318dd7fa@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798105776; l=5689;
 i=wxchen0913@gmail.com; s=20260725; h=from:subject:message-id;
 bh=GAwmmezZzZYalGPu5gFQkRx/vptISEEEewNzgx07MmQ=;
 b=1GvuuBDISXSpCTmzM0mCnGW2pSKnSegkvEj25+vM/LkaTyQe9506BgMLWMCh55SkXT1gp/Ugu
 aQvmCCtL2t9CYcNBKBhZ/sLoltr+0gElZMsaJcBPD9ZOJQpePMDlJtS
X-Developer-Key: i=wxchen0913@gmail.com; a=ed25519;
 pk=FX63IRxmtz1BCNzHxOOWDPTo8L/D0YUxlIKc1WKi7wo=
Received-SPF: pass client-ip=2607:f8b0:4864:20::634;
 envelope-from=wxchen0913@gmail.com; helo=mail-pl1-x634.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add tests for zalasr load release ordering, which requires R->R and
W->R ordering. The corresponding instruction is l{b,h,w,d}.aqrl.
SB(Store Buffering) for W->R.
MP(Message Passing) for R->R.

Run this test on RK3576, Aarch64 Linux 6.1.118, 1000000 iterations.
Here's the result:
        Before fix          After fix
SB      24804 (2.4804%)     0 (0%)
MP        818 (0.0818%)     0 (0%)

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
AI-used-for: tests
Signed-off-by: WX Chen <wxchen0913@gmail.com>
---
 tests/tcg/riscv64/meson.build   |   4 ++
 tests/tcg/riscv64/test-zalasr.c | 150 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 154 insertions(+)

diff --git a/tests/tcg/riscv64/meson.build b/tests/tcg/riscv64/meson.build
index 0eae651d7b91472c323aecfee3faa58a8e28810e..07e695b9fe2b1485c614a7e04381cab8e174c0c9 100644
--- a/tests/tcg/riscv64/meson.build
+++ b/tests/tcg/riscv64/meson.build
@@ -17,6 +17,10 @@ tests += {
     'cflags': ['-nostdlib'],
     'qemu_args': ['-cpu', 'rv64,c=false'],
   },
+  'test-zalasr.c': {
+    'cflags': ['-pthread'],
+    'qemu_args': ['-cpu', 'rv64,zalasr=true,ztso=false'],
+  },
 }
 
 tests += {
diff --git a/tests/tcg/riscv64/test-zalasr.c b/tests/tcg/riscv64/test-zalasr.c
new file mode 100644
index 0000000000000000000000000000000000000000..cb0bea89ecf41282a8acad6d9ed2f9d614ed11e0
--- /dev/null
+++ b/tests/tcg/riscv64/test-zalasr.c
@@ -0,0 +1,150 @@
+/*
+ * Test release ordering of Zalasr loads (RVWMO rule 6).
+ *
+ * Store buffering (W->R): each thread stores 1 to one location and
+ * reads the other with lw.aqrl. Both loads cannot read zero.
+ *
+ * Message passing (R->R): the writer orders its stores to x and y
+ * with fence w,w. If the reader sees y = 1, its subsequent lw.aqrl
+ * must see x = 1.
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
+#define ROUNDS 100000
+
+static _Alignas(128) uint32_t x;
+static _Alignas(128) uint32_t y;
+
+static struct {
+    _Alignas(128) unsigned int seq;
+    uint32_t value;
+} peer[2];
+
+static unsigned int sb_failures, mp_failures;
+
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
+ * Delay the first access without changing its address. Keep the
+ * address of the following lw.aqrl independent of the multiplies.
+ */
+static const volatile uintptr_t factor = 1;
+#define DELAY_ADDR ".rept 8\n\t"                    \
+                   "mul %[addr], %[addr], %[k]\n\t" \
+                   ".endr\n\t"
+
+static uint32_t sb_access(const uint32_t *src, uint32_t *dst)
+{
+    uint32_t value;
+
+    /* Encode lw.aqrl %[value], (%[src]) for assemblers without Zalasr. */
+    asm volatile(DELAY_ADDR
+                 "sw %[one], 0(%[addr])\n\t"
+                 ".insn r 0x2f, 2, 0x1b, %[value], %[src], x0"
+                 : [addr] "+&r" (dst), [value] "=r" (value)
+                 : [k] "r" (factor), [one] "r" (1), [src] "r" (src)
+                 : "memory");
+    return value;
+}
+
+static void mp_read(void)
+{
+    uint32_t *addr = &y;
+    uint32_t r0, r1;
+
+    /* The release annotation on lw.aqrl must order the two loads. */
+    asm volatile(DELAY_ADDR
+                 "lw %[r0], 0(%[addr])\n\t"
+                 ".insn r 0x2f, 2, 0x1b, %[r1], %[x], x0"
+                 : [addr] "+&r" (addr), [r0] "=&r" (r0), [r1] "=r" (r1)
+                 : [k] "r" (factor), [x] "r" (&x)
+                 : "memory");
+
+    if (r0 == 1 && r1 == 0) {
+        mp_failures++;
+    }
+}
+
+static void mp_write(void)
+{
+    asm volatile("sw %[one], 0(%[x])\n\t"
+                 "fence w, w\n\t"
+                 "sw %[one], 0(%[y])\n\t"
+                 :
+                 : [one] "r" (1), [x] "r" (&x), [y] "r" (&y)
+                 : "memory");
+}
+
+static void *worker(void *arg)
+{
+    unsigned int id = (uintptr_t)arg;
+    unsigned int seq = 0;
+    uint32_t *src = id ? &x : &y;
+    uint32_t *dst = id ? &y : &x;
+
+    for (int round = 0; round < ROUNDS; ++round) {
+        *src = 0;
+        sync_peer(id, ++seq);
+
+        peer[id].value = sb_access(src, dst);
+
+        sync_peer(id, ++seq);
+
+        if (!id && peer[0].value == 0 && peer[1].value == 0) {
+            sb_failures++;
+        }
+    }
+
+    for (int round = 0; round < ROUNDS; ++round) {
+        *src = 0;
+        sync_peer(id, ++seq);
+        if (id) {
+            mp_read();
+        } else {
+            mp_write();
+        }
+        sync_peer(id, ++seq);
+    }
+    return NULL;
+}
+
+int main(void)
+{
+    pthread_t thread;
+    int ret;
+
+    ret = pthread_create(&thread, NULL, worker, (void *)1);
+    assert(ret == 0);
+    worker(NULL);
+    ret = pthread_join(thread, NULL);
+    assert(ret == 0);
+
+    if (sb_failures) {
+        fprintf(stderr, "Zalasr SB: r1=0, r2=0 in %u of %d samples\n",
+                sb_failures, ROUNDS);
+    }
+    if (mp_failures) {
+        fprintf(stderr, "Zalasr MP: y=1, x=0 in %u of %d samples\n",
+                mp_failures, ROUNDS);
+    }
+    return sb_failures || mp_failures;
+}

-- 
2.48.1


