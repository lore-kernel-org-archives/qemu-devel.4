Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB71B606A333
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZrcqZOlA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxdy-0002zO-UU; Tue, 22 Dec 2026 06:02:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdN-000294-Ma
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:02:31 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdB-00060L-7p
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:02:17 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-38ab8092b33so1065825eec.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:02:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937327; x=1798542127; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=15XO8vX7PvNqVSy0KExcH4fIY2N12u7StcBDx6RFre0=;
 b=ZrcqZOlAJpb8tYYjnEl5/qBrBBRtjGGaZtr8dWeP64D5MJJBauWTi+f30Q8v7u0tcD
 7ROQAGRJAOvmN9MSpo7C4e8HFsgzJhwQLeiGNW7xU5aQjrRNS+PFXfSaj9vKdmKszNAM
 82nCC/Ls/lHrMGRt6UV4uV+b7+7VejdR5Aim9kmL1AByuB2Juq5NLgMGzaG5DlWgImeB
 9HiW6q31XVKtDX2rsp7gpq9E4g0ulfk5VLveWHpMo3FZkCMK2XmE4rOeGM3e/fe0Xsxa
 y774xmsQuUz8b410hGskyRMh00B2eLAZGYpRbaXSWxVz9Jx/cH+PKQ0QtrmrgoXY6Deh
 Fm0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937327; x=1798542127;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=15XO8vX7PvNqVSy0KExcH4fIY2N12u7StcBDx6RFre0=;
 b=pe7EfC7iITWQ4lzNNID7uV823XVsjp1G+JyBbHwOdVqU7d4MYpItWs0yv3HDHqREdD
 zAmourUC7+x37Ajl7lHCdhuA0UTUsCCGtvsN+1C/6ghsOWfSgwmB8paxe5u1w+3R21wc
 MyMwaM1V599CKEK9+hph4BQBET1aruCagBaBjpr2mJrp4dmc53S0YFIem0it43jCSCVL
 emQc6KnHVd7ZnbqcMJzmSYmdd3zZPtO47mB2hIWLS354KoSdIv7csBAPHPdm8+3uwbXj
 JNDkYlJoohA2yfcRWFjbGmsebZUyzQmd7MCvgZIzEm53GAAF1B1+ExL7B+1KI1d7DSEl
 7a9Q==
X-Gm-Message-State: AB4q+uFUeOlSb/mk9lE43jl38GvBNl23yHIsV1ERDBp0lv3G1ImX/u/u
 gNsRz2gSvwbHT6hjthkWarSXiDFfchkvG6uHkrsAO6uDtEKH3KxR1flJw8VBZbgycEh5x0+kPxi
 lTBX9aIQ=
X-Gm-Gg: AZFdTZdNqAsa5wsPnL2eaNr/xOFmEzm30+El72q4JXvI6RaH/cFYX7ekQHsmpzwlHcN
 ZXy3oLtpiaaCmIbCPVnwZ+JQ9pbNnFyf3hPE+1OkhqS5D4cIs7/nwccmXQzoEwC94u06Kb24Kfh
 UwbcE1mOmtEM7Lon1Qem+IGWqz0ojSI18JULGW1r1EmTlDZzylom7V0hEXTIlHAJSp3v4+AS0+R
 iBXRfBAksGtcc8zZQnAe9RYqCPlLumUpHsw7AlhyusvVy7D6SgfvvI5nFR74XVqndxw5ErO/XsL
 z6bYMFk9Ldc94cig/JZBRmCuNGBjuNTQCSRF3Wtj3hM+EHQUqBuypuVu0nJOIZSs3EwxtGdwWuH
 os2moLt6bK8kV9b8JBnwvk53+8xpjtKlqhTIO5s9XNy4iB5pOsIYF1syBvr+kDywoIVRJ+ZccYk
 At9IMmHPx0yotipyNDE0t1CliSHfjpMhN84m8Ufcn5BKpvbHTNIISCrYAscZ4t4Y8Bmw48z3Euq
 lIgEl8AlNlq5EyuO9iSb54GxIqN1iHtVJKqay9l2HeXvXMBfgg8FX4ZVHf3N8I45lgvtBpXD+aF
 xNeF6W15KvDh3S2kUW6Se2jVWwFFhGQ7AySxHwXU3DxiloCd++8FFNQ=
X-Received: by 2002:a05:7301:1691:b0:38a:a854:b6fb with SMTP id
 5a478bee46e88-38b2787ec1bmr2180139eec.10.1797937326458; 
 Tue, 22 Dec 2026 03:02:06 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.02.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:02:06 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 06/52] accel/tcg: Restrict cpu_handle_debug_exception to
 system mode
Date: Tue, 22 Dec 2026 22:00:49 +1100
Message-ID: <20261222110135.3769238-7-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1332;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1332.google.com
X-Spam_score_int: 4
X-Spam_score: 0.4
X-Spam_bar: /
X-Spam_report: (0.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 SUSPICIOUS_RECIPS=2.51 autolearn=no autolearn_force=no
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

Also document usage in hw/core/cpu.h of the members
within CPUState.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/hw/core/cpu.h | 3 ++-
 accel/tcg/cpu-exec.c  | 6 ++++--
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/include/hw/core/cpu.h b/include/hw/core/cpu.h
index cb869595ca..a3c00de9f4 100644
--- a/include/hw/core/cpu.h
+++ b/include/hw/core/cpu.h
@@ -532,9 +532,10 @@ struct CPUState {
     int gdb_num_g_regs;
     QTAILQ_ENTRY(CPUState) node;
 
-    /* ice debug support */
+    /* gdbstub (user & system) and target (system) breakpoints */
     QTAILQ_HEAD(, CPUBreakpoint) breakpoints;
 
+    /* gdbstub and target (both system only) watchpoints */
     QTAILQ_HEAD(, CPUWatchpoint) watchpoints;
     CPUWatchpoint *watchpoint_hit;
 
diff --git a/accel/tcg/cpu-exec.c b/accel/tcg/cpu-exec.c
index 4497701486..74f724ec5d 100644
--- a/accel/tcg/cpu-exec.c
+++ b/accel/tcg/cpu-exec.c
@@ -676,9 +676,8 @@ static bool cpu_poll_while_halted(CPUState *cpu)
 
     return true;
 }
-#endif /* !CONFIG_USER_ONLY */
 
-static inline void cpu_handle_debug_exception(CPUState *cpu)
+static void cpu_handle_debug_exception(CPUState *cpu)
 {
     const TCGCPUOps *tcg_ops = cpu->cc->tcg_ops;
     CPUWatchpoint *wp;
@@ -693,6 +692,7 @@ static inline void cpu_handle_debug_exception(CPUState *cpu)
         tcg_ops->debug_excp_handler(cpu);
     }
 }
+#endif /* !CONFIG_USER_ONLY */
 
 static inline bool cpu_handle_exception(CPUState *cpu, int *excp)
 {
@@ -711,9 +711,11 @@ static inline bool cpu_handle_exception(CPUState *cpu, int *excp)
     if (cpu->exception_index >= EXCP_INTERRUPT) {
         /* exit request from the cpu execution loop */
         *excp = cpu->exception_index;
+#ifndef CONFIG_USER_ONLY
         if (*excp == EXCP_DEBUG) {
             cpu_handle_debug_exception(cpu);
         }
+#endif
         cpu->exception_index = -1;
         return true;
     }
-- 
2.53.0


