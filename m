Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E325C606A682
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:55:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FnDH2LMV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVlz-0001MU-4A; Tue, 29 Dec 2026 06:53:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVlx-0001Fu-C9
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:53:45 -0500
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVlv-0005j4-Np
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:53:45 -0500
Received: by mail-dy1-x132b.google.com with SMTP id
 5a478bee46e88-38aa699ce1cso10388188eec.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:53:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545222; x=1799150022; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=6RynDl62Ucp54z6ZsZpLPIOySg3lHj7kHP+x4NOfMi0=;
 b=FnDH2LMVTwi6G16wUVGnuvqhYFthm4GaCthBBF+jYoWpeO+lC4JiHCmnpbTwtZCHp+
 fITU++ZKZSa3UFHTs8EnjgDIpuS4Ss4KxSswydIa/mA8/cgnxVN9Kf3CQg5nQfzZPSFA
 UbA+e95k5qz7nZ6/cqOv970ALANRPpu5krXP5YnnC1XRyIh3v9HOQxaOCyEUff0Oja1t
 0H5gIwx7tcNlrDuet8ZKENfnp9Fi5A8O1hLU1J/BvkxBjVgjqvf/yBj24kygJ4HFhiYT
 ojNStmdFwdz+pefPuI9w0KTMbzC3L9hj/EuWyNRcSTGWamJm00h1MyD14jUajEkGLbqJ
 emFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545222; x=1799150022;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6RynDl62Ucp54z6ZsZpLPIOySg3lHj7kHP+x4NOfMi0=;
 b=NzHqqmazZS5cIYepW/mEifGYib1/51rZ88wJfUJsdlBwmMhrpWzBvTYBk3NYDpUYHA
 3Zfm55cuDeMXhJmoK+QA6IDVTVBhMaM8w0QKBMabTXg2Uicf1QW6X1ggsmHmj1yhr0g5
 /m25bA+y6YQmypztRaPsfoQbKw4Vv5P3hxFBqmY8YoCI+duBvhEqSuNZ9B4rgQ1QqUtd
 4EpZkxsAO1p9jGnuKo4IEzD/084Y+sHVLQpTXCLEKcwJCF/j7tLrc5KSxL+972rbuepL
 qo6s4mj+wheALZSBQsjiaLgDYiq55/mkVCZt6eqacFhRDt4C1P6JLW1S1crRgCC1m2n5
 lyKQ==
X-Gm-Message-State: AB4q+uHfF7F8nYbhPc9++jLzVoofChUn46aK3Ff+SS6NVJIlP/NsLWvY
 ZQSGYW3c7jQ2AW9rNDvxtHkOxHk7ZlSATjg7kRlLToYG+BMo2tzxnI3lIqaBfSZ2YNaYC2pRUOf
 hgnwv/Bo=
X-Gm-Gg: AZFdTZcTxvDWC3Wh8v5VfBQNat4rpBXECFpigilzKOo8cCnwm0fckrxHVeLNREHtwK5
 stGhdrxJSqNmqK4XkMiLAVxBWfTsP+nxtJlmC3S2yzSI1x9hGqu/BHWTKhtxix1ShHp0zChviQ/
 3wUohLEWs1LTmPIYU8pz2Acpj1I39MqzFvzN9wBUAm1QoxpnoaZPv6KByETdrz2M+m+G6jGo+3l
 bQKvA/wcTPsiltLHs0PcZxu5nsiz03hYYFsvKUMK2u8iNUtwPIKiF9qqvW+r1Wi3/3sbHzN4/GT
 D9T9lVFfvHGD1nhSuzDVn+nHaUncNB3lD0F9OBq7B341eiXZ7TWCJze77PTeyycQI4Ed+07THg+
 7sjU0thG3+zFw9/h+v0aPrxtPFAQHm8u3NDaYjLTFQftovN68hzPW/fLHEWKGapU+jczNClJMEk
 9lMe4PSnBjrApTg8k5RsinHZX5mPVQqrU2fd4Ys9sObAkCY0nD4WX5f4f0z6HW4eSndLTgAJh01
 z4RlbIHSvmtWIXh6B1fALoIsgo/40gXGJHJBl4qCD25Rc72IV9rGldXg65k84JhdtntzTYjpKA+
 9WxAohjrV/Ajhe4E6xNLrdJHCHAwEcNpPamDQhwW/+15iM0iFJZx
X-Received: by 2002:a05:7300:2d07:b0:38d:1698:8bd7 with SMTP id
 5a478bee46e88-38d16989053mr27471998eec.23.1798545222261; 
 Tue, 29 Dec 2026 03:53:42 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.53.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:53:41 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Anton Johansson <anjo@rev.ng>
Subject: [PULL 09/36] target/alpha: Use 64-bit TB flags
Date: Tue, 29 Dec 2026 22:52:46 +1100
Message-ID: <20261229115314.2458236-11-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115314.2458236-1-richard.henderson@linaro.org>
References: <20261229115314.2458236-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132b;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132b.google.com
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
Message-ID: <20261223103130.81198-4-philmd@mailo.com>
---
 target/alpha/cpu.c       | 2 +-
 target/alpha/translate.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/target/alpha/cpu.c b/target/alpha/cpu.c
index ae18405ba6..38c073977a 100644
--- a/target/alpha/cpu.c
+++ b/target/alpha/cpu.c
@@ -44,7 +44,7 @@ static vaddr alpha_cpu_get_pc(CPUState *cs)
 static TCGTBCPUState alpha_get_tb_cpu_state(CPUState *cs)
 {
     CPUAlphaState *env = cpu_env(cs);
-    uint32_t flags = env->flags & ENV_FLAG_TB_MASK;
+    uint64_t flags = env->flags & ENV_FLAG_TB_MASK;
 
 #ifdef CONFIG_USER_ONLY
     flags |= TB_FLAG_UNALIGN * !cs->prctl_unalign_sigbus;
diff --git a/target/alpha/translate.c b/target/alpha/translate.c
index 605f9a2b79..e3353beabc 100644
--- a/target/alpha/translate.c
+++ b/target/alpha/translate.c
@@ -48,7 +48,7 @@ struct DisasContext {
 #ifdef CONFIG_USER_ONLY
     MemOp unalign;
 #endif
-    uint32_t tbflags;
+    uint64_t tbflags;
     int mem_idx;
 
     /* True if generating pc-relative code.  */
-- 
2.53.0


