Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2F98606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:56:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RPq1bQBh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVmc-0003HC-I6; Tue, 29 Dec 2026 06:54:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmb-0003Fl-6f
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:25 -0500
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmZ-0001e0-Lp
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:24 -0500
Received: by mail-dy1-x1331.google.com with SMTP id
 5a478bee46e88-38d387cb0a3so2437971eec.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:54:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545262; x=1799150062; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=aLM9FQA+NlLKaT1a+G/15OuxOmUwAlE4ptZ7rFONROs=;
 b=RPq1bQBh96YU6I2QT56zwsiRkg6HcSbT85WrROi04pJ90nSKeUUuzc6ooCXiGDaU6z
 R8kUIfa6a0bw+dQXnz+SmI1Hjg8G2Ql6Q4NZEtnJT9etE+mEYkhQUKOmns4XZIAc88qc
 kWOF1zIiK7AYy7wNBACrMB227Twu2xxeT3wAjgScX5oYoQXBjcXqToC4ga13sDTp/6sR
 9oioG5oAw4KyDT9+92VIwg5vGS3yi3LKYVgkXck4NvsKSuckT+XJuNbX6X7ianNfSHJA
 x8j96JuVvGc7/5Arqc8YlpdVySg3JmKJXdtMKw+Ji1nG+XAY3B8rCxyOlJ6DZRtTeFi6
 62KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545262; x=1799150062;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=aLM9FQA+NlLKaT1a+G/15OuxOmUwAlE4ptZ7rFONROs=;
 b=VA4JB4tE9oukmyf+zCqx34sT0hgCdKrZpAUYz7FoUDxC7s2phbyn2C5v2YvuOupI4B
 nW9Qm8O+kRExaJGl24s7HVhNSM0xxK0Q0oAD0u8zeowNfKtVvlpCnulFzK/Q4pOKGW62
 fGerYYUZ6TCJm3yzDsfIpNK28lqnYYVL+LSl5KmFe3gX7Js/jeKfquJ+zxonKrK3fAd9
 G1w5Yli+Ua0Z6VmrqsV8PK8Dhv73hYRKTiKhTatqUkrGRb7Kj3c98Da2AiPWjSp52ZD0
 /a+3S9fmwL44PPltiUGHiJzwhV1uLpjt4+HLrD50f1nb9/QCUKXP+/INej5C02ThGPlC
 DVFQ==
X-Gm-Message-State: AB4q+uG4LsVumgL6PQmftxb62oQlTBJIQiRK759DBlrxlFSwQp0+t39V
 JkLNshvy195TLxvmvY28IkVrWAwGJSEKLw+6NUbEaQ3jzBFwk93e70abIxTR0xqCwLeyQl3P/cE
 9P9ZDU4s=
X-Gm-Gg: AZFdTZfJJBzclFbdNNFxR5TcYQvtJ64BJFf9cBuSJPvZfauyxMgj43ZjFTJW0Gd9kam
 CVn24GjqpOiywCj9LG67MNjHbEI5RTja1sJGlEzXTI2B8XPE3b8/SiQueG5XP8qG/UpN+IrvFFv
 oiiMUXHioQisFsgg8p0Ci0JfUP22H4k/6a+txH4KVWyFHqUYzI4I5s4aeeWRwvjDHV4qjhhq2cB
 zlBUuYN70sR6Le6/HgdzmgSj2lj0becUogeasvlcSqQqLdaIKAmvTw0LrA8s7AX7kDF7QceR7T+
 5fTYmYrmghTRQ0Tkk9xHu6MzXKf+hP4ru3Li4afdtLwF8BwHXLZ0cIJ4qqmKKcDiFECvKBzesYe
 XVxzq/6wErgwdc6r6oY+UJicgfruPMu8mzTPPn4ArN9vjfeoMGERYQeISL0JE+qX57CqjpRKU09
 IvJpqRfPxEA9osdPTjJ7PwOiXCLoRfplfLvEfwKzI6bBtZ+WL5+6Bc2u+6xUnvAPM0riVpZFILS
 hNZBtmvKzgoONWWsV8ERnQCmFVZg9Wb/oVFzDnjSGfZjdkHbfqOKcF49KI8Rm8pc6XfCUzd5DBT
 /6lO48t7dVVuCb7qPQdtkBG+dTacvfAgzaWdHZOcCNuqAJgxshrE
X-Received: by 2002:a05:7300:5b83:b0:386:9ff1:7f7d with SMTP id
 5a478bee46e88-38b278ae184mr35818961eec.4.1798545261670; 
 Tue, 29 Dec 2026 03:54:21 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.54.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:54:21 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Anton Johansson <anjo@rev.ng>, Yoshinori Sato <yoshinori.sato@nifty.com>
Subject: [PULL 24/36] target/sh4: Use 64-bit TB flags
Date: Tue, 29 Dec 2026 22:53:01 +1100
Message-ID: <20261229115314.2458236-26-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115314.2458236-1-richard.henderson@linaro.org>
References: <20261229115314.2458236-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1331;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1331.google.com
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
Reviewed-by: Yoshinori Sato <yoshinori.sato@nifty.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261223103130.81198-19-philmd@mailo.com>
---
 target/sh4/cpu.c       | 2 +-
 target/sh4/translate.c | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/target/sh4/cpu.c b/target/sh4/cpu.c
index f73b63ba87..91278b7080 100644
--- a/target/sh4/cpu.c
+++ b/target/sh4/cpu.c
@@ -47,7 +47,7 @@ static vaddr superh_cpu_get_pc(CPUState *cs)
 static TCGTBCPUState superh_get_tb_cpu_state(CPUState *cs)
 {
     CPUSH4State *env = cpu_env(cs);
-    uint32_t flags;
+    uint64_t flags;
 
     flags = env->flags
             | (env->fpscr & TB_FLAG_FPSCR_MASK)
diff --git a/target/sh4/translate.c b/target/sh4/translate.c
index 5729a757f1..0f43a5dced 100644
--- a/target/sh4/translate.c
+++ b/target/sh4/translate.c
@@ -36,7 +36,7 @@
 typedef struct DisasContext {
     DisasContextBase base;
 
-    uint32_t tbflags;  /* should stay unmodified during the TB translation */
+    uint64_t tbflags;  /* should stay unmodified during the TB translation */
     uint32_t envflags; /* should stay in sync with env->flags using TCG ops */
     int memidx;
     int gbank;
@@ -2177,7 +2177,7 @@ static void decode_gusa(DisasContext *ctx, CPUSH4State *env)
 static void sh4_tr_init_disas_context(DisasContextBase *dcbase, CPUState *cs)
 {
     DisasContext *ctx = container_of(dcbase, DisasContext, base);
-    uint32_t tbflags;
+    uint64_t tbflags;
     int bound;
 
     ctx->tbflags = tbflags = ctx->base.tb->flags;
-- 
2.53.0


