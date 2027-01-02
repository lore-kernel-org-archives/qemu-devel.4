Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2440A606A683
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:45:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qMdDIG8d
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvd9-0008W8-H2; Sat, 02 Jan 2027 04:42:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvd4-0008OF-33
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:42:26 -0500
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvd1-0001Fg-Fn
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:42:25 -0500
Received: by mail-dy1-x1329.google.com with SMTP id
 5a478bee46e88-38aa699ce1cso15912031eec.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:42:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882942; x=1799487742;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RJ7FnC1j2VerFNYC78TIVNjQtKDx3xjh5HMxpFv7ns8=;
 b=qMdDIG8dt+N+JDfPq4Psb4/S2ABmq37NF/zbl/XXWzlP+vnYdT8OlbaSc80s6Gau9h
 K7OmpsxrGEGO9VA1Zs8a+QbddNsJMCkdikwx8d9hXokaOoiin4TBLOFd7LPjuNEtBh/f
 jKwwCsHYJNzJhlUObO7scVmXURvuhtBaj+uFzaVlC1O+mZTTNqP8LmlAJSlamqFqnIxq
 dsuZzMU7uq56RQB7NuVbwZ8VOEetv+XZZg/Ejo7a4ZQW6c98xhhJv4lFS+nAYcnXPxKw
 SS8FEsDkW4kt9Dy4+eoAnWCipy0PKAe2ULf+wg3lvNs08C0roryflzTpBVrFfl8zuPHH
 l1/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882942; x=1799487742;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RJ7FnC1j2VerFNYC78TIVNjQtKDx3xjh5HMxpFv7ns8=;
 b=CQCRosyC+k58F7BOmLYZkdRZUJsu/7TCohqvsXmFtJ25NLIV6gVvZyb9JV3nb6R23n
 Kg+YZjKOzF5mN0xFoQ9pLBOn4xorVzUAXteA4Un6E9/X8F4u5WrES9VdAtz/E5KZWa5m
 5R0sqlSDgG3FsmukL+zgXsA2J2FfkLXGn8EgHWQIN6UCoBcswHKV+qophTNnf6MzPGNL
 i9thiKvKHIV58CzeuaU4TVfE3G0D+dyYCd3AJ6PJ31JKpp2YRTsYQDfqFewOeBIF+KYv
 Ou0cQyfJaCKpPTfA4GqiLs7nrUWK0OhLZ6kWdb/32LP8+4ga8FgyfqQYH9zQtzOydQSr
 KkCQ==
X-Gm-Message-State: AB4q+uFYgZM7zyq+kV6zafPvHRNUDuTGqpNOd5EY343yTXArlU9ilbcx
 9idIXJfx7pcf9AcSp0nU5J0V0O/CHAkza96ocMycYNi+1HDjniZpMG/kvbN2IB8uYummMOBQxKA
 50+t9Hzk=
X-Gm-Gg: AZFdTZfDdi2bRDHSuypknbg0MhFazju5CbZBjsUvmENbMfwXtVfPhl0z8L9bDewTlxs
 SmeocwzPlRPJJpGIEWFOOMLVUggsSXwK2FXjUzwURrJPbK2HVcfzAmjxKeiYb8qax+38ifBJR5J
 8vgeNCyz4hp3JtfH39DiXXJPnEe27saBTQppq/M5Hy6oW4Cr/tywMRuis+/81I7TwuGkv7QBbAT
 SQIqgH7gAAaCMnkZqnV8n4muWlLrz1XQsi7sqWliNDCt/2m072qEZhFo4L4+j3heZsd7/1Dc1Xr
 Ey0I0hsE9LltdDiP1RlXWQj4SwJxtB73D3J4ke1ePY2nPXDPLDxUBcS3cs5z341ZBn2sJF8BntS
 Bsk6cVJ1UMT25nzv8DFQY1NF8/D1AgJAUU9fi1doZ7h5TTnzXNSdaeg17ei+1ya+0nJzAp0qwAO
 bmwz657cKJKFd3gTd7Gl+3clTH6UTfWhKUEnKvTWdBywDSia53FnS+eZ88THTXzNwt1XK0hlADH
 C/AYdBL7/FpdvEkqYFLxYEkIZgoSPCuqCaPdR4FAFl7H3DkvKvYrrABjaBlya2R8+ZwSFoTbPgM
 d/jDID6JSqsMm9ly9iY++AsmeHcxsai2c0EjMEHUQNR1ogEVHiCpi8w=
