Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F40BE606A334
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 03:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=owP50CC8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfqyc-00054J-HR; Mon, 21 Dec 2026 22:55:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fritchleybohrer@gmail.com>)
 id 1xfqyY-00053D-IK
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 22:55:46 -0500
Received: from mail-pj2-x06.google.com ([2607:f8b0:4864:39::6])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <fritchleybohrer@gmail.com>)
 id 1xfqyV-0007nj-IH
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 22:55:46 -0500
Received: by mail-pj2-x06.google.com with SMTP id
 d9443c01a7336-2f596e11047so1513915ad.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 19:55:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797911742; x=1798516542; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OxQc5VJQPuL2cgx7Jna6TjOC62zaDyyrZkBclXZ6kr0=;
 b=owP50CC8ig8/2KDBwn2cGeZT3lRRA54qiU+8BaG3PiE8sj5Lit+wzXp2GQabJwUOX6
 SVHNZOHi+8V/isl7CUhg2EKZxBoMBlBRNhj9RPZJ0dVp9twIEULtoqJEaXNUw7s755Vr
 3H1M8GYMbCWpBSTuNykVRiqZgNj8CxSr+nKuy8WwDG+AQow/AyhNsyxB8lJt3VMV0Gm9
 wCJlssBqOQtsVMriLrFRIJFjaNAA1xPjB9tsqEHaUcMEumDMflK/sam3q++cN7YkbsHB
 GB6pSqpq+1bFeHsxqgW5WbgcUwZXxwQnb0KnnzOrL1nykt6LvElnCgibr7t7HYxtUYvv
 zkiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797911742; x=1798516542;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OxQc5VJQPuL2cgx7Jna6TjOC62zaDyyrZkBclXZ6kr0=;
 b=q9irT3HZ0wIG2YvP7vJy/vC1gDGDck/Fv0Xk26JLcRwMjaOfFh3i3F3wFsx5NWDpVz
 jjWTl0gTQep9ZGYyG3uETn5cyUJ9Baa1YIuDl6amttKvtE0fG4ClmZ1x4mXUpPclgr71
 S9uGFPC8lz9La/ma/rufbSCYHB9E5yG4rkLgeYy1rznVeYCGYdCRpIdAB5cKpTJNJ842
 6K11bF9UgXusi54NxqgJcBG7qWvXYXEIlrKO+y9Jq2C71EwbgjQLGKdb8qRwAlmQGrIm
 QRNAfbIVyjkcI2j3bts99g/TnBPT+iSsqDp/ub0+YAhB3b2t6UjKQsGHbe52XdN91Z6h
 qBKQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHp6a2nIjC27G+ZSyY7rg876g25YioEmqEXK/Zo6l06WPzcrVOoqmNSqZGRVv1A23C31O01X6YGA39e@nongnu.org
X-Gm-Message-State: AB4q+uFpGUFdQabIofRiiSNqlx5k6lMmp7ardWwMZ+hxIYPVnaszQaQq
 Dr4R0JewO0P34raFJKualZeMI+W8e0QTRDWbId2OMbvoGl/4HOnOrZrf
X-Gm-Gg: AZFdTZezJmh+kVjoT9j5QzD+xd4B/5nn66zvDl/FZcfNRl6VwBMG5/+tghqs33UC5Gg
 8AxxjEmQFu1hnBkeLEblOtB7UrJu2IlBqRfkbqbSiN3vDbZuxe/FRZ25ltonpxZVor/C+nWvGon
 yc643k+FkSEn3UBEZe2VgOUIqWSjl1d2c4NX3PD0YLncDIDOIIXVvbb7NQa9gK5KjL69muegQ0n
 FbxTGN6uBNxtFE99czRFeMKYq/iNETJmMZOHFGwMjU/jnA8ovwI5zjn9DVfhrnTAIAtvzLlADbq
 dew/7VYk2Y8h4cq7PyZXgk4gXmul9PWglMR9NWtvAu+JYMxnI/GpbXzpFQ8b4s/KV1AmCZsPSDY
 /t9eH/7RitoifLbLvTTyo4gqwWdeL/zd8v4/eB/szERrcLSeZ7UfQTn8MtAPNG3i2uGLCqSgMvj
 KGtVzZxCqf6MeL6sF9k1dxSbLypc0k8ocESYFH1kXpIYR/axQq9IqH31EQ+STpIK8MMUaKtCgVv
 nbXw/lJP6Oid2XbyWVhAGlmQcXow5I+h6uB+Ind5yLGM7oDp9WZMrBufxZbhKPzpKDGICyuln/9
 RdIjvWK8+tn0uNzjRglYRtqqa6KkXcNmE4bV+r1a9pzE5c+XeES4qsquACNPLVbKZ7f5zc29dwQ
 knHc=
