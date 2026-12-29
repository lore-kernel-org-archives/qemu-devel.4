Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9684606A685
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:55:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sn9fm/FL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVn6-0005PR-Kf; Tue, 29 Dec 2026 06:54:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVn3-00055Y-TQ
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:53 -0500
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVn2-0005tP-1n
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:53 -0500
Received: by mail-dy1-x1334.google.com with SMTP id
 5a478bee46e88-38aa42d64daso10367241eec.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:54:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545290; x=1799150090; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IT4knTE0gJXR5pM6DzoLk51DvHbZyvTz8ITdXD51IlA=;
 b=sn9fm/FLI/Lk6zX0aRhKCFWKo5bbFHrPJK8ADRSAR+6We/KVJmlk5dbHqqiBZB/0gs
 VfjpYDXi4AKOoSnyhyXdreO/0I7A31NF90iYjaETB+TlpqDeEpzueUJHShQ2TKgjxdtx
 CNcNf9eGdVxgQr6vJ+F08WlNuiRMEEMuSgdHbNqHwbiac5bv69QS//Ap0n/n5j4UERx2
 jsBBfXPtBXP34NCZu+QxmCpJF1431IbfFnvXVDM4hCTfnjV+G9FQD4OsTjF53LlmNi5p
 E+SvIAEEt4QtYE2Aedumnuy1XzB5VBW/6iRlSR9Gq/rx8waHzJNGLB74qQ6RFiKDEzqw
 dSYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545290; x=1799150090;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IT4knTE0gJXR5pM6DzoLk51DvHbZyvTz8ITdXD51IlA=;
 b=b1YfRdAOFUKplZ4ICVoaemPHotOhH+/fwjxhkCHPrRizp5oBF1NJxK4yND0VWHkgb0
 17y50vc+09VdzwYHVRcL05AckUvQZxmWMBqsYrQwwl85UKOIEsPT1p8+y2brCfWdWv0r
 WZvgF3Y9RwK93KMnDPrm2Eu9cFAqrMu6ZQr4ddpOfueTOocsxqcPzNTMS2m74VMck5BR
 NiliITKQex07UTwBVvCV/+tmlTuGCc9pkZKKYzMvoFS9pRLiR8HOxANVMcbh4yLVa6vc
 1MCZVUdPD9bBCmFEyXd6vxjKAHeTtWrL/RRhu9N06nnzCv4qWXJU0vxm17I+MfTy6/R/
 nF9w==
X-Gm-Message-State: AB4q+uGS5A6IBYeEhRO2+Kg12diyQhUkoTKWrG+LCU70AZhUtyd5l2j1
 YZmEeUrF8i2qQD1+dW8uY2jeisZ7LQS07/gKUYonIxjLyzkuejqxJgen6S1R7PDm6LjHslkH8Iy
 5I2kmXYE=
X-Gm-Gg: AZFdTZeVYrStbis4xAHG4syBAy3ngj23KgbTLGrbpOVTlWqOw6SuMatCBifalc4HpRz
 VYt7rj/KESD97anDiCCnUEppZaWEDsVR2CxkQzwlv8bTT6KXCndcokxQMXK8D2ElDgMQcw3KL5f
 0+oD7AXvOImBL/shL+38OhgUThA7VsCNy1TdsmEISRJVNcHL33jWMyN4zOtfK4VlaEPK+n9XLFw
 uoRwkb/iHQvvxdP6IDQNwpG8Iu7/rasTnE0nToWD4d5drV04nMQ1exLcrJ8RGe68/NbGnHwoJ8D
 uk52aPyzIiUoRNXNp+wRFsX6uwVgkE40Iagls4Uh9ujVaiidYnn3FJT9kw6yXVfk1EpYJQXb0qR
 cnuIEbZetHqCMOba79zfnAi9at8zbksYVCJlfBltcas4B0U12TmzwVku5AwcpPnAM09bVbslJKO
 4QE3LrC4tDBl0eiN3WD3HAjJ6YEtQueMt65LWL4Pdlqn9y1XetHxRbilSybaWF8DgsoHCyRJn2w
 +s+hHkWGNxpN5qEZSJwrD3R9xF+EXAlbFtxj2NcvhhQxdjVclnSbsrcOKj25gwIlpyCbjHZtLJq
 toBo7Nea+nAdx0F5D8AnRzeOadHgJmn+qYUpM0SAn6+zvC55zVbO
X-Received: by 2002:a05:7301:3e1b:b0:386:b429:fe0 with SMTP id
 5a478bee46e88-38b18358707mr33518875eec.16.1798545290088; 
 Tue, 29 Dec 2026 03:54:50 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.54.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:54:49 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PULL 36/36] accel/tcg: Use AES rounds in tb_hash_func() when the
 host has them
Date: Tue, 29 Dec 2026 22:53:13 +1100
Message-ID: <20261229115314.2458236-38-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115314.2458236-1-richard.henderson@linaro.org>
References: <20261229115314.2458236-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1334;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1334.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261223102740.80448-8-philmd@mailo.com>
---
 accel/tcg/tb-hash-func.h    | 32 ++++++++++++++++++++++++++++++++
 accel/tcg/tb-hash.h         |  3 +++
 tests/bench/tb-hash-bench.c |  2 ++
 3 files changed, 37 insertions(+)

diff --git a/accel/tcg/tb-hash-func.h b/accel/tcg/tb-hash-func.h
index 69d0b2d215..4d73e9fa37 100644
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
index 686a219778..3b77a66f2e 100644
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
index 662a4d6256..8d04694b8d 100644
--- a/tests/bench/tb-hash-bench.c
+++ b/tests/bench/tb-hash-bench.c
@@ -58,6 +58,7 @@ static void measure(hash_fn fn, double *lat, double *thr)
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
2.53.0


