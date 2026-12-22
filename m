Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4199C606A334
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:10:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bPAlak7a
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxj0-0007DD-IY; Tue, 22 Dec 2026 06:08:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxij-0005mv-17
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:07:55 -0500
Received: from mail-dl1-x122f.google.com ([2607:f8b0:4864:20::122f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxif-0002b9-QF
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:07:52 -0500
Received: by mail-dl1-x122f.google.com with SMTP id
 a92af1059eb24-1b5ade5e0c1so930885c88.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:07:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937668; x=1798542468; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=UsIYDp08HM/usy+acoj8QSrjSUjMeL6dufeMLbCU+oI=;
 b=bPAlak7a49qExx/dBkqJTkc24YDrLitNJK353l6t0t2uiqVskuZiklD2WZqxjwa2qI
 cSZF8YYiEpMHQ5+Th99H3AX4Oz9rk89QoU6rqq7HMAUXzdaQJlcnesAvx4vx6AfHZCOe
 JQ3O+m3kLkSXHV77wDAmDc9OTaczuWH7Nf0m8xdlmHwUo5Mj9e9jB6G/Wzg9vQnWQPcZ
 oU9cLgU6tpXBpmskJiR8Tygqc+7VHyqGJ7D9f0KRfrWlMWm2lUKW55ZfWUOMDOH6ScR5
 ZOEpl4TiqFqf9ZulzgXezKD7fbhjMTkIetrnMgkfS4bZSm+8fxBAqRpFeS1YEyGSfMmy
 1hxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937668; x=1798542468;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UsIYDp08HM/usy+acoj8QSrjSUjMeL6dufeMLbCU+oI=;
 b=XpHKg8JZpyxHorcQLYQC5gSCgO3QqdMN68ezgpcVbRsoRrjxhpEOsBd3Xr2tsuGMxm
 3vtVDCqJeZOsvYlK7Tp0tw6rI1kukYOc1T6oBautevMimZ0G820U8ZUV832acKdmgPi5
 By47+d2NegJnWC4AsXjV7alE3diR0g/H3V6ZMgXAGdxnDhdj99V/aiouHaS9PH5VyaU3
 wLhYB49RXOgQzNbfL4HqanbVbVHBiPQnhk45LmSwv1bqQbi0egWn0D5o4C2tD4bBEQce
 iXAFyfJh8IIyvX7cX9EzEBw72zWYizAlMf2Lisi/QsiY/jMgN2+/cpuITnODtHqsh/T5
 09lQ==
X-Gm-Message-State: AB4q+uGPDMB0wEpAblulws3sHZ6Jz+maLmjZNf4QYS/LKAx1CF0l03GT
 lQCqnl3QhkVhF0d/4uUx/liNS4gNzGP05+oSowDOpUrI3uLRejYwJ6d5JRzXcNdgia8hc/Wyvq+
 2L1tUhVM=
X-Gm-Gg: AZFdTZebVnoJ2CvYbZo3gHxkDTcbEgj0CbgOiQlIq3xFDbpZhgD4m7ewlo/g+QfNmXs
 stP6Y1m1klcwxrBX80ljLGL3xJ3RLd16nyZJa26yt7QeoXlm2CVfxZiinowtWme+5YoG1Y0sG+N
 umghTQIjHgr9M/QQUuSBSnAgyfH8QqIpi0rympmNs/S5/TGEjtOZ5CTxw5ack5/SsHQE7KCeRDv
 3TEwMcXTSYkKe5XKzfcgqJ8NxuO4siSd8oKiPcmT/1QDopSKdzXXCfv9cYWxkEwifSCMCWrStZ8
 tSl4aU4XZ89X7Ya0BUGAHz/Cpwkf0DHmRK+VnoEwmKTyoRqJR/fuZK/k2mrh0/1f59l6DXeM9tK
 mbt39daEPrDeMwLrTWK2vknLFGKurxQ7E3UdKD6RHor278cDxJHvczWhlcKmqffPMr9SyAsqcb+
 +oDND/Rlq4oGh2hFQgnyPFGi4O/BQJaR7uMiSGzHv7lC5hbvJ4N2vhzfPbn0EtaRLw2F/McKQol
 u9jSb5kcEbQOqZY8Zm6eVJpYKqY1iv98JbeGxTX6YcFIipQFiEoUw/P1YcuVeSbPuJNRdAlb7cf
 hlcU3IulsTSiHXCM6+P6S9Wa+ZqBtWpynNbOcYN6Cc61cv4svMF8xpU=
X-Received: by 2002:a05:7300:d507:b0:38a:cb9a:8a8e with SMTP id
 5a478bee46e88-38b14813eb2mr2282196eec.2.1797937668124; 
 Tue, 22 Dec 2026 03:07:48 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a36687fsm32552070eec.20.2026.12.22.03.07.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:07:47 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v4 47/52] accel/tcg: Move ALL_MMUIDX_BITS to hw/core/cpu.h
Date: Tue, 22 Dec 2026 22:01:30 +1100
Message-ID: <20261222110135.3769238-48-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122f;
 envelope-from=richard.henderson@linaro.org; helo=mail-dl1-x122f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/hw/core/cpu.h | 1 +
 accel/tcg/cputlb.c    | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/include/hw/core/cpu.h b/include/hw/core/cpu.h
index a12f1f4cdb..bd1dce2e59 100644
--- a/include/hw/core/cpu.h
+++ b/include/hw/core/cpu.h
@@ -207,6 +207,7 @@ struct CPUClass {
  * Current maximum is target/arm/.
  */
 #define NB_MMU_MODES 22
+#define ALL_MMUIDX_BITS ((1 << NB_MMU_MODES) - 1)
 typedef uint32_t MMUIdxMap;
 
 /* Use a fully associative victim tlb of 8 entries. */
diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index bbfc8c40f5..f2844aed50 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -69,8 +69,6 @@
  */
 QEMU_BUILD_BUG_ON(sizeof(vaddr) > sizeof(run_on_cpu_data));
 
-#define ALL_MMUIDX_BITS ((1 << NB_MMU_MODES) - 1)
-
 static inline size_t tlb_n_entries(CPUTLBDescFast *fast)
 {
     return (fast->mask >> CPU_TLB_ENTRY_BITS) + 1;
-- 
2.53.0


