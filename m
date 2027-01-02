Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DA1B606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:45:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WHS/Z8kP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvdB-00008k-JU; Sat, 02 Jan 2027 04:42:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvd0-0008JC-TQ
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:42:23 -0500
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvcy-0000qJ-7X
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:42:21 -0500
Received: by mail-dy1-x132f.google.com with SMTP id
 5a478bee46e88-38ab8092b33so13927225eec.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:42:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882938; x=1799487738;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JW448CB2gvDZA0Mxl2x7Bnq+XhyAhFTdqHx1BOjXJ/g=;
 b=WHS/Z8kPBjynEoFS/k5XS/vhfhIvajrUrlrrhRMSurenG7gM+GiS3iwm4KCGkrCcC3
 cGHXQjezKZgdazM3+uhhtglUw8UlAAQlfQs46lRtdbKvt+NOQnP3Wpl49qcmxpr3hIxt
 AOylbWk7uzhfJPnoQCIg/R8CVl7g0rE5ZSH5Fzlwi3mC4125iCNSFY1CYv91unE/vft/
 WJq9IbsEuK0UYnYZ0DIx3/qxPAGkGXhXWAnlERleYMsk0tYxYLC4ZncT0lGZh+621bmk
 TBEMC9V2bIYPitRYFSGSzW2Kc+uz1t6o2mF4dYfIKJqvBivAQTwQxfv3FoeEFguJ7ri0
 W0fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882938; x=1799487738;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=JW448CB2gvDZA0Mxl2x7Bnq+XhyAhFTdqHx1BOjXJ/g=;
 b=IotduxGhY6DxkguvOvU6zcGilwkhCyHdSzydgho6pltD7nRo71QuZbCEmZ9v/BNUGA
 903Th61gQUXFsUN0p5kOj5jQciPAD3oVMYMotaWRKMywEoC2/94gZe5wjlIIHoL1xvf3
 e4lw+xfBwneYgxtJqzjq+KhrK3i8li8VpF3iyWfMZYU8KI6c3BZGVfcrt7jQ6GQwqQrr
 7B08jX7gDroSdv6bJsqfF8CG17yDOSo+vwoQ+XfkoLL8wFGDQt9vn50Ca8miGqWCp1Fm
 vzrOCEPR4v/d5HL/H615S+Yy1slFIZ+Oimna7WZVm6V6tdLA6NgpVZztMjBBvjwVc87U
 5A4A==
X-Gm-Message-State: AB4q+uHwdMI/VZewdr2P9SPr35OXxFf9ENzPOIlmXHkekXC2ioLpKvCE
 eHo2Lu1GxNwNHwDVORhSSLZd1lU5M1XvEB9sAjLgjLupzywPE41H+rZk6nl7dXPwOU/BdDmS4zb
 QKbhs4Xc=
X-Gm-Gg: AZFdTZfMIMYZgHkKCjF+cD5lpgjwz0KP2/4JwVd1ax2YFzD1jB5s30jOVHuz4rLD77e
 ofAOJKarICu4mCr8gO0AQmB9gHz3Zj0p3aqez7b29S3RLJYWlh9dPSi1qU3o1u/i+x/2TNioRx9
 25W34x+viz8EHKwtHNh1rCLkY3VW2oJRup2Et8EcY3B80+nXrm7WDKO0xElnOel+Be99m7z+sTG
 eHDtQ/yId+KfRiu8ilAj6EdvtHMvxbicOzHOvDWJkPA4wAJbsRsXSbgF2GawAk72SGObKd3sA1b
 gxZApjf53w8G1SW3aAXNXObokH454QkrOaaEq53gThVrJTw46DoR+0yiv+4f2y2kDqweRJ3TBHA
 8w/vGDwnFpelPVkKUyb6TI5nVBaFV7sn3ZdWk74u3WQUBhM0rw9LPMYbd1q9WTKa9nBYY2/G28B
 y1voQnPfaWdAaZd7WDxGbhuqwF023X5R6a44Qg3Ah98OmKLnbRRHZB6B1Bt8t+0MhSUSK4IRyek
 XV2BHKDM5Pi1Kj4vkY6/Irmo1tcuherK4LbbM7jr30MyH0GSQf8Mq8AK39Ya4ZiYpqIstUDtfz6
 i7Aj7Zi0OqBvRBi839jREojv9DmvGobKtxIFfZ41LxCcSZ2ZrZyLLqY=
X-Received: by 2002:a05:7300:fe0b:b0:38a:a795:b881 with SMTP id
 5a478bee46e88-38b278b2660mr48707566eec.14.1798882937432; 
 Sat, 02 Jan 2027 01:42:17 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d0f373596sm112030427eec.16.2027.01.02.01.42.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:42:17 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 86/88] target/arm: Provide exact region bounds from
 get_phys_addr_pmsav7_default
