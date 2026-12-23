Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B584E606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=iBrCSWM6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgJZt-0005yt-5f; Wed, 23 Dec 2026 05:28:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xgJZs-0005yQ-23
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:28:12 -0500
Received: from msg-2.mailo.com ([213.182.54.12] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xgJZq-0005rd-Bg
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:28:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798021688; bh=FHVvNTc7xhp7TwM1wFqx6m4+P6rQ/B4+08Wg1GzgIgA=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=iBrCSWM6bPBVlgER4nDD7GLcyQ/s70vsmri6r7k+mwmtYuww2Vpwnq6++E28pxJxf
 rSRO9gyt40OFrgVT4K3s0H6nO1gZ27YXiPCPh0R+65fNJDztKK6S2+mTJPFXgh4b5/
 rtFhVhdRFdtPC1al1UXNsXdd8rL/E5gdXfrSs+fg=
Received: by be1-4.in.mailobj.net [192.168.91.14] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Wed, 23 Dec 2026 11:28:08 +0100 (CET)
X-EA-Auth: h0YaqbwGMMW3oOu+Yx2cyOlDvTlSp5ukxWDJtLldyC6mVPcVT5CsKt5lJFq/HshLzsUvw9S6O6FM2gV6u0Vay8oslJ6nuYmO
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v2 7/7] accel/tcg: Use AES rounds in tb_hash_func() when the
 host has them
Date: Wed, 23 Dec 2026 11:27:40 +0100
Message-ID: <20261223102740.80448-8-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261223102740.80448-1-philmd@mailo.com>
References: <20261223102740.80448-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.12; envelope-from=philmd@mailo.com;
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

Add tb_hash_func_aes(), mixing the 288 input bits with four AES
rounds: phys_pc and pc are the initial state; flags and flags2,
then cflags, then a constant (fractional bits of π) and zero are
the round keys.

tb_hash_func() uses it when HAVE_AES_ACCEL, else the xxhash variant.

Three rounds are insufficient: cflags bit 8 then never affects the
result. With four, the worst input bit flips 15.94 of 32 output bits.

tb-hash-bench on an Apple M1 Pro (median, ns per hash):

                 xxhash     aes
    latency        13.8     8.7
    throughput      4.4     1.05

Average TB hash chain length after booting a guest:

             xxhash / aes
  aarch64     1.049 / 1.030 (TB counts differ between runs)
  mips64el    1.033 / 1.031
  x86_64      1.083 / 1.083

Boot time speedup was not measured.

AI-used-for: code, tests
Suggested-by: Richard Henderson <richard.henderson@linaro.org>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/tb-hash-func.h    | 32 ++++++++++++++++++++++++++++++++
 accel/tcg/tb-hash.h         |  3 +++
 tests/bench/tb-hash-bench.c |  2 ++
 3 files changed, 37 insertions(+)

diff --git a/accel/tcg/tb-hash-func.h b/accel/tcg/tb-hash-func.h
index 69d0b2d2158c..4d73e9fa373d 100644
--- a/accel/tcg/tb-hash-func.h
+++ b/accel/tcg/tb-hash-func.h
@@ -8,6 +8,7 @@
 #define ACCEL_TCG_TB_HASH_FUNC_H
 
 #include "qemu/xxhash.h"
+#include "crypto/aes-round.h"
 
 static inline
 uint32_t tb_hash_func_xxhash(uint64_t phys_pc, uint64_t pc,
@@ -18,4 +19,35 @@ uint32_t tb_hash_func_xxhash(uint64_t phys_pc, uint64_t pc,
            ^ qemu_xxhash2(flags >> 32);
 }
 
+/*
+ * Fractional bits of pi (the Blowfish P-array),
+ * used as round key by tb_hash_func_aes().
+ */
+#define TB_HASH_AES_K2_LO   0x243f6a8885a308d3ull
+#define TB_HASH_AES_K2_HI   0x13198a2e03707344ull
+
+/*
+ * Mix the 288 bits of input with four AES rounds. The inputs are
+ * injected as round keys (XORed between rounds); the last two rounds
+ * diffuse the late inputs over the whole state, the constant only
+ * breaks the symmetry between rounds. Not cryptographic.
+ */
+static inline
+uint32_t tb_hash_func_aes(uint64_t phys_pc, uint64_t pc,
+                          uint64_t flags, uint64_t flags2, uint32_t cflags)
+{
+    AESState s = { .d = { phys_pc, pc } };
+    const AESState k0 = { .d = { flags, flags2 } };
+    const AESState k1 = { .d = { cflags, 0 } };
+    const AESState k2 = { .d = { TB_HASH_AES_K2_LO, TB_HASH_AES_K2_HI } };
+    const AESState k3 = { };
+
+    aesenc_SB_SR_MC_AK(&s, &s, &k0, HOST_BIG_ENDIAN);
+    aesenc_SB_SR_MC_AK(&s, &s, &k1, HOST_BIG_ENDIAN);
+    aesenc_SB_SR_MC_AK(&s, &s, &k2, HOST_BIG_ENDIAN);
+    aesenc_SB_SR_MC_AK(&s, &s, &k3, HOST_BIG_ENDIAN);
+
+    return s.w[0];
+}
+
 #endif
diff --git a/accel/tcg/tb-hash.h b/accel/tcg/tb-hash.h
index 686a21977860..3b77a66f2e13 100644
--- a/accel/tcg/tb-hash.h
+++ b/accel/tcg/tb-hash.h
@@ -65,6 +65,9 @@ static inline
 uint32_t tb_hash_func(tb_page_addr_t phys_pc, vaddr pc,
                       uint64_t flags, uint64_t flags2, uint32_t cflags)
 {
+    if (HAVE_AES_ACCEL) {
+        return tb_hash_func_aes(phys_pc, pc, flags, flags2, cflags);
+    }
     return tb_hash_func_xxhash(phys_pc, pc, flags, flags2, cflags);
 }
 
diff --git a/tests/bench/tb-hash-bench.c b/tests/bench/tb-hash-bench.c
index 5084604baa13..4ed0fdff4616 100644
--- a/tests/bench/tb-hash-bench.c
+++ b/tests/bench/tb-hash-bench.c
@@ -58,6 +58,7 @@ static QEMU_ALWAYS_INLINE void measure(hash_fn fn, double *lat, double *thr)
         measure(f, lat, thr); \
     }
 VARIANT(xxhash, tb_hash_func_xxhash)
+VARIANT(aes, tb_hash_func_aes)
 
 static const struct {
     const char *name;
@@ -65,6 +66,7 @@ static const struct {
     void (*measure)(double *lat, double *thr);
 } variants[] = {
     { "xxhash", tb_hash_func_xxhash, measure_xxhash },
+    { "aes", tb_hash_func_aes, measure_aes },
 };
 
 static int cmp_double(const void *a, const void *b)
-- 
2.55.0




