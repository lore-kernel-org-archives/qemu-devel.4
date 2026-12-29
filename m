Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34617606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:54:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tIlLhpVe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVmh-0003YU-SC; Tue, 29 Dec 2026 06:54:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmg-0003Oh-1T
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:30 -0500
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVme-0002PY-6s
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:29 -0500
Received: by mail-dy1-x1329.google.com with SMTP id
 5a478bee46e88-38a3a7cb097so11581712eec.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545267; x=1799150067; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=c20LWGDO9KogBeZkdztzJOw7g0NjQhXW0aX8MONLXaQ=;
 b=tIlLhpVeSkE9dZ3lWKrzoCDSrDPJn7qP8MIc7Iq/IMoiHi3PMJOQNK0j7p4WiSvSt0
 aPTbWNIULONGNwm9FAs8HphZex+BOHdvOtjJwq5a+ooWm5RBaGlhv29Hnc1D1Va7lFTS
 MAic7QXyDmYb7TZTUnmySe9KTq3r1EgKABK3HGKRfj0elhp3ix7/XmdvkM4jEz/apOGt
 3wzBGOYf/cVsX+r5MM4/a+DLLo3rzByEuCZDBu+zyQFZA09tm7HbTYQ17Wp+CufMSeLI
 AGfasN9AOI7wSt9w/yEE7evilG5auql0wmzj8hKFm3CpX2qiG7MunxKgFubLkxuaJ01t
 C0PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545267; x=1799150067;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=c20LWGDO9KogBeZkdztzJOw7g0NjQhXW0aX8MONLXaQ=;
 b=WOzb2eRUXFttzzgpEpHcWC94ISh5bDc7NLIc/E3C2jY1dYBL8NUztGQXSt+08YaE/p
 a4OgVce5hJeaMrBgjs2Rw4Krwb4WPcGgT2AsLAcO7C7VOuLpjpSBKGki2I2qFRbRNhy4
 KOJzKUevm9U5KDwPrKPxoTRnNTagAeBCkHdPJWlDpxXRq5QpJLLRGJ72NhtFe0+nLC8i
 U+WMjBZu5xKCNvrrmJr+vkeLkALgibzbR8MdeYvs6Hq85Tqm8Q3NdVglbGyo22hVtyUU
 J5yBzQ6dP6fAKFRExUcLlFj+0tqpBBWNA5+eAtEkKH51nhFxk9/lRCi5jyIncEN/EbSH
 tP2Q==
X-Gm-Message-State: AB4q+uHs0GKueHFWb0iSpj2HT0nDKZiWQRy4s6y6rflI3rEpkBwwQxQt
 6zgRIB/M983zidBklRoTpaf0LdjfOPgUtKOvnpaOUMnrkl44YL97261mntagAbHl1JR0fDzl++T
 tVtqbViY=
X-Gm-Gg: AZFdTZeqrNVoUQKc4ae9i2klzxtKTN9lQso/fZYmwy854MIRizPklUL/+lPeOT9+302
 S43gE8ynDK/SqbM0CmqY0uZArAcm8H2xI6y2PnGWsoIHUTo3SY2Ai+Ch/Y7dG6uiNlocBj4Kfsa
 GIkHX13rwfXX8gmqKo93ZZNp71U86bi0L6nFdI6uZXrnTmv5KMgjuJOaHeVGsKcq7DD8YcQVTTI
 52s8NI3z0s3b0pGnYITj7zy+tm9AuFuGVHQlB4U+77mJDr/82Gb4LXuiAC7awIh+eBd5lT0/k82
 zcuUPrmwW6cLGu7pSkRszqF6V9vBXmWRuAlhfZs9QmsZotVoQK7P/zl2C9WxmnsdRYkX1okqruw
 at5xZb+kyoo9OKfqAfpA453YKiGf5trtsVynyM0arSNg+qtdcAPmuf5jpsl/SBwQZ/1OK59EEYI
 iL61ln1NJBuNj6jUrnrakwj3pX+SwTt3dJACXUybH4KSEJDe07t95xqDGhAH/cyVJRtnU6fnX1g
 fiuQOyDVjDOLW8ck0Zudrodb1hujv6xuSZLnqwJdvJOp2BBmLRfANGWcSjyBoSlFujMAJOUvyG9
 uvNNMcQe6EZXT/HsgDWFaoHR2u0iJTRyEo0LL7R/AR5CZZCrCMiV
X-Received: by 2002:a05:7300:6901:b0:38d:5a8:66eb with SMTP id
 5a478bee46e88-38d05a86bb0mr31337841eec.27.1798545266591; 
 Tue, 29 Dec 2026 03:54:26 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.54.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:54:26 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Anton Johansson <anjo@rev.ng>
Subject: [PULL 26/36] target/tricore: Use 64-bit TB flags
Date: Tue, 29 Dec 2026 22:53:03 +1100
Message-ID: <20261229115314.2458236-28-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115314.2458236-1-richard.henderson@linaro.org>
References: <20261229115314.2458236-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1329;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1329.google.com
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
Message-ID: <20261223103130.81198-21-philmd@mailo.com>
---
 target/tricore/cpu.c       | 2 +-
 target/tricore/translate.c | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/target/tricore/cpu.c b/target/tricore/cpu.c
index 00d877d941..f3eb09f968 100644
--- a/target/tricore/cpu.c
+++ b/target/tricore/cpu.c
@@ -81,7 +81,7 @@ static TCGTBCPUState tricore_get_tb_cpu_state(CPUState *cs)
 
     return (TCGTBCPUState){
         .pc = env->PC,
-        .flags = FIELD_DP32(0, TB_FLAGS, PRIV, extract32(env->PSW, 10, 2)),
+        .flags = FIELD_DP64(0, TB_FLAGS, PRIV, extract32(env->PSW, 10, 2)),
     };
 }
 
diff --git a/target/tricore/translate.c b/target/tricore/translate.c
index 8cd6b58f66..7f343d5626 100644
--- a/target/tricore/translate.c
+++ b/target/tricore/translate.c
@@ -8389,8 +8389,8 @@ static void tricore_tr_init_disas_context(DisasContextBase *dcbase,
     CPUTriCoreState *env = cpu_env(cs);
     ctx->mem_idx = cpu_mmu_index(cs, false);
 
-    uint32_t tb_flags = (uint32_t)ctx->base.tb->flags;
-    ctx->priv = FIELD_EX32(tb_flags, TB_FLAGS, PRIV);
+    uint64_t tb_flags = ctx->base.tb->flags;
+    ctx->priv = FIELD_EX64(tb_flags, TB_FLAGS, PRIV);
 
     ctx->features = env->features;
     if (has_feature(ctx, TRICORE_FEATURE_161)) {
-- 
2.53.0


