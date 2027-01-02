Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8886606A683
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:44:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=c1wy4Fqu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvdC-0000B7-4I; Sat, 02 Jan 2027 04:42:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvcx-0008CG-29
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:42:19 -0500
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvcu-0000LU-S7
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:42:18 -0500
Received: by mail-dy1-x132a.google.com with SMTP id
 5a478bee46e88-38ab58f2d41so21714268eec.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882935; x=1799487735;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sEdaDE1cCpsAzTZrGs7F1NS87IKnkly3LYrCHYo0w9Y=;
 b=c1wy4FquTo5/8lO1WfV7oqD2OjWkrPvRiR4UmOagOnJwodWgdVk/ydnaCKNw24AOzw
 CRDWGYBoLVxwAV8DWwkmKHEQjFaJnUCsIKUIeEddntYdWmE+axX4RZfIQhI4H/trKPZW
 9sZ+6093u3d7ypwnOrngTTm7codbcmQtA36O1N6joIZZUKigvepi1rgOwtA2rMrqL4Fo
 MIJWPUu+a29AXPRY0F8iJbVVOkoWv4n/i2QiqrT+PtknfTm/Z0/z2ulbm8+DF1WudUHy
 w7M0LtOqW6V9ucH+bmukM1aIKK1NzJa6BbsjWr9dOB64PgU5JlwnsJlPLtJpm89sIItm
 IIGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882935; x=1799487735;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sEdaDE1cCpsAzTZrGs7F1NS87IKnkly3LYrCHYo0w9Y=;
 b=Og21/dBlRQJjIgUindi3C/P0jfQsSN85YdxFGtnENjLNqyPbqZkD8MGoIJ1Tpi/quR
 /xX/32SJ8FOlprmSuo2DQUCv/JSZ01XIbBHrNXavFnBMmeRTgPKj6fzHCdluiwYCqO/k
 swzwV2zzGIlzwns8WLCTMto5kobuyq4jKbmmo73xGREb9mWQ9O5Hv4PVEWgbZgpUh0e1
 WdHbKsRzqWjXUNUvcU3zoeAbQBVlgJrDtRHcYKkCiqzgFMJRx2tdDg+XULryMbM+ZMt7
 vaGfY88tcQ69k91MpbmgDItA3oVALJu4uuILBD1x3u9VcK2a+pA2pSnVpHxf0ft/SDnY
 tkzA==
X-Gm-Message-State: AB4q+uHYA5NAkiiKciiZLEiVXyJ35ZekrOgSQucrb5UW80MBKd9EVR68
 N2/VAg0R3EWsX3M1WJdP1l4Zjy2Oj8AXtxJ84aN5w8MzXasH47Yef8c6ITg6X1f9pXVFZONuRXb
 wu96GRHE=
X-Gm-Gg: AZFdTZcLFeTCjOyvbO5FlEzX1JMrHO3emTHLEspFj8gNIi2o55jXaIFRon7b2RkNm6h
 ZX2q25dYflqqRYKKwESE8f/yyii0iy7wSAoYPk+aGa2cRw5oZQI9icKiFlM4BQonsEGplO4IhMD
 3g3gO+GgGXop/R6Cn5AN2VyGne6gyZ5aqZoVc+LWuHN3gweWTZQPrPK+q6MGiE1wLT/OvUX1Uso
 7xHE0b8Gbj9GoLtYTiKc/Ng4E3htQEP5Z6jJKtgKCKCe6UOpYehqUVNHFck3RFTjLIsnLjde4d9
 6BY/GGjD6/E+ziT3di1rCakEzJL3ikWKsJrhh4Sct1aPFAc1oyTVn5caeWtP85hUDzqcyDLl5FE
 uAa5yTBqB9WOMQEQlbXcuuN/zN4fbIgYgQaBV+9gXOHj5a4ddLAxQbl4XlKnEJRmgQX6P+9/C8J
 5XTGSlOX8N6jgDqdedgSnbbNVzOe+oG3dUcDA1CR1BPe9Lxfe4874mlQQje50CfxfqXwj3OVWEh
 CoObDvJXFt9AM2Ce++vArndpjyzSZYT8xdj1h5BBNdwYGtQBx/9eTa9u3A1YBMFm+xc31lxJGCh
 RXsWfASY38LZJFRTZqmm+q/zlB3fZS2z7vMC0HiKA0gYM7nDKksXT5s=
X-Received: by 2002:a05:7300:3b1f:b0:38d:2e62:b835 with SMTP id
 5a478bee46e88-38d2e62b90bmr37285520eec.24.1798882935258; 
 Sat, 02 Jan 2027 01:42:15 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d0f373596sm112030427eec.16.2027.01.02.01.42.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:42:14 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 85/88] target/arm: Provide exact region bounds from
 get_phys_addr_pmsav5
