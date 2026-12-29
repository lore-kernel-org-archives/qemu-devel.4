Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE601606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:56:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KcUNMTs7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVmr-0003nQ-9S; Tue, 29 Dec 2026 06:54:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmj-0003cs-0Y
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:35 -0500
Received: from mail-dl1-x122e.google.com ([2607:f8b0:4864:20::122e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmh-0002sf-6G
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:32 -0500
Received: by mail-dl1-x122e.google.com with SMTP id
 a92af1059eb24-1d46385cc95so3351067c88.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:54:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545269; x=1799150069; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=YamIR6BSLU5RdYRmiGPjP8MBCWDWMguS28BeQxDCoQY=;
 b=KcUNMTs7fMu8l5LTkkWMMlvwIXwug+wzNdkGdZwwTJmQGmgBspAi4un4VLCDISgJ2o
 O6uBuKu/+dFC27j6EG6PK7gvXtCwN+S5bvrcQxRz4UuCdCe3swjmd0xxXmThFtwUAew0
 06AFJdeKo4J0FEU+ERg6JpcKwYmEMNFZWo4geLjBEXsVB58ncharALXssBrnjZMZvfFJ
 3sEgtcdin3TGkHVs/8o9aNo76LVY4/ZvuYoVHLXtXvdK3YESwpfO/EWMr9VyNqaHNxjg
 rIo01DHbG9hB1ZS5nvmBkDFGEnI4k5lMMuau9w3ZDBPRYgjvMpYZ+lINyofrAJJXuoR5
 sGhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545269; x=1799150069;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YamIR6BSLU5RdYRmiGPjP8MBCWDWMguS28BeQxDCoQY=;
 b=d3eWCxplZaWgEDRdBZpIDKu5qXVCYp8+oj6zNn15USpk9RA32rnI4HzS7pQvjHO/9t
 /ZUu2k2sgt4zwIqQLuqKJ5gW6zw27d8KCKHEvlUa6fpEiEftgHRXn8GfE2FDc6hDhAH0
 tT9lFrROrehzudI52Usde8t9UKtXit6IGeRntCTUQOa4bCSI5YbzsZGUFQrZvdW6PZ/Z
 oZj2L2HWkHe/Tfc0PW2nM7gEIzriXwq18t3rD9mnNETRbbHKLhnw39fmNr5hDQkKSC7u
 5ug/eqSlmG/KVQ2gVeu8QMCk1Vtpj6b0dNxtcM3/hAOg1YyxJZ6IB5bFuc427s6/YPEg
 2tDw==
X-Gm-Message-State: AB4q+uH7IPQQYfSavJ5K/nCVwf7s552XQg/orAQ8eSPsBdOzTdeTA5+6
 0YYP8an3dy/m+3BAFICNebyz8qItOjQ/9Dq4wbczoXng01vZweP0fTmSw8SoFAkiXdwCKsQWdTV
 WtzwZd9s=
X-Gm-Gg: AZFdTZfL+4w7GY1K1cR+bJX4CtidiDOyDVgBLljWIYO4yPEniiHawR2KSdzs7C2ZBWx
 lODxkjREcP3IikGabEjK9Ig8fHhwe+B5OSg6NnRjXddxbVzvhXz3Ivu6zuAMS7q58t++ax0Bqvv
 Uhd9/LlB4UDfBlbeOy6mN+Rv8tbHP6ytzWPm66ETHwKIIBXipP3GihgZvo07/y9YMDcqUp4tHs7
 EXRrnpYI4f9UPn01Aj3Qmtpt4XIXqdQYtIdZEllYonxdKdsaXELti6EEp2PDpZVmQ6VKGi6nRLG
 Or2CYCGmMkd62wmwROC4NL5nX+1UQV2wLteG6IA6Ns0qHf85cjkriHk+KwTNPzpyNmjYxK2dZuG
 azkNXKm+u7WMyXU9ykdsl6tkzGbRQuVZb+kSWaFMdMBQCBZ7X1C5dctfo2f8qFbKLWLb216XZtU
 SfDN8/mWVA19nWuhNZ8kn3w14gwDoHItWyXANr3tAGWYG404g2y5emRnwhVrtUJGTyzGxrfeQzQ
 yPrGj65/GFpkBLx7mW7d/hmL5JYaF8CPhOMvugsD6Cj/qmdJoOEUcdDiXMsbc1OHTOtS5dTnU9z
 Iq955x3//tU/ot5sDIZnFQoPW3zIfzxJ5ats8ZBy148/VEu7Is88
X-Received: by 2002:a05:7300:8c2c:b0:386:ab5a:d3f6 with SMTP id
 5a478bee46e88-38b278e3623mr30259027eec.19.1798545269045; 
 Tue, 29 Dec 2026 03:54:29 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.54.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:54:28 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Anton Johansson <anjo@rev.ng>
Subject: [PULL 27/36] target/xtensa: Use 64-bit TB flags
Date: Tue, 29 Dec 2026 22:53:04 +1100
Message-ID: <20261229115314.2458236-29-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115314.2458236-1-richard.henderson@linaro.org>
References: <20261229115314.2458236-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122e;
 envelope-from=richard.henderson@linaro.org; helo=mail-dl1-x122e.google.com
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
Message-ID: <20261223103130.81198-22-philmd@mailo.com>
---
 target/xtensa/cpu.c       | 2 +-
 target/xtensa/translate.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/target/xtensa/cpu.c b/target/xtensa/cpu.c
index c077f4ede5..d3c0966c19 100644
--- a/target/xtensa/cpu.c
+++ b/target/xtensa/cpu.c
@@ -60,7 +60,7 @@ static vaddr xtensa_cpu_get_pc(CPUState *cs)
 static TCGTBCPUState xtensa_get_tb_cpu_state(CPUState *cs)
 {
     CPUXtensaState *env = cpu_env(cs);
-    uint32_t flags = 0;
+    uint64_t flags = 0;
     uint64_t cs_base = 0;
 
     flags |= xtensa_get_ring(env);
diff --git a/target/xtensa/translate.c b/target/xtensa/translate.c
index 175fd4b5cf..57392ffd83 100644
--- a/target/xtensa/translate.c
+++ b/target/xtensa/translate.c
@@ -1121,7 +1121,7 @@ static void xtensa_tr_init_disas_context(DisasContextBase *dcbase,
                                          CPUState *cpu)
 {
     DisasContext *dc = container_of(dcbase, DisasContext, base);
-    uint32_t tb_flags = dc->base.tb->flags;
+    uint64_t tb_flags = dc->base.tb->flags;
 
     dc->config = cpu_env(cpu)->config;
     dc->pc = dc->base.pc_first;
-- 
2.53.0


