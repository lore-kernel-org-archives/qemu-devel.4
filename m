Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B42B4606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:56:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KgB4hoKg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVmC-0001rr-7R; Tue, 29 Dec 2026 06:54:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmA-0001lY-7q
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:53:58 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVm8-0006tx-Np
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:53:58 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-38af265f23cso13592731eec.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:53:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545235; x=1799150035; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=oPkki+NbkIUvBROZwD3lBspumj6pvzkchyF2qXkYSR0=;
 b=KgB4hoKg1OW5NrdHMnj/oB3vjjFkaop4AVQKc/6ZDBHXYPVICUzVNnR4Z2bBgbE/4Z
 uo7xJo7rQMkouiBz+dXEQxYrzgb08jC2R+5s+QrjJtCdsVKNHNmeSw/8PQ6pn3ortK0v
 OXC1w6rE2xpNdAj8JnogBJsUBkId/GqLjN99FNIma3Ca1Xjvyhs43S9YkqSHmBewzCdb
 DqO4yn4Gfg7Hm6al/amhNgVvZyEy41lI9FnWsXhJIoxb5gP+1GG2B9M30YWSVeTdmYKc
 7RU9rnJhYLTW2GitigCUo2gqKmP/EXWQQJrm2LIwSYg5V1dEZBA5RMkXMSPy4IvssnFB
 hzUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545235; x=1799150035;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oPkki+NbkIUvBROZwD3lBspumj6pvzkchyF2qXkYSR0=;
 b=fCSxFhP9kgqLcDVYOunMmbfUVWxBGvMTYosxsuM0nYigBrdli4o2eyo6aLKDaHJm30
 Nf8gFTZJC0DhnNcikyVr86/dKJdyFnlhINORFJy+qov79KTCfFS/FAi1l+FEz/0Va28I
 bcjTbrUMwb4aBmbAZXnlxVmCFMSN9ZbajdNsnxL5TD5ddtc7aKvKmKwRvccyIkCuWUK5
 NiEBtnq5Gf77B8umGtMqwFpjol/0BGZXvMKARbfqktXwbeT4rWhm6fMy/L9kkBcqMQqR
 ec/hBvJlVh1AVjKAsdHaHWTV2Wl3Vnq4LhEp/mf1k4nMLNH9nb856uKqG+R9gP4DY+AD
 +1/Q==
X-Gm-Message-State: AB4q+uGvhD3tPqnAxl9NFg+XXLkmz4jl8hgN1E2SEKPNGApXnRB/MKgs
 v8q5FL7A6ZMtnHJaI1pUqo9up7wOOl2iUZLk0oTzyVl0n7E0D8Q0/p5rvZ3hwrKrlfesU29oj+T
 oCrsbpO4=
X-Gm-Gg: AZFdTZcStbxh4JACEzTXdofVneowVnWSULq3Le/n/1np/7/OWU9N676w17NPx3ghOGI
 nLiDF06Jc0XW67tkV6RZG694dTHouG8T3HrLM2PjLPN2xQ1M7RvrLBG0qu9sHgvzrnIS7jceQRP
 G4m7EUcLxaibPZMPIDcvm822+UY5Z5FpOmhHr0/ovgK9nofrelcH2dhBZc1LGBAx9f1NS/0X7jy
 uGMsKttvnGfm6Irn2/dobnPfJqjTLw4hngr8hjfhWq6z73C9Lq82L1GKrMjjultn/nwf9kVkWXq
 PgmPh38ZHA1D2gs604iNofawMha9LTmgcEF8YxgMDg98bnch12umoNNWNj/cfGu3DfbVxVYoqTS
 /8OaOa044rMWkL/U/MPC8Obdony7zKAXy/cCJ+uNYYOQZbgsJEWFE7Lm4lNEhGRYDpb9VsW0VE2
 YClUvd7P3YRNmDymBXtlzEpBxyVItC0VOy2kUOls5MYYwtQA21ntKN7P7E2Pr2wC+OJ3X4J9Tfu
 YKkTHACV3pPpABUidKqQDmTcLJl5GBaXLwY86oAuuTaRboJ8tsHZIsuSdzqiCgKp+GHbnKT/Tdv
 Ry3GkhRhaFYTQ2aN4j5A1T6/zTb718mo1B7TTvvQDoF/TYrvIT9r
X-Received: by 2002:a05:693c:8844:b0:38a:b414:e22c with SMTP id
 5a478bee46e88-38b18357f2dmr25260129eec.14.1798545235155; 
 Tue, 29 Dec 2026 03:53:55 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.53.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:53:54 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Anton Johansson <anjo@rev.ng>, Bibo Mao <maobibo@loongson.cn>
Subject: [PULL 14/36] target/loongarch: Use 64-bit TB flags
Date: Tue, 29 Dec 2026 22:52:51 +1100
Message-ID: <20261229115314.2458236-16-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115314.2458236-1-richard.henderson@linaro.org>
References: <20261229115314.2458236-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132e;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132e.google.com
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
Reviewed-by: Bibo Mao <maobibo@loongson.cn>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261223103130.81198-9-philmd@mailo.com>
---
 target/loongarch/tcg/tcg_cpu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/target/loongarch/tcg/tcg_cpu.c b/target/loongarch/tcg/tcg_cpu.c
index 987d975a85..0be820131c 100644
--- a/target/loongarch/tcg/tcg_cpu.c
+++ b/target/loongarch/tcg/tcg_cpu.c
@@ -221,7 +221,7 @@ static TCGTBCPUState loongarch_get_tb_cpu_state(CPUState *cs)
 {
     CPULoongArchState *env = cpu_env(cs);
     CPUSysState *sys = env_sys(env);
-    uint32_t flags;
+    uint64_t flags;
 
     flags = sys->CSR_CRMD & (R_CSR_CRMD_PLV_MASK | R_CSR_CRMD_PG_MASK);
     flags |= FIELD_EX64(sys->CSR_EUEN, CSR_EUEN, FPE) * HW_FLAGS_EUEN_FPE;
-- 
2.53.0


