Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19009606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ElrV76wn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvaw-00045d-II; Sat, 02 Jan 2027 04:40:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZk-0000bR-D3
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:39:00 -0500
Received: from mail-dl1-x1236.google.com ([2607:f8b0:4864:20::1236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZi-0007Er-Ag
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:39:00 -0500
Received: by mail-dl1-x1236.google.com with SMTP id
 a92af1059eb24-15ea896ddc8so11128029c88.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:38:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882737; x=1799487537;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=O+ioZ01Py57q/HXE6ak9HKlv6D22fHk2glpBSoKOKNQ=;
 b=ElrV76wnmg4sFa6DmFbk42/+hx4mozvWtGAUnQ9jdvwddnvaTfUqNhibduKvizXPqu
 dplVdn58+AsdsYIprAJcTc1N7ATCso3Ly2sXMBFulFx3iZRqMZ0FYZguYV0h9iFySbhq
 XjeKw8VqfbjrLReG7zL3AjKFY3kUvnKeYesIPfCNgqK0otcyjdccERFQDWq9vEhXio9w
 iS3v1aUw1p/Isu0+/Ak09qBppSNee04BWyQ/IHpMOGA6bEBH0DPJAdscV5CVGdEbb3K0
 jVy7o0qJkTpiD2WggSIc70owVlgG6PJx02Lifm+71adZhvmouqyCiWuqO2+Rbc7Nn0hQ
 N94Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882737; x=1799487537;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=O+ioZ01Py57q/HXE6ak9HKlv6D22fHk2glpBSoKOKNQ=;
 b=o1Lme6Q4ZZCWxZalAm1TJ0r6dewW+alTJ0b29peSHROZoPjm0zUZQV6Dt20RQVSMjM
 1EaaEgWZnbwwDDjSlE+9l024by5+CY1dccdrs3HdwjcnmdjzIEnkJ+/xIVFwHnQOlhHJ
 HrNFIaDjHUoSl7hanycOVwjBiyy/50KUNnu0aAhj1lfv6iJ5PHfPqNvZ/xODjeXweIbI
 LzO5wKk/xRaE+iDviKo3zDtSZGuloGwDmjN8jvo/n8D6WBL8Ts7sPYK/uHmnn9Z6uxAG
 yFvn15SumDTqYCnBh1ICdxkAAOJYQdM5iAU5M9zioJLK9qDk5rk8o9hWU0yxGHkB7RjG
 vI+g==
X-Gm-Message-State: AB4q+uEECkUgLU1geqGagxPkCQ7j0UFgPNZLB+YatLhl7w7M/j9qkcZC
 0B4WOQ1FAMLGm0M+0UhSx7db0wsW71Y4HWaSQEEhF9P8ePGY3aPhvBgSxyONtpGQCnm8ayerEyL
 jcK2T+dU=
X-Gm-Gg: AZFdTZfWY7v+Io+3DbzGZ9c2aPSupz63ns7QHxRt7ocInkjl8+jpK9Y+0txQyDtVZqK
 CfrK2rDJ1xLz8zCBJQ/qCFkWeQTB5889RF3/gcjqz75ttoMBa5tBjm/jO38SwN15myoFxmwfVkA
 6ghLDcXPNttLii+/cfv70+s6Msm+2+FGSg2El+bO2TGmepLdIMwqKDDvsAJwxOe5Vc6PbFVNBYQ
 uuVCrt3hO4RiAj25UytXN9cvsQCmYXEOOQLVnDatU1eFwC98+zN3H7aD9PcJmSrj+/jaTVZpfrQ
 LcfXA8ArauaxHyDePPQ8fIPWYcC13UpDIQ/gFWA0G9ae2y1j7E8cHnnksjE32wv3g51FGUVWJNs
 dIw3tkXecMbjoATkfXPbVKydi6YpyQStv8Gd1Eqo1VORnUKUivEntTNQ29MeTfG4mYtgbZCrLR5
 3Vj3bU5bs3dmMO2LCclyiAps7KK1butT3Dw2zZJlwX25bp3uoPVvcx2Zo091stAF+ht1sjZW+Cr
 BA/cvzmPUxd2lvyjNYQ1r+1vSr8iEMG+zQVxSigQXzeWVh+Xxgm4MYw1OOScacV9MU523bW999G
 ptAO5hnykIvYHAEFI9gmWC30IX+cd4MYZPNmKGcbbMtXxJdnaApV+EmjvJoCpwKcCSXEZD1IBcF
 Y
X-Received: by 2002:a05:7300:5b88:b0:387:4c40:b7a0 with SMTP id
 5a478bee46e88-38b182a9d4amr46754377eec.14.1798882736611; 
 Sat, 02 Jan 2027 01:38:56 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.38.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:38:56 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 78/88] target/arm: Return lg2 page size from
 arm_granule_protection_check
Date: Sat,  2 Jan 2027 20:32:49 +1100
Message-ID: <20270102093259.2313570-79-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1236;
 envelope-from=richard.henderson@linaro.com; helo=mail-dl1-x1236.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Richard Henderson <richard.henderson@linaro.org>

Prepare to limit the returned page size in get_phys_addr_gpc.
So far, the return value is zero/non-zero in the same cases.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/arm/cpu.h | 12 ++++++------
 target/arm/ptw.c | 40 +++++++++++++++++++++++-----------------
 2 files changed, 29 insertions(+), 23 deletions(-)

diff --git a/target/arm/cpu.h b/target/arm/cpu.h
index 779f5122ca..e06e18fe77 100644
--- a/target/arm/cpu.h
+++ b/target/arm/cpu.h
@@ -1302,13 +1302,13 @@ typedef struct ARMGranuleProtectionConfig {
  * If a fault is detected, @fi is set accordingly.
  * See GranuleProtectionCheck() in A-profile manual.
  *
- * Returns: true if access is authorized, else false.
+ * Returns: lg2(page_size) if access is authorized, else 0.
  */
-bool arm_granule_protection_check(ARMGranuleProtectionConfig config,
-                                  uint64_t paddress,
-                                  ARMSecuritySpace pspace,
-                                  ARMSecuritySpace ss,
-                                  ARMMMUFaultInfo *fi);
+unsigned arm_granule_protection_check(ARMGranuleProtectionConfig config,
+                                      uint64_t paddress,
+                                      ARMSecuritySpace pspace,
+                                      ARMSecuritySpace ss,
+                                      ARMMMUFaultInfo *fi);
 #endif /* !CONFIG_USER_ONLY */
 
 int arm_cpu_gdb_read_register(CPUState *cpu, GByteArray *buf, int reg);
diff --git a/target/arm/ptw.c b/target/arm/ptw.c
index 00d1e85d91..8c6e43b0a8 100644
--- a/target/arm/ptw.c
+++ b/target/arm/ptw.c
@@ -332,11 +332,11 @@ static bool regime_translation_disabled(CPUARMState *env, ARMMMUIdx mmu_idx,
     return (regime_sctlr(env, mmu_idx) & SCTLR_M) == 0;
 }
 
-bool arm_granule_protection_check(ARMGranuleProtectionConfig config,
-                                  uint64_t paddress,
-                                  ARMSecuritySpace pspace,
-                                  ARMSecuritySpace ss,
-                                  ARMMMUFaultInfo *fi)
+unsigned arm_granule_protection_check(ARMGranuleProtectionConfig config,
+                                      uint64_t paddress,
+                                      ARMSecuritySpace pspace,
+                                      ARMSecuritySpace ss,
+                                      ARMMMUFaultInfo *fi)
 {
     MemTxAttrs attrs = {
         .secure = true,
@@ -490,7 +490,12 @@ bool arm_granule_protection_check(ARMGranuleProtectionConfig config,
      */
     if (paddress & ~pps_mask) {
         if (pspace == ARMSS_NonSecure || FIELD_EX64(gpccr, GPCCR, APPSAA)) {
-            return true;
+            /*
+             * PPS is aligned, so any given block outside of PPS that
+             * does not overlap is similarly sized.  This is sufficient
+             * for the caller's usage, being larger than most page sizes.
+             */
+            return pps;
         }
         goto fault_fail;
     }
@@ -505,7 +510,7 @@ bool arm_granule_protection_check(ARMGranuleProtectionConfig config,
      */
     if (FIELD_EX64(gpccr, GPCCR, GPCBW)) {
         if ((paddress & bw_mask) == bw_addr) {
-            return true;
+            return bw_size_field + BW_SIZE_SHIFT;
         }
     }
 
@@ -537,6 +542,7 @@ bool arm_granule_protection_check(ARMGranuleProtectionConfig config,
         if (entry >> 8) {
             goto fault_walk; /* RES0 bits not 0 */
         }
+        pgs = l0gptsz;
         gpi = extract32(entry, 4, 4);
         goto found;
     case 3: /* table descriptor */
@@ -566,14 +572,14 @@ bool arm_granule_protection_check(ARMGranuleProtectionConfig config,
             goto fault_walk; /* RES0 bits not 0 */
         }
         /*
-         * Because the softmmu tlb only works on units of TARGET_PAGE_SIZE,
-         * and because we cannot invalidate by pa, and thus will always
-         * flush entire tlbs, we don't actually care about the range here
-         * and can simply extract the GPI as the result.
+         * Extract and decode CONTIG
+         * 0: reserved, 1: 2MB (21), 2: 32MB (25), 3: 512MB (29)
          */
-        if (extract32(entry, 8, 2) == 0) {
-            goto fault_walk; /* reserved contig */
+        pgs = extract32(entry, 8, 2);
+        if (pgs == 0) {
+            goto fault_walk;
         }
+        pgs = 21 + (pgs - 1) * 4;
         gpi = extract32(entry, 4, 4);
         break;
     default:
@@ -587,7 +593,7 @@ bool arm_granule_protection_check(ARMGranuleProtectionConfig config,
     case 0b0000: /* no access */
         break;
     case 0b1111: /* all access */
-        return true;
+        return pgs;
     case 0b0100: /* system agent only */
         if (FIELD_EX64(gpccr, GPCCR, SA) == 0) {
             goto fault_walk;
@@ -617,7 +623,7 @@ bool arm_granule_protection_check(ARMGranuleProtectionConfig config,
     case 0b1010: /* root */
     case 0b1011: /* realm */
         if (pspace == (gpi & 3)) {
-            return true;
+            return pgs;
         }
         break;
     case 0b1101: /* non-secure only */
@@ -627,7 +633,7 @@ bool arm_granule_protection_check(ARMGranuleProtectionConfig config,
         }
         if (pspace == ARMSS_NonSecure &&
             (ss == ARMSS_NonSecure || ss == ARMSS_Root)) {
-            return true;
+            return pgs;
         }
         break;
     default:
@@ -649,7 +655,7 @@ bool arm_granule_protection_check(ARMGranuleProtectionConfig config,
     fi->level = level;
     fi->paddr = paddress;
     fi->paddr_space = pspace;
-    return false;
+    return 0;
 }
 
 static bool S1_attrs_are_device(uint8_t attrs)
-- 
2.53.0


