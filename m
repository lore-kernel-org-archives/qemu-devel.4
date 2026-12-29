Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F032606A687
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:55:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nWrnmLZz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVme-0003IU-2B; Tue, 29 Dec 2026 06:54:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmd-0003Hk-6E
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:27 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVmb-00021Q-LO
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:54:26 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-38a456f1491so329955eec.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:54:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545264; x=1799150064; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=SGWzJjzgferG5F+bFC1KpkK60xJ33QeyjcT0sGM8Vkk=;
 b=nWrnmLZz78wjj2kKPMsTj6UXMEerVbBANgPBx4pKaVeBXN7fPkgtAnAOwgMSqJtmxe
 Z4JWBvK2eNaSe0Al0KDDF1QafPtbleql6+3GuttUs8gZu4tDdahgVNjz2vfbT/zeFy3b
 bP8tzzDb58CAbQ/B88J2ZfHMfpuzw3k8e5eOO89OyQCejyHtU7tFDvbzv1qNxhDIPzTE
 72xOeMhsBQ1uxkEdIiRlj7mQQx4e9LS3KgwYvbxGK/wbNhaFWijQnQuMAjcVh0yXfEFP
 7Wv/7pyuBiL8jUinjFzgNZeUWtFJW2iu3pmGPB+k4v9GOi/QqgRGqmZ3MB0lYwLRQPU+
 HMVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545264; x=1799150064;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SGWzJjzgferG5F+bFC1KpkK60xJ33QeyjcT0sGM8Vkk=;
 b=MttmQa69xbqmVf0P6N2zC4+iTLJE/+i0LpGOphuAVBab+GOALoLwe9HctmToBDbzHr
 lC9AWKi2BjRh37no/YQXPpdFwyKaWbe46rASUUkDuN8GOssuyCVjxUeK9mo/Q6KSWr3e
 mzhdbkSIKixtc0mGAEg2IfkkRPf0scW0ZG6hqWXAcLZByCVB/Bn/pPPozwP7yw5khfuL
 Kk2lpNMD8vuVo0FPkg/WVFlPQxl3WgbWfQOWYamcYRt9TZ/V/udv7p/ConIddJxBiJG0
 3Tu+2SiOAlUAT9UJhwTKA2HQmag559mKSJ83zqQXpEUKFBAkMRHe2HVgavsU+zlGupj/
 7aLg==
X-Gm-Message-State: AB4q+uHha2msYl1Y2YBMLyv+Cs8mm8Q7jFA43kQECNpkf+KlA5iokRBi
 cKLzn8NBk/PgrrULQSoE3L2GA4ECzX3jLzSBWBL/PS4EGNVSPXHGHUGDltBP52FIC8dfYnYJMSa
 EeStqlWA=
X-Gm-Gg: AZFdTZfNbCpaSaAEi50P3rzvemEI/uaAz2HHEIT4e5KRM5x9GCnyeg8FNAoLlKWwPXq
 Haz3Vsmtxpw2Bxwjvppk4WFXy4PU/Edl6ovr6wTNuU4ZFMqTFnSjyLMuvqafk9hWXZfirCdDuBv
 N1K+c2auaJ0QDV+M/XY2cu0FKHx5DMol42mKtBgx1rTCrJ+KoVWlvZpPNgR6hnzS9LB6sUDQrOA
 QN+j4DMHdmm2MFTspxOFXHRut3Kh7hj4BHugiWv+Tigl214O85LxtHK4vLqJ0jhfZMZJfEVJcIB
 y8Loq+eRFnCxISTooIELKgFvFuU0Y+cgaF876QEgQV1IpLaC+TfXr03GqurlsHTN7VJMsF3+9Th
 N7dFk41tmkWqg8faoJ6otGL+vTP5MwDw2rtZybpjTnoLpkuFt5qzHkkuECmJXNkFUee/oWhf++e
 2ApZlvt8bdX+KJFanXngaCDkt8iz5eyoaExMs9BbKENk++bU+jjsr1AasBCpwsxK7hbuZ/EfC8v
 JHG8eHzZ4ByPvl/ebtHfRa+zkSzXuEWo/8h52tNnPqXfJHPTZtH1vESmI5SKCZwxaZSQrndidef
 AM5uuTxtWWcD/spfW8QvwjPWVycar+uH6vAOakDS4EtPfwEqQ1S8
X-Received: by 2002:a05:7300:3b07:b0:38d:5010:9158 with SMTP id
 5a478bee46e88-38d501099d1mr10181512eec.26.1798545264073; 
 Tue, 29 Dec 2026 03:54:24 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.54.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:54:23 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Anton Johansson <anjo@rev.ng>
Subject: [PULL 25/36] target/sparc: Use 64-bit TB flags
Date: Tue, 29 Dec 2026 22:53:02 +1100
Message-ID: <20261229115314.2458236-27-richard.henderson@linaro.org>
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
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261223103130.81198-20-philmd@mailo.com>
---
 target/sparc/cpu.h | 4 ++--
 target/sparc/cpu.c | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/target/sparc/cpu.h b/target/sparc/cpu.h
index 3c1ba223eb..4ac6e95307 100644
--- a/target/sparc/cpu.h
+++ b/target/sparc/cpu.h
@@ -742,7 +742,7 @@ trap_state* cpu_tsptr(CPUSPARCState* env);
 #define TB_FLAG_FSR_QNE      (1 << 8)
 #define TB_FLAG_ASI_SHIFT    24
 
-static inline bool tb_fpu_enabled(int tb_flags)
+static inline bool tb_fpu_enabled(uint64_t tb_flags)
 {
 #if defined(CONFIG_USER_ONLY)
     return true;
@@ -751,7 +751,7 @@ static inline bool tb_fpu_enabled(int tb_flags)
 #endif
 }
 
-static inline bool tb_am_enabled(int tb_flags)
+static inline bool tb_am_enabled(uint64_t tb_flags)
 {
 #ifndef TARGET_SPARC64
     return false;
diff --git a/target/sparc/cpu.c b/target/sparc/cpu.c
index 06a3e640f8..36c3dd6942 100644
--- a/target/sparc/cpu.c
+++ b/target/sparc/cpu.c
@@ -723,7 +723,7 @@ static void sparc_cpu_synchronize_from_tb(CPUState *cs,
 static TCGTBCPUState sparc_get_tb_cpu_state(CPUState *cs)
 {
     CPUSPARCState *env = cpu_env(cs);
-    uint32_t flags = cpu_mmu_index(cs, false);
+    uint64_t flags = cpu_mmu_index(cs, false);
 
 #ifndef CONFIG_USER_ONLY
     if (cpu_supervisor_mode(env)) {
@@ -742,7 +742,7 @@ static TCGTBCPUState sparc_get_tb_cpu_state(CPUState *cs)
     if ((env->pstate & PS_PEF) && (env->fprs & FPRS_FEF)) {
         flags |= TB_FLAG_FPU_ENABLED;
     }
-    flags |= env->asi << TB_FLAG_ASI_SHIFT;
+    flags |= (uint64_t)env->asi << TB_FLAG_ASI_SHIFT;
 #else
     if (env->psref) {
         flags |= TB_FLAG_FPU_ENABLED;
-- 
2.53.0


