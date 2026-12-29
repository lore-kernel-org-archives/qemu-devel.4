Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A8A606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:56:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ln0GIhvV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVn0-0004iX-Uk; Tue, 29 Dec 2026 06:54:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmt-0003xW-25
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:43 -0500
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmr-0004Kv-86
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:42 -0500
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-387486ad5abso11654663eec.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:54:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545279; x=1799150079; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=cpnw+XUj3Rer2G2gvX7aw2gG2Mg+PVXg+3vbNEotD+A=;
 b=ln0GIhvVpA59bkBw2pvr+BHUlx7+Tfc7t2zju0AakAKKihzzQtkQlmKbmyYiGf9qI+
 HGbClingUUeK1N+jkGZ/oPyGidw5/9+wqHimwuBlfWALXrkDYyy5YwBcBAtvqEV4vi3R
 42vDYqqjs4F1xssE9VcMLqrFhCHgdd0gFNaI5T6NZUHwQ3KG3lZ7t1wBMxdT092aLp2R
 SANXYSti2/M/MNU4x6FC0o7fI7ojNUuLa2AbxYBOPh0CONGAaMH8XcXOc3QyItxcdlYp
 PAhymARTKfucg35eEqbknyhIZXEf3kpcKUaKFfN+r3TgwVmg7z7yo/6G/4V9/cG9Tx8N
 qhNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545279; x=1799150079;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cpnw+XUj3Rer2G2gvX7aw2gG2Mg+PVXg+3vbNEotD+A=;
 b=A+s3wE85qNZ5a2ADo9IKg+LpViJOiaj+NEvjRXMk5gZdnZ8+3bU5AJwj7v3rK4MgEP
 OJbkltDdsrZjmzAOm0ZLNIEFiaoKSlwEgcG3mBwR5eTDpG4joonztJodoGRWdOdXUQZK
 yy45vrBlQw899fNDUfFaBoRmZW7tgLOi5MsVegEoLlUGkMp5sAUrDAL3EFs1SajTmxdQ
 6E07buF78kOW7sCyTp+42fuUi+Rgx4etrJ3yldjSrdnKr3hVIv1xPaSKHAI/v7NO/zy6
 ZdwNMtqR5G6a7H23kGZZ+XAGe5hLJyb3DHLZNRtIDinFtGWM4b6BKdm0bW88U632x4m1
 +XAQ==
X-Gm-Message-State: AB4q+uHMQzmz+ftFec+bdH0JdWGaxGaBVkcQ3MzUaGQpW5vffs/7KDqo
 mvqDlfCLUPrUZr4ulWGhwIyLa45PF7oQqwa7nbY4ln5etaPokW4/YTXjkkEGe3QmUkIsusLda3H
 vkcWxoZs=
X-Gm-Gg: AZFdTZcoPIIF5s5bwNDmHTmj6V1HcRPy5KKWp6H8UoBd53anxokmFfKHQ3SEIVEihI5
 hq8NHmOHqYkVancxJi5o8PgaP6H6AOBVXobnGhoaw0/Fj+Fm+36FfNTrHYSv41xwxnPYRGXKCA8
 eB7Zf7X5ajcAXv1P9cP5m0zwEEsKBbIQfsfYU5QMelHohl7rkkRuogA0UySdqu769RrlIl4r3DS
 8gCRHw3Tfh5YGzGvXUzLDfZZsFSjPBq6Z382cwMkL55G2mAnMXM2YwDptcNjDmnfZ2dDeOrRWB1
 4DohPoKx78hSRUh+OYHiZ5/rMH7sFg4rbPPNzLuB5VCiMmUsWUZqTRm2vXfPlQJLxxS0uYRYFv+
 IffrftKZKiGyPRbICZ8oL3acQo1CIX+Ekhatv9RBSTGY5ePBOVYOssY/BTE8HC6RaQvV7XCUETL
 cbF82iWP+vlKAPsssetpPluhd7KiriS3QIeePiTLaVWXPs1nvBe96jcnpZPsGkckV082+Qprkl0
 zmQWuUl1d+fiz4is5dGMiU2zpCyLhHD32fWnWMDYwAvo7m1BYCTkR53IpbrMhxT2SNGNAOtSEvV
 uL9NhPUrhphs1FA76RTZqAZwXe4YQv2ukx83q7+UeD4NrLPQBtx9JWppZmFcNVjbD/+HVrjupQ=
 =
