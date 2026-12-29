Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32614606A682
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oAsNTJGM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVmJ-00023A-0x; Tue, 29 Dec 2026 06:54:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmI-00020R-5v
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:06 -0500
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmG-0007Wn-CW
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:05 -0500
Received: by mail-dy1-x1333.google.com with SMTP id
 5a478bee46e88-33fb4680717so11533994eec.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:54:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545243; x=1799150043; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=/88awafDhRntWhIf3abQNLyhQn4qyptUd01mpX4Plu0=;
 b=oAsNTJGMZI6ZJYlQY/Sn5ItOylOJYpUZuM2pclYeWRCmOQKjKkf0+Ik8TBn5G6dpWA
 648MltlzZsAC6eetQGPFcLg3eys6nBpdjSd/Qxys++QjNmztcutOyJWrcXtOG/0YUMdE
 cMssLrfzmEfsJk2/6M0KQX4gL9uFw4WlNci1+MmYcrkcymtaFUP6TDCH9Nim/z8APNRY
 7R+ew1YXvTu41w3aM9gWqnYDelPb94hqtYqJBY+/Abm7Rr/zxQapubEdrcqN65heYDBU
 jdoRAo2E+uEe3luOpGvDST28BADCQvs2b4HoXhYa0BkYE8YD36obWJ4GzWE38ssFcCtT
 bBTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545243; x=1799150043;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/88awafDhRntWhIf3abQNLyhQn4qyptUd01mpX4Plu0=;
 b=GNIJCX9vJn6MngiJ98KBz6w/kDthtjZMMXwE24D0Jrs1vvXL6OquELo4Njr/OT2vt3
 qfms98SpJmWiBUjHYr8ZnZVIhb0REDUYCT3WPFbM4xkaBmJoAjuOJyNmpmpL/9ElubZg
 L884hbDaTAb3WbpitHqvbPB6tw/HC7M2xblES/o2O8WqLz8tDH7J7skRR62V2qRTfG6l
 HQscbIThzeYn6QohqxToTQ8D7WlxJWavBB57f2TmJ0Ct8sv3rSc4uGSytSC1j7t3scTV
 PkuhOvZ4FvdGC2VBcE7SLobUH2DipE6GaHp1tG+vpSSbZm8bYmLJ8IsIHb1sqPSlYCCg
 jmjQ==
X-Gm-Message-State: AB4q+uG32EFZAEvmFb1MTfG85GdKbzyQ2bAqLMRStHMMfuCBMXdeLeI8
 fE6E4g8vG3AncerTl2kn3srAXKbG+ANjDOlmAbI7t8adoMUNyYPgoQ/wsmOW5c9pSEYKcJhlXRU
 FLMs33xc=
X-Gm-Gg: AZFdTZdQ6TDDrQ7iOyXKiX6v8x3i0DQC9mE7FP7hpfs0AwMJf4Vj7tlBrQy9pJHL836
 ilRMnlr/qQU9CSXNtY4G2KLVeuN3d8hEaEGmbB6JN4jvxEbJzoaHOEaahwYEFk3sMXOxFvgf3hT
 uEllho+pbuNHBnluSg9ht/uJvwmEPz2ZZ2i3FCwRQ6hxP9mHkhTXRtyRgvge63gz2xYDtjys7vY
 ysC8TUoHaavkq828xKNPFJuGbK9irlPhvn6jZn1HeGb3r5Rq2SNguzdSfbHPxabgg/jPPcIpd8P
 hHnk7wJxPEYLfSyY1NXJZeCn68fwcOZWfgjwFWmA8rZOF8XWZ1aBVr8MXq/NP3UEx+3q19rzeWR
 MUSNwCzS67wCBtyVS/RlmLbUw/ITDzwjgufgzOmJMFEPSVNwNLOSeWtx4W7nBTr1udWZaKvaeQV
 MoaTi02np+EpPizBwinO8E3i4vf61VO4s0m0c4jAH3vUZCwmsp6+CecMsIXVd1UCVSPqNK34iSb
 /ajqvXnLNZOzfYh/QHbpXrngaQXMoI46pjrQ+VChK3a7x6LEeQK4z86RCdB1Vejq4oVD1zfxhc1
 lZ0D2njzeruRvxMfswPDk68HRDxP3Iw9k6MrMfotX7O84AlBptze
X-Received: by 2002:a05:7300:1345:b0:38a:c470:1ed7 with SMTP id
 5a478bee46e88-38d7240d5e3mr851750eec.1.1798545242833; 
 Tue, 29 Dec 2026 03:54:02 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.54.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:54:02 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Anton Johansson <anjo@rev.ng>
Subject: [PULL 17/36] target/mips: Use 64-bit TB flags
Date: Tue, 29 Dec 2026 22:52:54 +1100
Message-ID: <20261229115314.2458236-19-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115314.2458236-1-richard.henderson@linaro.org>
References: <20261229115314.2458236-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1333;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1333.google.com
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

TranslationBlock::flags and TCGTBCPUState::flags are now
64-bit, use matching types for the values derived from them.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Anton Johansson <anjo@rev.ng>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261223103130.81198-12-philmd@mailo.com>
---
 target/mips/cpu.c           | 2 +-
 target/mips/tcg/translate.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/target/mips/cpu.c b/target/mips/cpu.c
index 7656dd5ddb..534e6c13d2 100644
--- a/target/mips/cpu.c
+++ b/target/mips/cpu.c
@@ -682,7 +682,7 @@ static int mips_cpu_mmu_index(const CPUState *cs, bool ifunc)
 static TCGTBCPUState mips_get_tb_cpu_state(CPUState *cs)
 {
     CPUMIPSState *env = cpu_env(cs);
-    uint32_t flags = env->hflags & MIPS_HFLAG_TB_MASK;
+    uint64_t flags = env->hflags & MIPS_HFLAG_TB_MASK;
 
 #ifdef CONFIG_USER_ONLY
     if (!cs->prctl_unalign_sigbus) {
diff --git a/target/mips/tcg/translate.c b/target/mips/tcg/translate.c
index bbcccbbb46..9c76f1bc00 100644
--- a/target/mips/tcg/translate.c
+++ b/target/mips/tcg/translate.c
@@ -15127,7 +15127,7 @@ static void mips_tr_init_disas_context(DisasContextBase *dcbase, CPUState *cs)
 {
     DisasContext *ctx = container_of(dcbase, DisasContext, base);
     CPUMIPSState *env = cpu_env(cs);
-    uint32_t tb_flags = ctx->base.tb->flags;
+    uint64_t tb_flags = ctx->base.tb->flags;
 
     ctx->page_start = ctx->base.pc_first & TARGET_PAGE_MASK;
     ctx->saved_pc = -1;
-- 
2.53.0


