Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB0D1606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Zm79JCBi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxix-0006qH-8M; Tue, 22 Dec 2026 06:08:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxiU-0005Sp-CA
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:07:39 -0500
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxiR-0008N5-Iq
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:07:37 -0500
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-38d01d7e090so124665eec.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937654; x=1798542454; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BwHVCti2CY6kcAsl2hLGHU8Ois4wC9bSY1afDceqprU=;
 b=Zm79JCBi79PljNPyVgnzohoNcYm7OIzdLAB/Lq7qIWLYehyNLBXqRGnO+4xIjs2Od0
 XQ1ZXhwZfEQti47wNTbs/5/rsIsqr3RG48eTbmcXNMOaCqshY5CDFmw446sQBpu3IHsR
 xVoiR1bYpO0COXLV42ouQs2rgyrejlzYv4/8aQIJuex6nSVI1e3uHuy/VNsu+VtSnRSr
 INoBJCm3GgSOlTCbaYMRxNC14eg8lTif9YwZUmtBz/Oru8HO/hqdlwA8PPNx3OlBQrLL
 Wvz+6/OUwiPkkuvcTpfBHGqzVMIPYWQgLXPNR2eoys2txkI4ZdZFqHNAPOXS3yOI8nGw
 1zvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937654; x=1798542454;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=BwHVCti2CY6kcAsl2hLGHU8Ois4wC9bSY1afDceqprU=;
 b=af0FtdXrcpor2+Z2mjTV8+pNYnGqqmEos/5dZaTkD/4xN5osXXrjq+MRiBV0/IFVMo
 s5qfKxF/T9odqsL0qm2MSXpPIKqLk7/Edm6ZZR85hwSbKPEiTVfAbyUqPXYErHHyiD4r
 TSievyIpNAyCm4RWavbQbOGfn0SQr+Y/4mEpnxhOlQ9b5LGUCPA/6qlnb18btqOMZKBg
 1V09cSws6CbLgMqVcjOCNArYJvljp0yVi/AqnVWnZMFjKqQahwW5L0NTjfTIQgPFVGzL
 z26BedvIJss++qAgH/9K281dhm8RH72wV5QRCy0AyTNM0QP8eViIgb0geohNmKifSfA7
 hJTg==
X-Gm-Message-State: AB4q+uFoqnS0EEp99hyNrGocUuQeCXTGMAfBOGD8lzfODJ9SesFdMsJb
 vY+2KRLVdz+divYCKia7fD8G0axAXrGlReQiwlgF3d4/QlrhcH2PUt5t4+e3sGx+g14Flae0wV2
 EM0L9P6s=
X-Gm-Gg: AZFdTZcWxI0Ro/RzKW3FrhC0ra4iw20cV2CuEH/tBbnez3HnzX1Huv+RfQ4CbIMK1Aa
 EHEPLkWUx/IdUpGiHGT78Tshu2gGAfFhBGAGXroB/uTFhFyrOph5mysDbD4bF/gJh9IwtHbAPKn
 NvVj+4C+BYyqYN+D0SQzwBWGzMvGd8XJuuvFDySbrV5Pyvm+PuzFzUSPxk8kXIqZjv1RZI2Wan8
 52WkrLZXBPBQP4ltxBVXZ/FC8/zwJbK0kZibVd2W6mKosV+itX7nqpq9I8mrN1N+VPe/UMMiu0p
 ZUKOFDirGp1aInU/depVXxY69lKJySoR8d4DpSnE2HhwGqFpB/QR1KFL5wQL+z9oZ84k99UI1h8
 G7bGRCmJ4ZZbccHS0f08Oj8/UTok0IcnM3lnPL3rxi25LE1QeA7j45e0Iwt9Mb9xS/Xykn0J0CU
 i5PwmK8oH+4bq9K+L3zgncy3/B7DEtB/NRLQeAut/dpkWXQh+K97/e3krbvGr8rUoZD3YsRvlQS
 CVOkViKkxbs3xwcCo6iiYjmux/lK/n4TINYCUv6niCYdK69nVcXhMhftxH6vhVffawmV5GsSiLW
 2RMQM6zlLiq6UgCe1uasfBRZciBy7hFQ593FhizjZdTUlahtbeYOSC5dPQYYLH9dZw91wEKAnFJ
 e
X-Received: by 2002:a05:7300:4305:b0:38a:a118:b2bb with SMTP id
 5a478bee46e88-38b278ad987mr2437767eec.5.1797937653898; 
 Tue, 22 Dec 2026 03:07:33 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a36687fsm32552070eec.20.2026.12.22.03.07.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:07:33 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 43/52] target/xtensa: Simplify xtensa_cpu_debug_excp_handler
Date: Tue, 22 Dec 2026 22:01:26 +1100
Message-ID: <20261222110135.3769238-44-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1336;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1336.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

No longer need to check BP_CPU.
Use hit->id instead of a search over ndbreak.
Unify the raising of the exception.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/xtensa/helper.c | 42 +++++++++++-------------------------------
 1 file changed, 11 insertions(+), 31 deletions(-)

diff --git a/target/xtensa/helper.c b/target/xtensa/helper.c
index 7643e97b2c..c3b271e657 100644
--- a/target/xtensa/helper.c
+++ b/target/xtensa/helper.c
@@ -207,47 +207,27 @@ void xtensa_register_core(XtensaConfigList *node)
 }
 
 #ifndef CONFIG_USER_ONLY
-static uint32_t check_hw_breakpoints(CPUXtensaState *env)
-{
-    unsigned i;
-
-    for (i = 0; i < env->config->ndbreak; ++i) {
-        if (env->cpu_watchpoint[i] &&
-                env->cpu_watchpoint[i]->flags & BP_WATCHPOINT_HIT) {
-            return DEBUGCAUSE_DB | (i << DEBUGCAUSE_DBNUM_SHIFT);
-        }
-    }
-    return 0;
-}
-
 void xtensa_cpu_debug_excp_handler(CPUState *cs, CPUBreakpoint *hit)
 {
     CPUXtensaState *env = cpu_env(cs);
+    uint32_t cause;
 
-    if (cs->watchpoint_hit) {
-        if (cs->watchpoint_hit->flags & BP_CPU) {
-            uint32_t cause;
-
-            cs->watchpoint_hit = NULL;
-            cause = check_hw_breakpoints(env);
-            if (cause) {
-                debug_exception_env(env, cause);
-            }
-            cpu_loop_exit_noexc(cs);
-        }
+    if (hit->flags & BP_MEM_ACCESS) {
+        /* watchpoint */
+        cs->watchpoint_hit = NULL;
+        cause = DEBUGCAUSE_DB | (hit->id << DEBUGCAUSE_DBNUM_SHIFT);
     } else {
-        if (cpu_breakpoint_test(cs, env->pc, BP_GDB)
-            || !cpu_breakpoint_test(cs, env->pc, BP_CPU)) {
-            return;
-        }
+        /* breakpoint */
         if (env->sregs[ICOUNT] == 0xffffffff &&
             xtensa_get_cintlevel(env) < env->sregs[ICOUNTLEVEL]) {
-            debug_exception_env(env, DEBUGCAUSE_IC);
+            cause = DEBUGCAUSE_IC;
         } else {
-            debug_exception_env(env, DEBUGCAUSE_IB);
+            cause = DEBUGCAUSE_IB;
         }
-        cpu_loop_exit_noexc(cs);
     }
+
+    debug_exception_env(env, cause);
+    cpu_loop_exit_noexc(cs);
 }
 
 void xtensa_cpu_do_unaligned_access(CPUState *cs,
-- 
2.53.0