X-Received: by 2002:a05:6a20:4323:b0:42e:5291:1289 with SMTP id
 adf61e73a8af0-430dd515398mr845521637.41.1797911741591; 
 Mon, 21 Dec 2026 19:55:41 -0800 (PST)
Received: from Dell-WorkStation.localdomain ([149.118.62.92])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce41d153c34sm7052236a12.20.2026.12.21.19.55.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 19:55:41 -0800 (PST)
From: Zephyr Li <fritchleybohrer@gmail.com>
To: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>
Cc: Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Nutty Liu <nutty.liu@hotmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 qemu-riscv@nongnu.org, qemu-devel@nongnu.org,
 Zephyr Li <fritchleybohrer@gmail.com>
Subject: [PATCH v3 2/2] hw/riscv/iommu: Fix MSI translation for debug requests
Date: Tue, 22 Dec 2026 11:55:01 +0800
Message-ID: <20261222035501.394486-3-fritchleybohrer@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222035501.394486-1-fritchleybohrer@gmail.com>
References: <20261222035501.394486-1-fritchleybohrer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:39::6;
 envelope-from=fritchleybohrer@gmail.com; helo=mail-pj2-x06.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_FILL_THIS_FORM_SHORT=0.01 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Register-based debug translation requests do not correctly handle
addresses matching virtual interrupt files.

According to the RISC-V IOMMU specification, debug translation must
return the translated physical page number for valid Basic MSI PTEs
and report transaction type disallowed (cause 260) for valid MRIF MSI
PTEs.

Reuse the MSI PTE fetching helper to resolve debug translations
without delivering an interrupt. Bypass the IOTLB lookup for debug
requests when MSI address translation is enabled, as cached DMA
translations lack the GPA needed for MSI address matching.

Add qtest coverage for G-stage-only and nested translation modes, both
NW settings, and debug requests following DMA reads that populate the
IOTLB. Verify that debug translation does not modify the MRIF or
deliver an MSI.

Fixes: a7aa525b93c3 ("hw/riscv/riscv-iommu: add DBG support")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/3571
Signed-off-by: Zephyr Li <fritchleybohrer@gmail.com>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>
---
 hw/riscv/riscv-iommu.c         |  80 +++++++----
 tests/qtest/iommu-riscv-test.c | 233 ++++++++++++++++++++++++++++++---
 2 files changed, 270 insertions(+), 43 deletions(-)

diff --git a/hw/riscv/riscv-iommu.c b/hw/riscv/riscv-iommu.c
index 7577041..96f377f 100644
--- a/hw/riscv/riscv-iommu.c
+++ b/hw/riscv/riscv-iommu.c
@@ -276,10 +276,11 @@ static hwaddr riscv_iommu_napot_page_mask(hwaddr ppn, hwaddr addr, hwaddr *out)
  * @s        : IOMMU Device State
  * @ctx      : Translation context for device id and process address space id.
  * @iotlb    : translation data: physical address and access mode.