X-Received: by 2002:a05:7300:5415:b0:38a:c0ac:7432 with SMTP id
 5a478bee46e88-38b278338b7mr32151180eec.19.1798545279439; 
 Tue, 29 Dec 2026 03:54:39 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.54.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:54:38 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Anton Johansson <anjo@rev.ng>
Subject: [PULL 31/36] accel/tcg: Widen TranslationBlock::flags to 64 bits
Date: Tue, 29 Dec 2026 22:53:08 +1100
Message-ID: <20261229115314.2458236-33-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115314.2458236-1-richard.henderson@linaro.org>
References: <20261229115314.2458236-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1336;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1336.google.com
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

32-bit host support was removed in v11.0.0 (with commit 372ec46b9f
"meson: Reject 32-bit hosts"), so there is no reason to keep the TB
flags 32-bit. The wider field fills the 4-byte hole between icount
and tc, leaving sizeof(TranslationBlock) unchanged. Widen
TCGTBCPUState::flags too.

Feed the upper 32 bits into the TB hash, and adapt format string.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Anton Johansson <anjo@rev.ng>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261223102740.80448-3-philmd@mailo.com>
---
 accel/tcg/tb-hash.h              | 5 +++--
 include/accel/tcg/tb-cpu-state.h | 2 +-
 include/exec/translation-block.h | 2 +-
 accel/tcg/cpu-exec.c             | 2 +-
 4 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/accel/tcg/tb-hash.h b/accel/tcg/tb-hash.h
index f7b159f04c..819b594618 100644
--- a/accel/tcg/tb-hash.h
+++ b/accel/tcg/tb-hash.h
@@ -63,9 +63,10 @@ static inline unsigned int tb_jmp_cache_hash_func(vaddr pc)
 
 static inline
 uint32_t tb_hash_func(tb_page_addr_t phys_pc, vaddr pc,
-                      uint32_t flags, uint64_t flags2, uint32_t cf_mask)
+                      uint64_t flags, uint64_t flags2, uint32_t cf_mask)
 {
-    return qemu_xxhash8(phys_pc, pc, flags2, flags, cf_mask);
+    /* Fold the upper flag bits into the cf_mask slot. */
+    return qemu_xxhash8(phys_pc, pc, flags2, flags, cf_mask ^ (flags >> 32));
 }
 
 #endif
diff --git a/include/accel/tcg/tb-cpu-state.h b/include/accel/tcg/tb-cpu-state.h
index 1903af4c2a..07195df020 100644
--- a/include/accel/tcg/tb-cpu-state.h
+++ b/include/accel/tcg/tb-cpu-state.h
@@ -14,7 +14,7 @@
 
 typedef struct TCGTBCPUState {
     vaddr pc;
-    uint32_t flags;
+    uint64_t flags;
     uint32_t cflags;
     uint64_t cs_base;
 } TCGTBCPUState;
diff --git a/include/exec/translation-block.h b/include/exec/translation-block.h
index 95523e53e3..8fca1bd922 100644
--- a/include/exec/translation-block.h
+++ b/include/exec/translation-block.h
@@ -76,7 +76,7 @@ struct TranslationBlock {
      */
     uint64_t cs_base;
 
-    uint32_t flags; /* flags defining in which context the code was generated */
+    uint64_t flags; /* flags defining in which context the code was generated */
     uint32_t cflags;    /* compile flags */
 
 /* Note that TCG_MAX_INSNS is 512; we validate this match elsewhere. */
diff --git a/accel/tcg/cpu-exec.c b/accel/tcg/cpu-exec.c
index 4497701486..cba4e634f6 100644
--- a/accel/tcg/cpu-exec.c
+++ b/accel/tcg/cpu-exec.c
@@ -271,7 +271,7 @@ static void log_cpu_exec(vaddr pc, CPUState *cpu,
     if (qemu_log_in_addr_range(pc)) {
         qemu_log_mask(CPU_LOG_EXEC,
                       "Trace %d: %p [%08" PRIx64
-                      "/%016" VADDR_PRIx "/%08x/%08x] %s\n",
+                      "/%016" VADDR_PRIx "/%08" PRIx64 "/%08x] %s\n",
                       cpu->cpu_index, tb->tc.ptr, tb->cs_base, pc,
                       tb->flags, tb->cflags, lookup_symbol(pc));
 
-- 
2.53.0


