Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C86606A682
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:54:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=N3vxspuN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVmE-0001tN-GM; Tue, 29 Dec 2026 06:54:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmD-0001sY-0I
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:01 -0500
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmB-00076u-Fi
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:00 -0500
Received: by mail-dy1-x1331.google.com with SMTP id
 5a478bee46e88-38aa42d64daso10366285eec.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:53:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545238; x=1799150038; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=tT0jiWatIpRuLZKDZ9NIhuJWiQr9sC6uHWYE2vhfJfg=;
 b=N3vxspuNllzEa5UOFiAAZHsV5VFGIR03Zs0qnvAkFiZqyEviDzenNmyMX4X1o6K9lt
 zccv6jvpP+C4c/3wa/Pm7BG9RwVbqeb0pTNyLL8R/WGGf0WdHHieNO5yNd4EEY4yu0WB
 5/T6tVp+ZkdTQXx1hE7znaL8JpiinTVuKMD5Pii3DSu/P9cDWgxtNTJ2DSHF34tCumS+
 hwmbEJPfpKQvibNKgYDhfukBnhVcz8ZmV9Bb5O8T4PSjOXDpGkB3ZpmkEZ9F4xysXNHr
 M22txxZR3sugp5aHniAwtqBdBnKvPsN+bLRHCEdW158+c7kFPGuAi+5o7e/VShCxASRa
 OSkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545238; x=1799150038;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tT0jiWatIpRuLZKDZ9NIhuJWiQr9sC6uHWYE2vhfJfg=;
 b=FC7l9SP36rdRFje8roPtOrmcPrmGdXK6jKUiOM5KhbFZ8uZj/Zq9HldPaUjpjlAJRI
 +wFMGjll9mDpSq7DEFzm1EGeHYOYDjE8lfWnOySUhFbXPORP7yGFl3tpMHI2Cw54Sm8q
 cgfFbysKOPJJ92c5w9jivT2ErwY6UXd5Jsk9tDiMR6NpwdCngFnLlU3IFY55eVvarUpN
 YVLjgwGtoAwd4v+xNCXqtyBeeaemPt00kTZ3Uw0cXwB1R8vdHzJCQwZgvWK9ZVWH6Cok
 fxc/N0ZPozCl7QQBHgCxzaTTFEWebVrZWXCL8BZIM5s7xG15agMv7lfF+uMkTG1q7meJ
 1Lkw==
X-Gm-Message-State: AB4q+uG7Y8iaPdRax3M9n3FnspTzkR+1qblXLPV1QqJDjXtGSPUKa8p3
 mOVZVRDmef/MYa0Sr4mPV+IwsGFC8pZfcbgM753etF64tKCWjALsjauS1CsjXEgKXbswMVibVSB
 +Idw6CdU=
X-Gm-Gg: AZFdTZcS8DtJ1Dz8cQjRg19QfYUGc2vVSi0sPcPKpl0dwgD+P7oa1vn/F9MeqjQZA/s
 fwVwK3O04AyPf3KkWwkaYIOjMkSWXXH1qgJvp4rayTk16+jpVjRmfAAZBQ2qO/ACScIfHK9FnCU
 nFr0+aKkBOXHnYQ3jhsvjxP2fdW4XjWwWvzpjrcuIdERTKc3u7oDX2ptJehNRtDECyk5Ur7U31r
 kIexBPD9/lw410itlWTeS1oU18ddZn62L5c8soyjKnmf+M2O/WfxPxKhlFcyh0LEk2je5ae4qyr
 prAmS8eECU8VFd4FfNX76w8qo//kjFdhlSDJ+HtaffblK8GVeILfxH9Ax0tk+ODVYLB+wzDNZm2
 9ZqVkQo0eq/aMVLmQWPJFeE5vYfMMbPRIOlVP4BdgVieM3OkWZhdJqjFwCLq2TpVIkk/NllmrY4
 GBogqg5pJwlm5I34KIUfwS2zBES59hqVfZBOw94G9hKFKtp2wUUrm7mcvNLBPkgIggYeqDu4mJG
 6bl/0LFC+ATPEuV867X2lmQcoeAjToVgfNN+ZULf2dFfuaR51qXbs1/EC9ePW4mPeP0RWOOd+Ph
 1lzDqX9JxQC3Vm1NlSMSzPF1j0aRUzE/mFr04apbEoFAWL8dSUzm
X-Received: by 2002:a05:7300:7486:b0:386:a8de:2bfc with SMTP id
 5a478bee46e88-38b182d1fc9mr32375906eec.6.1798545237717; 
 Tue, 29 Dec 2026 03:53:57 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.53.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:53:57 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Anton Johansson <anjo@rev.ng>
Subject: [PULL 15/36] target/m68k: Use 64-bit TB flags
Date: Tue, 29 Dec 2026 22:52:52 +1100
Message-ID: <20261229115314.2458236-17-richard.henderson@linaro.org>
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
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261223103130.81198-10-philmd@mailo.com>
---
 target/m68k/cpu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/target/m68k/cpu.c b/target/m68k/cpu.c
index abc93e04d6..13f616d369 100644
--- a/target/m68k/cpu.c
+++ b/target/m68k/cpu.c
@@ -47,7 +47,7 @@ static vaddr m68k_cpu_get_pc(CPUState *cs)
 static TCGTBCPUState m68k_get_tb_cpu_state(CPUState *cs)
 {
     CPUM68KState *env = cpu_env(cs);
-    uint32_t flags;
+    uint64_t flags;
 
     flags = (env->macsr >> 4) & TB_FLAGS_MACSR;
     if (env->sr & SR_S) {
-- 
2.53.0


