Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA2C606A683
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Sn6r82RW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVma-0003ED-R0; Tue, 29 Dec 2026 06:54:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmY-000397-1p
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:22 -0500
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmW-0001Ck-Gd
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:21 -0500
Received: by mail-dy1-x132d.google.com with SMTP id
 5a478bee46e88-38ab327ff1bso4036567eec.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545259; x=1799150059; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=JpHw46kPpi8GeDaoNnf+nTmhbay/yA0Syu7YfVQDEGk=;
 b=Sn6r82RW7noQFaeT4z5ybOwVv48w9awjR/cq/75KJnv8ldrfXaow0TB7BYj75bn3lo
 XofAXkGQEcLtHeh8M+dqn+uDCa1ZGeo304lcrq55t2Eh4kkaeN/yJa5uWzaI9K7393GU
 3VbFFpr0DRyoOykpuR2cZ/W8ppHADlzlgUUCGOoI5v3sqRZT8aBLZdnprbkSY6mcImtK
 6i6d6fXxe+onzpO3ez5Xy6N347IaASSaB9Pw4YSWSzj55KE7PH0bVaBWVmq1YitOhujR
 ib++RnmsgEQp+h1hbwZvbkfjHv8s0GXgCrR53W8+EbEFT/LKCkPXISgiuW3mlc60N8lS
 6Pxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545259; x=1799150059;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JpHw46kPpi8GeDaoNnf+nTmhbay/yA0Syu7YfVQDEGk=;
 b=Dz535IPZ4SfxfUPQxNu7vBGCIfordaLsCOhtbvYgKzPp/cmgo6hbCeBI4iOMsqZuCI
 Lf3MlZYZf+yMVIAOehgXbXsABEFldu+i1+xMkYKKKCcGoO7Pa5E7z/aj1DRTRUO7jGpz
 N2DYhhgpScRLb3L6z/9bzwMwpXSpWko6V/oGTS4kv5jA2F6Cvhm0CIFoDo6DFH/99xG2
 RciuMeRRGMKm0VzHE6pAjRXfl3xrwW053DWTI6eTJfvzy6WBUhByKN5KxpOT30jeVlc3
 5DZyevsGbNI4dDTLiCqFYa7ikh1Q3UJv9T2gZE3A8SQM4JlvSgWJIcV7wuuG9chABW0B
 fTmw==
X-Gm-Message-State: AB4q+uEFUG+swvn4rNajppK0J/8lCicCQxjjeo7OxTZOyXF3nWIWvffr
 XWAVqR+nO5wE9Nx5UQLZilbDWhNsT1AD3ka6AFuJL5TdqZA5EOnjIkZe5/JSOg4SjDmbbFg7IVA
 /HwfRtKY=
X-Gm-Gg: AZFdTZfvtJvhVREB5j8wQ8TZOHaGJwJVFSKEAcumVfEMuG79fugqREizrWA3IA2CMFe
 Na3+6Wo1qT3venREFnI2Mn6DMJHdmvWvdLNXYAb67hs6Gn7b8mr4dCIM8W/I0ol7UQG+axil2eo
 2rbmBfkiLjlA8VjGwSiQoiBP5M3Qhe89I9EVX5o6nazTVDGiOBCmxLUoOObrYyOQLqkGou/XXqt
 PJzUkHoO9YrmFHSvnxqUNwr5mn6sLMX4yevYeSp4e4+L0ph2gytOpKCpaNNhVYvtX3J30tWmf1F
 8VjDW8V7qhNHrNLFa4FSAHm50GHyQDONc0z5QEIRjSlcRbQkGlc6xxb1Rv0XsFrKP5UkueORTi5
 tGf1ESxvjVUFs5CYwTO/0Jwpsl9XHZ6IvM68HS4bFJmSRlYziB3kIx942gTkv/3HPbf2hLR9Snj
 rjc1gzvABplBtmwZmTwTjMvmN9iFYO4OF9bVoFfMWRFi4AVOPZCdMQCY7eXvEDS4/RrymxGNfIW
 jep69Na0hh6yDkYClriP90jjze3+sWPSsJzYGjxRz6JIp3UuNhpRHic0I2qfEQa66Y9xOInnwon
 05+Uv5tb5tiMT13uedhyNIw+VnDF2S2gKk8WT9DUoYwoA2Hkf3Mz
X-Received: by 2002:a05:7301:2f85:b0:38a:9ce4:6c9 with SMTP id
 5a478bee46e88-38b27905209mr39566458eec.8.1798545258858; 
 Tue, 29 Dec 2026 03:54:18 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.54.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:54:18 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Anton Johansson <anjo@rev.ng>
Subject: [PULL 23/36] target/s390x: Use 64-bit TB flags
Date: Tue, 29 Dec 2026 22:53:00 +1100
Message-ID: <20261229115314.2458236-25-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115314.2458236-1-richard.henderson@linaro.org>
References: <20261229115314.2458236-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132d;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132d.google.com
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
Message-ID: <20261223103130.81198-18-philmd@mailo.com>
---
 target/s390x/cpu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/target/s390x/cpu.c b/target/s390x/cpu.c
index 7e2aa98063..f339baa775 100644
--- a/target/s390x/cpu.c
+++ b/target/s390x/cpu.c
@@ -319,7 +319,7 @@ static int s390x_cpu_mmu_index(const CPUState *cs, bool ifetch)
 static TCGTBCPUState s390x_get_tb_cpu_state(CPUState *cs)
 {
     CPUS390XState *env = cpu_env(cs);
-    uint32_t flags;
+    uint64_t flags;
 
     if (env->psw.addr & 1) {
         /*
-- 
2.53.0