+ * @debug    : register-based debug translation request.
  * @return   : success or fault cause code.
  */
 static int riscv_iommu_spa_fetch(RISCVIOMMUState *s, RISCVIOMMUContext *ctx,
-    IOMMUTLBEntry *iotlb)
+    IOMMUTLBEntry *iotlb, bool debug)
 {
     IOMMUAccessFlags trans_perm = IOMMU_NONE;
     dma_addr_t addr, base;
@@ -306,6 +307,7 @@ static int riscv_iommu_spa_fetch(RISCVIOMMUState *s, RISCVIOMMUContext *ctx,
      * effective leaf permission for the translation cache.
      */
     const IOMMUAccessFlags req_perm = iotlb->perm;
+    const bool allow_msi = debug || (req_perm & IOMMU_WO);
 
     satp = get_field(ctx->satp, RISCV_IOMMU_ATP_MODE_FIELD);
     gatp = get_field(ctx->gatp, RISCV_IOMMU_ATP_MODE_FIELD);
@@ -314,17 +316,10 @@ static int riscv_iommu_spa_fetch(RISCVIOMMUState *s, RISCVIOMMUContext *ctx,
     en_g = gatp != RISCV_IOMMU_DC_IOHGATP_MODE_BARE;
 
     /*
-     * Early check for MSI address match when IOVA == GPA.
-     * Note that the (!en_s) condition means that the MSI
-     * page table may only be used when guest pages are
-     * mapped using the g-stage page table, whether single-
-     * or two-stage paging is enabled. It's unavoidable though,
-     * because the spec mandates that we do a first-stage
-     * translation before we check the MSI page table, which
-     * means we can't do an early MSI check unless we have
-     * strictly !en_s.
+     * When first-stage translation is Bare, the IOVA is already the GPA.
+     * Otherwise check for an MSI match after the first-stage walk.
      */
-    if (!en_s && (req_perm & IOMMU_WO) &&
+    if (!en_s && allow_msi &&
         riscv_iommu_msi_check(s, ctx, iotlb->iova)) {
         iotlb->target_as = &s->trap_as;
         iotlb->translated_addr = iotlb->iova;
@@ -553,9 +548,9 @@ static int riscv_iommu_spa_fetch(RISCVIOMMUState *s, RISCVIOMMUContext *ctx,
             iotlb->translated_addr = base;
 
             /* Check MSI GPA address match */
-            if (pass == S_STAGE && (req_perm & IOMMU_WO) &&
+            if (pass == S_STAGE && allow_msi &&
                 riscv_iommu_msi_check(s, ctx, base)) {
-                /* Trap MSI writes and return GPA address. */
+                /* Return the GPA for MSI writes and debug requests. */
                 iotlb->target_as = &s->trap_as;
                 iotlb->addr_mask = ~TARGET_PAGE_MASK;
                 return 0;
@@ -720,6 +715,30 @@ static MemTxResult riscv_iommu_msi_pte_fetch(RISCVIOMMUState *s,
     return MEMTX_OK;
 }
 
+/* Resolve a virtual interrupt file for a register-based debug request. */
+static int riscv_iommu_msi_debug(RISCVIOMMUState *s,
+                                 RISCVIOMMUContext *ctx, IOMMUTLBEntry *iotlb)
+{
+    uint64_t gpa = iotlb->translated_addr;
+    uint64_t pte[2];
+    int cause;
+
+    if (riscv_iommu_msi_pte_fetch(s, ctx, gpa, pte, &cause) != MEMTX_OK) {
+        return cause;
+    }
+
+    if (get_field(pte[0], RISCV_IOMMU_MSI_PTE_M) ==
+        RISCV_IOMMU_MSI_PTE_M_MRIF) {
+        return RISCV_IOMMU_FQ_CAUSE_TTYPE_BLOCKED;
+    }
+
+    iotlb->target_as = s->target_as;
+    iotlb->translated_addr =
+        PPN_PHYS(get_field(pte[0], RISCV_IOMMU_MSI_PTE_PPN)) |
+        (gpa & ~TARGET_PAGE_MASK);
+    return 0;
+}
+
 /* Redirect MSI write for given GPA. */
 static MemTxResult riscv_iommu_msi_write(RISCVIOMMUState *s,
     RISCVIOMMUContext *ctx, uint64_t gpa, uint64_t data,
@@ -1746,11 +1765,12 @@ static RISCVIOMMUTransTag riscv_iommu_get_transtag(RISCVIOMMUContext *ctx)
 }
 
 static int riscv_iommu_translate(RISCVIOMMUState *s, RISCVIOMMUContext *ctx,
-    IOMMUTLBEntry *iotlb, bool enable_cache)
+    IOMMUTLBEntry *iotlb, bool debug)
 {
     RISCVIOMMUTransTag transtag = riscv_iommu_get_transtag(ctx);
     RISCVIOMMUEntry *iot;
     IOMMUAccessFlags perm = IOMMU_NONE;
+    bool enable_cache = !debug && s->iot_limit > 0;
     bool enable_pid;
     bool enable_pri;
     hwaddr phys = 0;
@@ -1773,13 +1793,20 @@ static int riscv_iommu_translate(RISCVIOMMUState *s, RISCVIOMMUContext *ctx,
         }
     }
 
-    qemu_mutex_lock(&s->iot_lock);
-    iot = riscv_iommu_iot_lookup(ctx, s->iot_cache, iotlb->iova, transtag);
-    if (iot) {
-        perm = iot->perm;
-        phys = iot->phys;
+    /*
+     * Cached DMA translations lack the GPA needed to identify a virtual
+     * interrupt file. Walk again for debug requests with MSI translation.
+     */
+    if (!debug || get_field(ctx->msiptp, RISCV_IOMMU_DC_MSIPTP_MODE) !=
+                  RISCV_IOMMU_DC_MSIPTP_MODE_FLAT) {
+        qemu_mutex_lock(&s->iot_lock);
+        iot = riscv_iommu_iot_lookup(ctx, s->iot_cache, iotlb->iova, transtag);
+        if (iot) {
+            perm = iot->perm;
+            phys = iot->phys;
+        }
+        qemu_mutex_unlock(&s->iot_lock);
     }
-    qemu_mutex_unlock(&s->iot_lock);
     if (perm != IOMMU_NONE) {
         iotlb->translated_addr = PPN_PHYS(phys);
         iotlb->addr_mask = ~TARGET_PAGE_MASK;
@@ -1791,10 +1818,14 @@ static int riscv_iommu_translate(RISCVIOMMUState *s, RISCVIOMMUContext *ctx,
     riscv_iommu_hpm_incr_ctr(s, ctx, RISCV_IOMMU_HPMEVENT_TLB_MISS);
 
     /* Translate using device directory / page table information. */
-    fault = riscv_iommu_spa_fetch(s, ctx, iotlb);
+    fault = riscv_iommu_spa_fetch(s, ctx, iotlb, debug);
 
     if (!fault && iotlb->target_as == &s->trap_as) {
-        /* Do not cache trapped MSI translations */
+        /* Keep trapped MSI translations out of the IOTLB. */
+        if (debug) {
+            /* Resolve the MSI PTE without delivering an MSI. */
+            fault = riscv_iommu_msi_debug(s, ctx, iotlb);
+        }
         goto done;
     }
 
@@ -2285,7 +2316,7 @@ static void riscv_iommu_process_dbg(RISCVIOMMUState *s)
             .addr_mask = ~0,
             .target_as = NULL,
         };
-        int fault = riscv_iommu_translate(s, ctx, &iotlb, false);
+        int fault = riscv_iommu_translate(s, ctx, &iotlb, true);
         if (fault) {
             iova = RISCV_IOMMU_TR_RESPONSE_FAULT | (((uint64_t) fault) << 10);
         } else {
@@ -2957,8 +2988,7 @@ static IOMMUTLBEntry riscv_iommu_memory_region_translate(
         /* Translation disabled or invalid. */
         iotlb.addr_mask = 0;
         iotlb.perm = IOMMU_NONE;
-    } else if (riscv_iommu_translate(as->iommu, ctx, &iotlb,
-                                     as->iommu->iot_limit > 0)) {
+    } else if (riscv_iommu_translate(as->iommu, ctx, &iotlb, false)) {
         /* Translation disabled or fault reported. */
         iotlb.addr_mask = 0;
         iotlb.perm = IOMMU_NONE;
diff --git a/tests/qtest/iommu-riscv-test.c b/tests/qtest/iommu-riscv-test.c
index 0c05b3b..9989f44 100644
--- a/tests/qtest/iommu-riscv-test.c
+++ b/tests/qtest/iommu-riscv-test.c
@@ -1,8 +1,8 @@
 /*
- * QTest testcase for RISC-V IOMMU with iommu-testdev
+ * QTest cases for the RISC-V IOMMU
  *
- * This QTest file is used to test the RISC-V IOMMU with iommu-testdev so that
- * we can test RISC-V IOMMU without any guest kernel or firmware.
+ * Use iommu-testdev and EDU to test translation without guest firmware or a
+ * guest kernel.
  *
  * Copyright (c) 2026 Chao Liu <chao.liu.zevorn@gmail.com>
  *
@@ -10,6 +10,7 @@
  */
 
 #include "qemu/osdep.h"
+#include "qemu/timer.h"
 #include "libqos/generic-pcihost.h"
 #include "hw/pci/pci_regs.h"
 #include "hw/misc/iommu-testdev.h"
@@ -25,6 +26,16 @@
 #define DBG_TRANSLATED_PA       0x90000000ull
 #define DBG_NESTED_GPA          0x200000ull
 
+/* EDU PCI identification and DMA registers. */
+#define EDU_VENDOR_ID          0x1234
+#define EDU_DEVICE_ID          0x11e8
+#define EDU_DMA_SRC            0x80
+#define EDU_DMA_DST            0x88
+#define EDU_DMA_COUNT          0x90
+#define EDU_DMA_CMD            0x98
+#define EDU_DMA_START          1
+#define EDU_DMA_BUFFER         0x40000
+
 #define RISCV_IOMMU_SYS_MSI_TARGET0  (QRIOMMU_SPACE_OFFS + 0x03000000ull)
 #define RISCV_IOMMU_SYS_MSI_TARGET1  (RISCV_IOMMU_SYS_MSI_TARGET0 + 4)
 #define RISCV_IOMMU_SYS_CQ_BASE      \
@@ -179,15 +190,15 @@ static QPCIDevice *find_riscv_iommu_pci(QGenericPCIBus *gbus,
     return iommu_dev;
 }
 
-static QPCIDevice *find_iommu_testdev(QGenericPCIBus *gbus, QPCIBar *bar)
+static QPCIDevice *find_test_device(QGenericPCIBus *gbus, QPCIBar *bar,
+                                   uint16_t vendor, uint16_t device)
 {
     QPCIDevice *dev = NULL;
 
-    g_test_message("Searching for iommu-testdev (vendor=0x%04x, device=0x%04x)",
-                   IOMMU_TESTDEV_VENDOR_ID, IOMMU_TESTDEV_DEVICE_ID);
+    g_test_message("Searching for PCI device (vendor=0x%04x, device=0x%04x)",
+                   vendor, device);
 
-    qpci_device_foreach(&gbus->bus, IOMMU_TESTDEV_VENDOR_ID,
-                        IOMMU_TESTDEV_DEVICE_ID, save_fn, &dev);
+    qpci_device_foreach(&gbus->bus, vendor, device, save_fn, &dev);
     g_assert(dev);
 
     qpci_device_enable(dev);
@@ -197,17 +208,18 @@ static QPCIDevice *find_iommu_testdev(QGenericPCIBus *gbus, QPCIBar *bar)
     return dev;
 }
 
-static bool riscv_iommu_test_setup(RiscvIommuTestState *state)
+static bool riscv_iommu_test_setup_device(RiscvIommuTestState *state,
+                                        const char *device,
+                                        uint16_t vendor, uint16_t devid)
 {
     if (!qtest_has_machine("virt")) {
         g_test_skip("virt machine not available");
         return false;
     }
 
-    state->qts = qtest_init("-machine virt,acpi=off "
-                            "-cpu max -smp 1 -m 512 -net none "
-                            "-device riscv-iommu-pci "
-                            "-device iommu-testdev");
+    state->qts = qtest_initf("-machine virt,acpi=off "
+                             "-cpu max -smp 1 -m 512 -net none "
+                             "-device riscv-iommu-pci -device %s", device);
 
     qpci_init_generic(&state->gbus, state->qts, NULL, false);
     riscv_config_qpci_bus(&state->gbus);
@@ -215,12 +227,20 @@ static bool riscv_iommu_test_setup(RiscvIommuTestState *state)
     state->iommu_dev = find_riscv_iommu_pci(&state->gbus, &state->iommu_base);
     g_assert(state->iommu_dev);
 
-    state->testdev = find_iommu_testdev(&state->gbus, &state->testdev_bar);
+    state->testdev = find_test_device(&state->gbus, &state->testdev_bar,
+                                     vendor, devid);
     g_assert(state->testdev);
 
     return true;
 }
 
+static bool riscv_iommu_test_setup(RiscvIommuTestState *state)
+{
+    return riscv_iommu_test_setup_device(state, "iommu-testdev",
+                                        IOMMU_TESTDEV_VENDOR_ID,
+                                        IOMMU_TESTDEV_DEVICE_ID);
+}
+
 static void riscv_iommu_test_teardown(RiscvIommuTestState *state)
 {
     g_free(state->iommu_dev);
@@ -379,7 +399,7 @@ static void riscv_iommu_dbg_map_leaf(QTestState *qts, uint64_t l1_pa,
 }
 
 static uint64_t riscv_iommu_dbg_translate(RiscvIommuTestState *state,
-                                         uint64_t iova)
+                                         uint64_t iova, bool nw)
 {
     uint64_t request;
 
@@ -387,6 +407,9 @@ static uint64_t riscv_iommu_dbg_translate(RiscvIommuTestState *state,
                  state->iommu_base + RISCV_IOMMU_REG_TR_REQ_IOVA, iova);
     request = ((uint64_t)state->testdev->devfn << 40) |
               RISCV_IOMMU_TR_REQ_CTL_GO_BUSY;
+    if (nw) {
+        request |= RISCV_IOMMU_TR_REQ_CTL_NW;
+    }
     qtest_writeq(state->qts,
                  state->iommu_base + RISCV_IOMMU_REG_TR_REQ_CTL, request);
 
@@ -457,22 +480,188 @@ static void test_riscv_iommu_dbg(gconstpointer data)
      * choice to report the effective range returned by an uncached walk.
      * No DMA precedes these requests, and debug requests do not fill the IOTLB.
      */
-    response = riscv_iommu_dbg_translate(&state, iova);
+    response = riscv_iommu_dbg_translate(&state, iova, false);
     g_assert_cmphex(response, ==, cfg->expected_response);
 
     if (page_size > DBG_PAGE_SIZE) {
         /* Check both ends as well as the interior of the reported range. */
         iova &= ~(page_size - 1);
-        response = riscv_iommu_dbg_translate(&state, iova);
+        response = riscv_iommu_dbg_translate(&state, iova, false);
         g_assert_cmphex(response, ==, cfg->expected_response);
         response = riscv_iommu_dbg_translate(&state,
-                                            iova + page_size - DBG_PAGE_SIZE);
+                                            iova + page_size - DBG_PAGE_SIZE,
+                                            false);
         g_assert_cmphex(response, ==, cfg->expected_response);
     }
 
     riscv_iommu_test_teardown(&state);
 }
 
+static void riscv_iommu_warm_iotlb(RiscvIommuTestState *state, uint64_t iova)
+{
+    QPCIDevice *edu = state->testdev;
+    QPCIBar bar = state->testdev_bar;
+    QTestState *qts = state->qts;
+    uint64_t base = state->iommu_base;
+    uint64_t urq_counter = base + RISCV_IOMMU_REG_IOHPMCTR(0);
+    uint64_t miss_counter = base + RISCV_IOMMU_REG_IOHPMCTR(1);
+
+    qtest_writeq(qts, base + RISCV_IOMMU_REG_IOHPMEVT(0),
+                 RISCV_IOMMU_HPMEVENT_URQ);
+    qtest_writeq(qts, base + RISCV_IOMMU_REG_IOHPMEVT(1),
+                 RISCV_IOMMU_HPMEVENT_TLB_MISS);
+    g_assert_cmpuint(qtest_readq(qts, urq_counter), ==, 0);
+    g_assert_cmpuint(qtest_readq(qts, miss_counter), ==, 0);
+    qpci_io_writeq(edu, bar, EDU_DMA_SRC, iova);
+    qpci_io_writeq(edu, bar, EDU_DMA_DST, EDU_DMA_BUFFER);
+    qpci_io_writeq(edu, bar, EDU_DMA_COUNT, DMA_LEN);
+
+    /* Both reads reach the IOMMU, and only the first misses the IOTLB. */
+    for (unsigned i = 0; i < 2; i++) {
+        qpci_io_writeq(edu, bar, EDU_DMA_CMD, EDU_DMA_START);
+        qtest_clock_step(qts, 100 * SCALE_MS);
+        g_assert_cmphex(qpci_io_readq(edu, bar, EDU_DMA_CMD), ==, 0);
+        g_assert_cmpuint(qtest_readq(qts, urq_counter), ==, i + 1);
+        g_assert_cmpuint(qtest_readq(qts, miss_counter), ==, 1);
+    }
+}
+
+static void riscv_iommu_dbg_msi_map(QTestState *qts, QRIOMMUTransMode mode,
+                                    uint64_t iova, uint64_t gpa)
+{
+    uint64_t g_root = QRIOMMU_SPACE_OFFS + QRIOMMU_G_IOHGATP;
+    uint64_t g_l1 = g_root + 4 * DBG_PAGE_SIZE;
+    uint64_t dma_spa = DBG_TRANSLATED_PA + DBG_SUPERPAGE_SIZE;
+
+    /* Keep the next-level table outside the 16 KiB Sv39x4 root. */
+    qtest_memset(qts, g_root, 0, 4 * DBG_PAGE_SIZE);
+    qtest_memset(qts, g_l1, 0, DBG_PAGE_SIZE);
+    qtest_writeq(qts, g_root, ((g_l1 >> 12) << 10) | BIT_ULL(0));
+
+    /* Ordinary DMA reads can populate the IOTLB through the G-stage leaf. */
+    riscv_iommu_dbg_map_leaf(qts, g_l1, 0, gpa, dma_spa, DBG_SUPERPAGE_SIZE);
+
+    if (mode == QRIOMMU_TM_NESTED) {
+        uint64_t s_root = QRIOMMU_SPACE_OFFS + QRIOMMU_IOHGATP;
+        uint64_t s_l1 = QRIOMMU_SPACE_OFFS + QRIOMMU_L0_PTE_VAL;
+        uint64_t s_pte = s_root + (((iova >> 30) & 0x1ff) * sizeof(uint64_t));
+
+        /* Let the IOMMU fetch the S-stage tables through the G-stage. */
+        riscv_iommu_dbg_map_leaf(qts, g_l1, 0, 0, QRIOMMU_SPACE_OFFS,
+                                 DBG_SUPERPAGE_SIZE);
+        qtest_memset(qts, s_root, 0, DBG_PAGE_SIZE);
+        qtest_memset(qts, s_l1, 0, DBG_PAGE_SIZE);
+        qtest_writeq(qts, s_pte, ((QRIOMMU_L0_PTE_VAL >> 12) << 10) |
+                     BIT_ULL(0));
+        riscv_iommu_dbg_map_leaf(qts, s_l1, 0, iova, gpa,
+                                 DBG_SUPERPAGE_SIZE);
+    }
+}
+
+static void run_riscv_iommu_dbg_msi(QRIOMMUTransMode mode, bool warm_iotlb)
+{
+    RiscvIommuTestState state = { 0 };
+    const uint64_t msi_pt = DBG_TRANSLATED_PA + DBG_PAGE_SIZE;
+    const uint64_t mrif = msi_pt + DBG_PAGE_SIZE;
+    const uint64_t notice = mrif + DBG_PAGE_SIZE;
+    const uint64_t fq = QRIOMMU_SPACE_OFFS + QRIOMMU_FQ_BASE_ADDR;
+    const uint64_t gpa = DBG_NESTED_GPA;
+    const uint32_t basic_sentinel = 0x12345678;
+    uint64_t iova = mode == QRIOMMU_TM_G_STAGE_ONLY ?
+                    gpa : QRIOMMU_IOVA & ~(DBG_SUPERPAGE_SIZE - 1);
+    uint64_t dc, cap, msiptp, pte, fqt;
+    uint8_t mrif_before[512] = { 0 };
+    uint8_t mrif_after[sizeof(mrif_before)];
+    QTestState *qts;
+
+    if (warm_iotlb) {
+        if (!qtest_has_device("edu")) {
+            g_test_skip("EDU device not available");
+            return;
+        }
+        if (!riscv_iommu_test_setup_device(&state,
+                                          "edu,dma_mask=0xffffffffffffffff",
+                                          EDU_VENDOR_ID, EDU_DEVICE_ID)) {
+            return;
+        }
+    } else if (!riscv_iommu_test_setup(&state)) {
+        return;
+    }
+
+    qts = state.qts;
+    fqt = state.iommu_base + RISCV_IOMMU_REG_FQT;
+    cap = riscv_iommu_check(qts, state.iommu_base, mode);
+    g_assert(cap & RISCV_IOMMU_CAP_MSI_MRIF);
+    qriommu_build_translation(qts, mode, state.testdev->devfn);
+    riscv_iommu_dbg_msi_map(qts, mode, iova, gpa);
+
+    /* GPA bit 12 selects either a Basic or an MRIF interrupt file. */
+    dc = QRIOMMU_SPACE_OFFS + QRIOMMU_DC_BASE +
+         state.testdev->devfn * sizeof(struct riscv_iommu_dc);
+    msiptp = ((uint64_t)RISCV_IOMMU_DC_MSIPTP_MODE_FLAT << 60) |
+             (msi_pt >> 12);
+    qtest_writeq(qts, dc + offsetof(struct riscv_iommu_dc, msiptp), msiptp);
+    qtest_writeq(qts, dc + offsetof(struct riscv_iommu_dc, msi_addr_mask), 1);
+    qtest_writeq(qts, dc + offsetof(struct riscv_iommu_dc, msi_addr_pattern),
+                 gpa >> 12);
+
+    pte = ((DBG_TRANSLATED_PA >> 12) << 10) |
+          (RISCV_IOMMU_MSI_PTE_M_BASIC << 1) | RISCV_IOMMU_MSI_PTE_V;
+    qtest_writeq(qts, msi_pt, pte);
+    pte = ((mrif >> 9) << 7) |
+          (RISCV_IOMMU_MSI_PTE_M_MRIF << 1) | RISCV_IOMMU_MSI_PTE_V;
+    qtest_writeq(qts, msi_pt + 16, pte);
+    qtest_writeq(qts, msi_pt + 24, ((notice >> 12) << 10) | 1);
+    qtest_memwrite(qts, mrif, mrif_before, sizeof(mrif_before));
+    qtest_writel(qts, DBG_TRANSLATED_PA, basic_sentinel);
+    qtest_writel(qts, notice, 0);
+    qriommu_program_regs(qts, state.iommu_base);
+
+    if (warm_iotlb) {
+        g_assert(cap & RISCV_IOMMU_CAP_HPM);
+        riscv_iommu_warm_iotlb(&state, iova + DBG_PAGE_SIZE);
+        g_assert_cmpuint(qtest_readl(qts, fqt), ==, 0);
+    }
+
+    for (unsigned nw = 0; nw < 2; nw++) {
+        struct riscv_iommu_fq_record record;
+        uint64_t rec = fq + nw * QRIOMMU_FQ_ENTRY_SIZE;
+        uint64_t response;
+
+        response = riscv_iommu_dbg_translate(&state, iova + DBG_PAGE_SIZE, nw);
+        g_assert(response & RISCV_IOMMU_TR_RESPONSE_FAULT);
+        /* The PPN is unspecified on failure. Read CAUSE from the queue. */
+        g_assert_cmpuint(qtest_readl(qts, fqt), ==, nw + 1);
+        /* The model currently writes fault records in host byte order. */
+        qtest_memread(qts, rec, &record, sizeof(record));
+        g_assert_cmpuint(record.hdr & RISCV_IOMMU_FQ_HDR_CAUSE, ==,
+                         RISCV_IOMMU_FQ_CAUSE_TTYPE_BLOCKED);
+        g_assert_cmphex(record.hdr & RISCV_IOMMU_FQ_HDR_DID, ==,
+                         (uint64_t)state.testdev->devfn << 40);
+        g_assert_cmphex(record.iotval, ==, iova + DBG_PAGE_SIZE);
+
+        response = riscv_iommu_dbg_translate(&state, iova, nw);
+        g_assert_cmphex(response, ==, (DBG_TRANSLATED_PA >> 12) << 10);
+        g_assert_cmpuint(qtest_readl(qts, fqt), ==, nw + 1);
+    }
+    qtest_memread(qts, mrif, mrif_after, sizeof(mrif_after));
+    g_assert_cmpmem(mrif_after, sizeof(mrif_after),
+                    mrif_before, sizeof(mrif_before));
+    g_assert_cmphex(qtest_readl(qts, DBG_TRANSLATED_PA), ==, basic_sentinel);
+    g_assert_cmphex(qtest_readl(qts, notice), ==, 0);
+    riscv_iommu_test_teardown(&state);
+}
+
+static void test_riscv_iommu_dbg_msi(gconstpointer data)
+{
+    run_riscv_iommu_dbg_msi(GPOINTER_TO_UINT(data), false);
+}
+
+static void test_riscv_iommu_dbg_msi_cached(void)
+{
+    run_riscv_iommu_dbg_msi(QRIOMMU_TM_NESTED, true);
+}
+
 static void riscv_iommu_sys_set_wsi(QTestState *qts, bool wsi)
 {
     uint64_t base = VIRT_RISCV_IOMMU_BASE;
@@ -910,6 +1099,14 @@ int main(int argc, char **argv)
                    test_riscv_iommu_g_stage_only);
     qtest_add_func("/iommu-testdev/translation/ns-nested",
                    test_riscv_iommu_nested);
+    qtest_add_data_func("/iommu-testdev/debug/msi-g-stage",
+                        GUINT_TO_POINTER(QRIOMMU_TM_G_STAGE_ONLY),
+                        test_riscv_iommu_dbg_msi);
+    qtest_add_data_func("/iommu-testdev/debug/msi-nested",
+                        GUINT_TO_POINTER(QRIOMMU_TM_NESTED),
+                        test_riscv_iommu_dbg_msi);
+    qtest_add_func("/edu/debug/msi-nested-cached",
+                   test_riscv_iommu_dbg_msi_cached);
     for (unsigned i = 0; i < G_N_ELEMENTS(debug_tests); i++) {
         g_autofree char *path = g_strdup_printf("/iommu-testdev/debug/%s",
                                                debug_tests[i].name);
-- 
2.43.0