Date: Sat,  2 Jan 2027 20:32:56 +1100
Message-ID: <20270102093259.2313570-86-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132a;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x132a.google.com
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
 target/arm/ptw.c | 65 +++++++++++++++++++++++++++---------------------
 1 file changed, 36 insertions(+), 29 deletions(-)

diff --git a/target/arm/ptw.c b/target/arm/ptw.c
index 384842a671..5ca2bf8049 100644
--- a/target/arm/ptw.c
+++ b/target/arm/ptw.c
@@ -2587,45 +2587,47 @@ static bool get_phys_addr_pmsav5(CPUARMState *env,
                                  GetPhysAddrResult *result,
                                  ARMMMUFaultInfo *fi)
 {
-    int n;
-    uint32_t mask;
-    uint32_t base;
+    int n, lg_page_size, prot;
+    uint32_t page_mask, attr_mask;
     ARMMMUIdx mmu_idx = ptw->in_mmu_idx;
-    bool is_user = regime_is_user(mmu_idx);
+    bool is_user;
 
     if (regime_translation_disabled(env, mmu_idx, ptw->in_space)) {
         /* MPU disabled.  */
-        result->f.phys_addr = address;
+        result->f.ftree.start = result->f.itree.start = 0;
+        result->f.ftree.last = result->f.itree.last = UINT32_MAX;
+        result->f.phys_addr = 0;
         result->f.prot = PAGE_READ | PAGE_WRITE | PAGE_EXEC;
+        result->f.lg_page_size = 32;
         return true;
     }
 
-    result->f.phys_addr = address;
     for (n = 7; n >= 0; n--) {
-        base = env->cp15.c6_region[n];
+        uint32_t base = env->cp15.c6_region[n];
         if ((base & 1) == 0) {
-            continue;
+            continue; /* disabled */
         }
-        mask = 1 << ((base >> 1) & 0x1f);
-        /* Keep this shift separate from the above to avoid an
-           (undefined) << 32.  */
-        mask = (mask << 1) - 1;
-        if (((base ^ address) & ~mask) == 0) {
-            break;
+
+        lg_page_size = extract32(base, 1, 5) + 1;
+        page_mask = -1ull << lg_page_size;
+        if (((base ^ address) & page_mask) == 0) {
+            goto found;
         }
     }
-    if (n < 0) {
-        fi->type = ARMFault_Background;
-        return false;
-    }
 
+    /* Miss */
+    fi->type = ARMFault_Background;
+    return false;
+
+ found:
     if (access_type == MMU_INST_FETCH) {
-        mask = env->cp15.pmsav5_insn_ap;
+        attr_mask = env->cp15.pmsav5_insn_ap;
     } else {
-        mask = env->cp15.pmsav5_data_ap;
+        attr_mask = env->cp15.pmsav5_data_ap;
     }
-    mask = (mask >> (n * 4)) & 0xf;
-    switch (mask) {
+    attr_mask = (attr_mask >> (n * 4)) & 0xf;
+    is_user = result->f.attrs.user;
+    switch (attr_mask) {
     case 0:
         fi->type = ARMFault_Permission;
         fi->level = 1;
@@ -2636,16 +2638,16 @@ static bool get_phys_addr_pmsav5(CPUARMState *env,
             fi->level = 1;
             return false;
         }
-        result->f.prot = PAGE_READ | PAGE_WRITE;
+        prot = PAGE_READ | PAGE_WRITE;
         break;
     case 2:
-        result->f.prot = PAGE_READ;
+        prot = PAGE_READ;
         if (!is_user) {
-            result->f.prot |= PAGE_WRITE;
+            prot |= PAGE_WRITE;
         }
         break;
     case 3:
-        result->f.prot = PAGE_READ | PAGE_WRITE;
+        prot = PAGE_READ | PAGE_WRITE;
         break;
     case 5:
         if (is_user) {
@@ -2653,10 +2655,10 @@ static bool get_phys_addr_pmsav5(CPUARMState *env,
             fi->level = 1;
             return false;
         }
-        result->f.prot = PAGE_READ;
+        prot = PAGE_READ;
         break;
     case 6:
-        result->f.prot = PAGE_READ;
+        prot = PAGE_READ;
         break;
     default:
         /* Bad permission.  */
@@ -2664,7 +2666,12 @@ static bool get_phys_addr_pmsav5(CPUARMState *env,
         fi->level = 1;
         return false;
     }
-    result->f.prot |= PAGE_EXEC;
+
+    result->f.ftree.start = result->f.itree.start = address & page_mask;
+    result->f.ftree.last = result->f.itree.last = address | ~page_mask;
+    result->f.phys_addr = result->f.itree.start;
+    result->f.lg_page_size = lg_page_size;
+    result->f.prot = prot | PAGE_EXEC;
     return true;
 }
 
-- 
2.53.0