X-Received: by 2002:a05:7300:72c3:b0:38a:b324:3aa8 with SMTP id
 5a478bee46e88-38b27839c19mr48266939eec.11.1798882941828; 
 Sat, 02 Jan 2027 01:42:21 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d0f373596sm112030427eec.16.2027.01.02.01.42.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:42:21 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 88/88] target/arm: Provide exact region bounds from
 pmsav8_mpu_lookup
Date: Sat,  2 Jan 2027 20:32:59 +1100
Message-ID: <20270102093259.2313570-89-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1329;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x1329.google.com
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

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/arm/ptw.c | 80 ++++++++++++++++++++++--------------------------
 1 file changed, 37 insertions(+), 43 deletions(-)

diff --git a/target/arm/ptw.c b/target/arm/ptw.c
index f768dcb016..cbc5fa1d59 100644
--- a/target/arm/ptw.c
+++ b/target/arm/ptw.c
@@ -3019,12 +3019,10 @@ bool pmsav8_mpu_lookup(CPUARMState *env, uint32_t address,
      */
     ARMCPU *cpu = env_archcpu(env);
     bool is_user = regime_is_user(mmu_idx);
-    int n;
     int matchregion = -1;
     bool hit = false;
-    uint32_t addr_page_base = address & TARGET_PAGE_MASK;
-    uint32_t addr_page_limit = addr_page_base + (TARGET_PAGE_SIZE - 1);
     int region_counter;
+    uint32_t bitmask = arm_feature(env, ARM_FEATURE_M) ? 0x1f : 0x3f;
 
     if (regime_el(mmu_idx) == 2) {
         region_counter = cpu->pmsav8r_hdregion;
@@ -3032,8 +3030,6 @@ bool pmsav8_mpu_lookup(CPUARMState *env, uint32_t address,
         region_counter = cpu->pmsav7_dregion;
     }
 
-    result->f.lg_page_size = TARGET_PAGE_BITS;
-    result->f.phys_addr = address;
     result->f.prot = 0;
     if (mregion) {
         *mregion = -1;
@@ -3060,15 +3056,11 @@ bool pmsav8_mpu_lookup(CPUARMState *env, uint32_t address,
             hit = true;
         }
 
-        uint32_t bitmask;
-        if (arm_feature(env, ARM_FEATURE_M)) {
-            bitmask = 0x1f;
-        } else {
-            bitmask = 0x3f;
+        if (!arm_feature(env, ARM_FEATURE_M)) {
             fi->level = 0;
         }
 
-        for (n = region_counter - 1; n >= 0; n--) {
+        for (int n = region_counter - 1; n >= 0; n--) {
             /* region search */
             /*
              * Note that the base address is bits [31:x] from the register
@@ -3085,28 +3077,10 @@ bool pmsav8_mpu_lookup(CPUARMState *env, uint32_t address,
             }
 
             if (address < base || address > limit) {
-                /*
-                 * Address not in this region. We must check whether the
-                 * region covers addresses in the same page as our address.
-                 * In that case we must not report a size that covers the
-                 * whole page for a subsequent hit against a different MPU
-                 * region or the background region, because it would result in
-                 * incorrect TLB hits for subsequent accesses to addresses that
-                 * are in this MPU region.
-                 */
-                if (limit >= base &&
-                    ranges_overlap(base, limit - base + 1,
-                                   addr_page_base,
-                                   TARGET_PAGE_SIZE)) {
-                    result->f.lg_page_size = 0;
-                }
+                /* Address not in this region. */
                 continue;
             }
 
-            if (base > addr_page_base || limit < addr_page_limit) {
-                result->f.lg_page_size = 0;
-            }
-
             if (matchregion != -1) {
                 /*
                  * Multiple regions match -- always a failure (unlike
@@ -3141,7 +3115,9 @@ bool pmsav8_mpu_lookup(CPUARMState *env, uint32_t address,
         uint32_t matched_rlar = regime_rlar(env, mmu_idx, secure)[matchregion];
         uint32_t ap = extract32(matched_rbar, 1, 2);
         uint32_t xn = extract32(matched_rbar, 0, 1);
+        uint32_t base, limit;
         bool pxn = false;
+        int prot = 0;
 
         if (arm_feature(env, ARM_FEATURE_V8_1M)) {
             pxn = extract32(matched_rlar, 4, 1);
@@ -3153,10 +3129,9 @@ bool pmsav8_mpu_lookup(CPUARMState *env, uint32_t address,
         }
 
         if (regime_el(mmu_idx) == 2) {
-            result->f.prot = simple_ap_to_rw_prot_is_user(ap,
-                                            mmu_idx != ARMMMUIdx_E2);
+            prot = simple_ap_to_rw_prot_is_user(ap, mmu_idx != ARMMMUIdx_E2);
         } else {
-            result->f.prot = simple_ap_to_rw_prot(env, mmu_idx, ap);
+            prot = simple_ap_to_rw_prot(env, mmu_idx, ap);
         }
 
         if (!arm_feature(env, ARM_FEATURE_M)) {
@@ -3164,8 +3139,9 @@ bool pmsav8_mpu_lookup(CPUARMState *env, uint32_t address,
             uint64_t mair = env->cp15.mair_el[regime_el(mmu_idx)];
             uint8_t sh = extract32(matched_rbar, 3, 2);
 
-            if (regime_sctlr(env, mmu_idx) & SCTLR_WXN &&
-                result->f.prot & PAGE_WRITE && mmu_idx != ARMMMUIdx_Stage2) {
+            if (regime_sctlr(env, mmu_idx) & SCTLR_WXN
+                && prot & PAGE_WRITE
+                && mmu_idx != ARMMMUIdx_Stage2) {
                 xn = 0x1;
             }
 
@@ -3179,13 +3155,36 @@ bool pmsav8_mpu_lookup(CPUARMState *env, uint32_t address,
             result->cacheattrs.shareability = sh;
         }
 
-        if (result->f.prot && !xn && !(pxn && !is_user)) {
-            result->f.prot |= PAGE_EXEC;
+        if (prot && !xn && !(pxn && !is_user)) {
+            prot |= PAGE_EXEC;
         }
+        result->f.prot = prot;
 
         if (mregion) {
             *mregion = matchregion;
         }
+
+        base = matched_rbar & ~bitmask;
+        limit = matched_rlar | bitmask;
+
+        /* Exclude the PPB region */
+        if (base < 0xe0000000) {
+            limit = MIN(limit, 0xdfffffff);
+        } else {
+            base = MAX(base, 0xe0100000);
+        }
+
+        result->f.itree.start = base;
+        result->f.itree.last = limit;
+        result->f.ftree.start = base;
+        result->f.ftree.last = limit;
+        result->f.phys_addr = base;
+        /*
+         * lg_page_size isn't particularly interesting, now that we're filling
+         * in the exact bounds of the region.  But give an estimate of the
+         * region alignment all the same.
+         */
+        result->f.lg_page_size = MIN(ctz32(base | ~limit), 28);
     }
 
     fi->type = ARMFault_Permission;
@@ -3329,7 +3328,7 @@ static bool get_phys_addr_pmsav8(CPUARMState *env,
 {
     V8M_SAttributes sattrs = {};
     ARMMMUIdx mmu_idx = ptw->in_mmu_idx;
-    bool secure = arm_space_is_secure(ptw->in_space);
+    bool secure = result->f.attrs.secure;
     bool ret;
 
     if (arm_feature(env, ARM_FEATURE_M_SECURITY)) {
@@ -3901,10 +3900,6 @@ static bool get_phys_addr_nogpc(CPUARMState *env, S1Translate *ptw,
     ARMMMUIdx mmu_idx = ptw->in_mmu_idx;
     ARMMMUIdx s1_mmu_idx;
 
-    /* TODO: Legacy encoding where only lg_page_size is significant.  */
-    result->f.itree.start = address;
-    result->f.itree.last = address;
-
     /*
      * The page table entries may downgrade Secure to NonSecure, but
      * cannot upgrade a NonSecure translation regime's attributes
@@ -3989,7 +3984,6 @@ static bool get_phys_addr_nogpc(CPUARMState *env, S1Translate *ptw,
 
     if (arm_feature(env, ARM_FEATURE_PMSA)) {
         bool ret;
-        result->f.lg_page_size = TARGET_PAGE_BITS;
 
         if (arm_feature(env, ARM_FEATURE_V8)) {
             /* PMSAv8 */
-- 
2.53.0