Date: Sat,  2 Jan 2027 20:32:57 +1100
Message-ID: <20270102093259.2313570-87-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132f;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x132f.google.com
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
 target/arm/ptw.c | 37 ++++++++++++++++++++++++++-----------
 1 file changed, 26 insertions(+), 11 deletions(-)

diff --git a/target/arm/ptw.c b/target/arm/ptw.c
index 5ca2bf8049..3469ad1ee2 100644
--- a/target/arm/ptw.c
+++ b/target/arm/ptw.c
@@ -2676,23 +2676,28 @@ static bool get_phys_addr_pmsav5(CPUARMState *env,
 }
 
 static void get_phys_addr_pmsav7_default(CPUARMState *env, ARMMMUIdx mmu_idx,
-                                         int32_t address, uint8_t *prot)
+                                         uint32_t address, GetPhysAddrResult *result)
 {
+    int prot = PAGE_READ | PAGE_WRITE;
+    int lg_page_size = 28;
+    uint32_t page_mask;
+
     if (!arm_feature(env, ARM_FEATURE_M)) {
-        *prot = PAGE_READ | PAGE_WRITE;
         switch (address) {
         case 0xF0000000 ... 0xFFFFFFFF:
             if (regime_sctlr(env, mmu_idx) & SCTLR_V) {
                 /* hivecs execing is ok */
-                *prot |= PAGE_EXEC;
+                prot |= PAGE_EXEC;
             }
             break;
         case 0x00000000 ... 0x7FFFFFFF:
-            *prot |= PAGE_EXEC;
+            prot |= PAGE_EXEC;
+            lg_page_size = 31;
             break;
         }
     } else {
-        /* Default system address map for M profile cores.
+        /*
+         * Default system address map for M profile cores.
          * The architecture specifies which regions are execute-never;
          * at the MPU level no other checks are defined.
          */
@@ -2701,18 +2706,29 @@ static void get_phys_addr_pmsav7_default(CPUARMState *env, ARMMMUIdx mmu_idx,
         case 0x20000000 ... 0x3fffffff: /* SRAM */
         case 0x60000000 ... 0x7fffffff: /* RAM */
         case 0x80000000 ... 0x9fffffff: /* RAM */
-            *prot = PAGE_READ | PAGE_WRITE | PAGE_EXEC;
+            prot |= PAGE_EXEC;
             break;
         case 0x40000000 ... 0x5fffffff: /* Peripheral */
         case 0xa0000000 ... 0xbfffffff: /* Device */
         case 0xc0000000 ... 0xdfffffff: /* Device */
+            break;
         case 0xe0000000 ... 0xffffffff: /* System */
-            *prot = PAGE_READ | PAGE_WRITE;
+            /* PPB region is the first 1MB */
+            lg_page_size = 20;
             break;
         default:
             g_assert_not_reached();
         }
     }
+
+    page_mask = -1u << lg_page_size;
+    result->f.itree.start = address & page_mask;
+    result->f.itree.last = address | ~page_mask;
+    result->f.ftree.start = result->f.itree.start;
+    result->f.ftree.last = result->f.itree.last;
+    result->f.phys_addr = result->f.itree.start;
+    result->f.lg_page_size = lg_page_size;
+    result->f.prot = prot;
 }
 
 static bool m_is_ppb_region(CPUARMState *env, uint32_t address)
@@ -2787,7 +2803,7 @@ static bool get_phys_addr_pmsav7(CPUARMState *env,
          * which always does a direct read using address_space_ldl(), rather
          * than going via this function, so we don't need to check that here.
          */
-        get_phys_addr_pmsav7_default(env, mmu_idx, address, &result->f.prot);
+        get_phys_addr_pmsav7_default(env, mmu_idx, address, result);
     } else { /* MPU enabled */
         for (n = (int)cpu->pmsav7_dregion - 1; n >= 0; n--) {
             /* region search */
@@ -2880,8 +2896,7 @@ static bool get_phys_addr_pmsav7(CPUARMState *env,
                 fi->type = ARMFault_Background;
                 return false;
             }
-            get_phys_addr_pmsav7_default(env, mmu_idx, address,
-                                         &result->f.prot);
+            get_phys_addr_pmsav7_default(env, mmu_idx, address, result);
         } else { /* a MPU hit! */
             uint32_t ap = extract32(env->pmsav7.dracr[n], 8, 3);
             uint32_t xn = extract32(env->pmsav7.dracr[n], 12, 1);
@@ -3112,7 +3127,7 @@ bool pmsav8_mpu_lookup(CPUARMState *env, uint32_t address,
 
     if (matchregion == -1) {
         /* hit using the background region */
-        get_phys_addr_pmsav7_default(env, mmu_idx, address, &result->f.prot);
+        get_phys_addr_pmsav7_default(env, mmu_idx, address, result);
     } else {
         uint32_t matched_rbar = regime_rbar(env, mmu_idx, secure)[matchregion];
         uint32_t matched_rlar = regime_rlar(env, mmu_idx, secure)[matchregion];
-- 
2.53.0


