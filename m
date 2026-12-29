Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2513606A682
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:53:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u+UAI/N7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVm9-0001kB-Lf; Tue, 29 Dec 2026 06:53:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVm7-0001cj-IZ
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:53:55 -0500
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVm5-0006fJ-Si
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:53:55 -0500
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-3282db206d3so10188771eec.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545232; x=1799150032; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Yl8CvWFyzTqPGy0PWip9wscLzITDpO0hjibE1tpryms=;
 b=u+UAI/N75EQ/EToeByQsEEU23wmLDZok1gwGFOZwZebkkm84BryfqH7P6MLcmLT8+4
 LRp3qSGPUULBwBZvdxf0deoTCp6rKAplLiEG/HMRAxuK8Mz/JxL+hjhjkHc3tNSHdXAc
 2YDaYZnX5zSlaj2/6NBvvwJsd4vfAoky6hQkCeb5OxxV0TF4mb6ayp1jhJZ5rZrlVCzX
 hGwGWgc4GLMYElo5WL2C22h/R0k3wW6tVYamfMFpCnuko25zK1ctZV4ygJoYpRlv21w9
 nii4kln9nPupaSQS69h9kSx/Em/2vXaWIeLlfjhyNcnI/nnlG8Wtq/6JvHxn0yqtLY00
 lezA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545232; x=1799150032;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Yl8CvWFyzTqPGy0PWip9wscLzITDpO0hjibE1tpryms=;
 b=i0h+goFfTCSQ/YtZeG3K0Av3PVxfNM9T1BjnINBdkefwB5KKuGz0ApnVVUWL9W2HU2
 5JbwW6tGkYW9q/qjejrOwGVhSqkOpU1C/1ikUlbhVL73lxXZNsP/DehnFqFK8zmIAroR
 2N+EDhFKEfN2yZJ3t26g7JI3sapMwY6/Cn30aRnEVZrqXM/7211nXIZ+vd2xmBLPJdBE
 TrP4A1CjaSzUYEaWwLC7U81w0kDYMLEqqTWsn5bMRTfMfAbLoY0n9jx5nIsOv63Bi+mg
 tf6B7ISNVxd53oi2AQwgNTOLOhLIVGcCLEhF4oSJoPb2UTW//jLPxo/Yu9CwUX+kN09r
 9kCQ==
X-Gm-Message-State: AB4q+uGeKaLjEN/64vs3QdfpOas/YA6O6136N7+9BL4zmfcs5/2ss5F7
 naWxsaXSAcEgP02x1DA/j2urjfU4aSBcgt8pNfyTSVjh3hQGWK7gsztAAh7c/N09Bhx6VI/tOeJ
 KsoLU8P8=
X-Gm-Gg: AZFdTZfFcnYEgGf0NFZE740n3Np1QlI3+VqacM1EKx2NyuygxAWse3aAkYpRU84Jabk
 ERfpbV0259z8V7qcURnoLWHuVFR6/b4E7vSmwM87Hr8pFbxgHpXsvsc6CwhNn6or3nU3CPQyVlG
 jrV1B7vIPAbV7q4wgGBTwLJ0xtLxUPGVdAdkt0yC+letIJrXYFNLJDgwuMu1sulVkpJg6KLv2Vh
 9ilUZM/9su7rmaQA0xPVLubReFFm+1gRcswlDW6prpoaE1l0zWy4mWnZTR7p/Gmi+24IORNCA4h
 hwwGJrcDMlgnF4DPXn21vTXO/NGafIkhkTSP246s9ymoyfTQXRf6HFcHuEOyMvNZO2XDtRaCAxK
 z6gVD4k7UJNu3r/+/JBOjG4aRodGOPIixzfr/PqgyK7t/Y8emV5lGvP80eAHsVx/rH7aszjTPAh
 LniHa9jAHizPE1p5z5MnD7jyMmVFLn6Y9TE5ZidPv1S8fxn4q0kmxiPdNTv4FPEcAzQiOwwkLSu
 bG8Np4Nqu4IUpT39T0+nklCnTH1yZvvrqAa2HYk9RNXNqADyxe63xZnJzpx674TizJobaWleLWD
 D+CylH3wLooLoIKlD53VmSrPglJE00MOTw5lZeuJQNwnRdc2W73dWZpnhK5496f1rwP0ZG8lGg=
 =
X-Received: by 2002:a05:7300:d505:b0:38a:45de:f6d6 with SMTP id
 5a478bee46e88-38b279671a5mr31733052eec.19.1798545232329; 
 Tue, 29 Dec 2026 03:53:52 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.53.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:53:51 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Anton Johansson <anjo@rev.ng>
Subject: [PULL 13/36] target/i386: Use 64-bit TB flags
Date: Tue, 29 Dec 2026 22:52:50 +1100
Message-ID: <20261229115314.2458236-15-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115314.2458236-1-richard.henderson@linaro.org>
References: <20261229115314.2458236-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132c;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132c.google.com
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
Message-ID: <20261223103130.81198-8-philmd@mailo.com>
---
 target/i386/tcg/tcg-cpu.c   | 3 ++-
 target/i386/tcg/translate.c | 4 ++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/target/i386/tcg/tcg-cpu.c b/target/i386/tcg/tcg-cpu.c
index bb4ad86e53..7b8ec88eb9 100644
--- a/target/i386/tcg/tcg-cpu.c
+++ b/target/i386/tcg/tcg-cpu.c
@@ -53,7 +53,8 @@ static void x86_cpu_exec_exit(CPUState *cs)
 static TCGTBCPUState x86_get_tb_cpu_state(CPUState *cs)
 {
     CPUX86State *env = cpu_env(cs);
-    uint32_t flags, cs_base;
+    uint64_t flags;
+    uint32_t cs_base;
     vaddr pc;
 
     flags = env->hflags |
diff --git a/target/i386/tcg/translate.c b/target/i386/tcg/translate.c
index 719771032f..af98125cd7 100644
--- a/target/i386/tcg/translate.c
+++ b/target/i386/tcg/translate.c
@@ -122,7 +122,7 @@ typedef struct DisasContext {
 
     CCOp cc_op;  /* current CC operation */
     int mem_index; /* select memory access functions */
-    uint32_t flags; /* all execution flags */
+    uint64_t flags; /* all execution flags */
     int cpuid_features;
     int cpuid_ext_features;
     int cpuid_ext2_features;
@@ -3535,7 +3535,7 @@ static void i386_tr_init_disas_context(DisasContextBase *dcbase, CPUState *cpu)
 {
     DisasContext *dc = container_of(dcbase, DisasContext, base);
     CPUX86State *env = cpu_env(cpu);
-    uint32_t flags = dc->base.tb->flags;
+    uint64_t flags = dc->base.tb->flags;
     uint32_t cflags = tb_cflags(dc->base.tb);
     int cpl = (flags >> HF_CPL_SHIFT) & 3;
     int iopl = (flags >> IOPL_SHIFT) & 3;
-- 
2.53.0


