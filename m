Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E741606A330
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:54:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DmYm9MjK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVm1-0001Un-Md; Tue, 29 Dec 2026 06:53:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVm0-0001QW-0f
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:53:48 -0500
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVly-00060l-Aj
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:53:47 -0500
Received: by mail-dy1-x1329.google.com with SMTP id
 5a478bee46e88-38ab8092b33so9498590eec.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545225; x=1799150025; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=iiGxm1vTLrRY1QOFzbfa2p1FabjJfIyUTjNJwvoth50=;
 b=DmYm9MjK7yZn5Cvh3HtBoXRCHUVRgKUOuGK2gsWUF9sV2eYQBUS9FOLVTicG1hwQRX
 yS19XIW4kzPL5IWc2f2IgVDJtY5fGK7EEqd8paswm6byzE9x+2s5qnupiKoOP5Ym4Rys
 pE1J86Bd3Tf0R2VMvgePBzIFhMRhupYoReDnsqaKURMF2JcRFI7hX4hHZft2SFdxfaQM
 pYWYxopf0G7tLMRFr0PkLrFOB8PNMCz6OQuI+xiPIy3IoOAWHdf9FN7k2yHGLZ6/PWpn
 4kv3hR+UWVHLPO15bbzP4nu7cxrg8SJ/Fw+l3a1v/vHFkjfhnqsnfEx/H/tYvy6a95uK
 ylAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545225; x=1799150025;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iiGxm1vTLrRY1QOFzbfa2p1FabjJfIyUTjNJwvoth50=;
 b=q1uq7LYUqc1Ix/kQKnFdVbrPuuEOqv3YSZkD/lJgFtEFqC20aQgo6ywjSco4Cpyyg2
 Mvig229v+irBusC3pyGsu3eIWZ0oL5DPDeewnmQ+aoe/9mrsz8X92AfeGv/wojC8s79i
 r86gGIUqWjBKla2U7tlzeMVtBwW7ERfCQhydPhgtKxLDIxQ7bJXb1OnDqjIRz+2o6r5J
 8S//bGqAA7sr8UPNq89Fro3LZ+FPBlohWJjTBpYSuG2G99Au0qEHyR87I7RfShN2Yxkr
 hL1qNCi1Ncow7Kf5OvMIYTJ4yVyPrxJk2vHsAXBGW97aVhg9TdCMqjLgUicFhhDekBLO
 1pAw==
X-Gm-Message-State: AB4q+uHD68zXBGC4yimm2kRcLKnxkfs4Af77MUPmwlfbrFowD/youbCg
 lWljTuig8SsA/Rv33K/fZ94BrWRtjMnBoLbbBFRbgGYuL503ABMA1xcvDAwCDVxLVEQ0ngc4wO1
 MbGvXbI8=
X-Gm-Gg: AZFdTZfLAI1rpLTBndVPIT4/h0/zhEABMO4H8bnTlBErxN4BmfR9Tb6A28bxKuh/djH
 LQG82jcnUNrBxQsSsYyrJiL7oAndvIgMS4z8eCp62thp1BkF5I+NVTJcjMxtJkTmX4ZxdZql2pU
 jZH3Auc8IcnB3eqP8BpgH1gv7cJCpTGKjpgtBk7x59JI+9JnUfGwJBbeWtc3HrQ43dYuCb+EkzE
 ej5axIEyMWlfx44Kvp74jK4a4mzxkBRcbYtMe8WPMC0tW+vD4gX8Y7WxkWWpMJR0dxkyeiadWBl
 pHu+ZQB8vDr4UE7AtNyzUEREB2VYIeENY7tj/myHkJVHL1vOQRrB2yqDDu2HnqaOdYGYEPio1YW
 TF6pMJ4Krm0WW9ujgywLMt0JMV35T/rXdyJ/xqSr+URbMQ0SBZ/CpxJ27yEuVM0vsCtC0Ffndvd
 DjBVEM5+7KfuSnVVZlN12FtQPxwMj0txaYt2ASzxTu1m9HX7WpnkUmVuL6X7GvaexX+vx1iNfYF
 ay9jDkhO7V5HOi5nm7LidPC5Es4CpVgGsOwnEZeY0lc+kRCr4VMKTNB47/GVRH9GPYYDrCJ4KFD
 f/ceRwOIToXzieCnfCwCbr6nHhrSqvZN3ng/K8gkm81g2kBvBhWR
X-Received: by 2002:a05:7300:4349:b0:38a:ae80:a496 with SMTP id
 5a478bee46e88-38b278aff55mr31616869eec.12.1798545224817; 
 Tue, 29 Dec 2026 03:53:44 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.53.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:53:44 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Anton Johansson <anjo@rev.ng>
Subject: [PULL 10/36] target/avr: Use 64-bit TB flags
Date: Tue, 29 Dec 2026 22:52:47 +1100
Message-ID: <20261229115314.2458236-12-richard.henderson@linaro.org>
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
Message-ID: <20261223103130.81198-5-philmd@mailo.com>
---
 target/avr/cpu.c       | 2 +-
 target/avr/translate.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/target/avr/cpu.c b/target/avr/cpu.c
index 4bf45bc3cb..833a16a6ae 100644
--- a/target/avr/cpu.c
+++ b/target/avr/cpu.c
@@ -59,7 +59,7 @@ static int avr_cpu_mmu_index(const CPUState *cs, bool ifetch)
 static TCGTBCPUState avr_get_tb_cpu_state(CPUState *cs)
 {
     CPUAVRState *env = cpu_env(cs);
-    uint32_t flags = 0;
+    uint64_t flags = 0;
 
     if (env->fullacc) {
         flags |= TB_FLAGS_FULL_ACCESS;
diff --git a/target/avr/translate.c b/target/avr/translate.c
index 3c57606097..6a4e36f326 100644
--- a/target/avr/translate.c
+++ b/target/avr/translate.c
@@ -2660,7 +2660,7 @@ static bool canonicalize_skip(DisasContext *ctx)
 static void avr_tr_init_disas_context(DisasContextBase *dcbase, CPUState *cs)
 {
     DisasContext *ctx = container_of(dcbase, DisasContext, base);
-    uint32_t tb_flags = ctx->base.tb->flags;
+    uint64_t tb_flags = ctx->base.tb->flags;
 
     ctx->cs = cs;
     ctx->env = cpu_env(cs);
-- 
2.53.0


