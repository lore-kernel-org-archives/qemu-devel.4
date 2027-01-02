Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81DB5606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:37:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UmEGk4/1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvVI-0004Ra-No; Sat, 02 Jan 2027 04:34:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvVH-0004PJ-1f
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:34:23 -0500
Received: from mail-dl1-x122f.google.com ([2607:f8b0:4864:20::122f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvVE-0000pN-V3
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:34:22 -0500
Received: by mail-dl1-x122f.google.com with SMTP id
 a92af1059eb24-1b5ffcf1681so12366088c88.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882459; x=1799487259;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Lyw0bxcgokVw9FW0dWEZagw3uHqKVyxC1kCacYmINhk=;
 b=UmEGk4/1/HtljHHwXJhG4lrTfDUMOuW5NULxxrXARRqm54qu9rqfXl82TZOikIVmJP
 adafT85ZW9sRzexMtvxy7lsNYKCeAWKmTaYvIq8h3KP2B/UaaLAJhwt7m6s4YBkJ+/5k
 S1vV+y30B5mvQGuwuxCluZFp5YIJxJiirYtDNGV27qg37OD2N08EmpyBtm4MpuWlYzyK
 qMhq+B32xHU2+VE0mouc9/SkXTkD266Nvj1NMtBLrorMhxwa5UK49cBANeLCrNMX14ZG
 tlh5dEGzGHQv/MoESG1bFOicp06SRoBKB1f/O3H4eOdnhEpMGO9+96S78hS7k6cNvpEQ
 q25Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882459; x=1799487259;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Lyw0bxcgokVw9FW0dWEZagw3uHqKVyxC1kCacYmINhk=;
 b=fpLFrU8oiDZ/K44VKzIjReJ2lgl8FRVFsGPCQlGFJ1Y4Xrylt1A0Hr1TXyXYE56iWU
 uMXOr9eruEsP5UC+d5OwjLKpP81sd2smFavhCuesjg1XiQ4N3xdWQO9t/IJOEJMraU/M
 mPrITPOMGNFdHuNyaCwRmM4sEBmD/BkfAtl6P6qArIvUWlof2FAnIAYCzNTRM7slQJMn
 Ycg6gJlerr7NYUcimk8NBFumylTeKFuuQ17Ji5wDxDAMHDxx0JhIK+zQ7uSfNQYIn2ON
 HgWtKYB40EJbnT3Yjwy6tbXHkNR1Iab9ew7qgvPhTs/iyoympDlkVAqfUM5MpsKE5jY4
 JYCA==
X-Gm-Message-State: AB4q+uGU3a8zTRTD4Q0YAEfAzaRvFOcFGuAd1PbRmHRnInOiCgIsrHSC
 UZ3wMqhXmoDe112DgobGWdvvxp1mBdkouGrs5xaUWKXNsY3JQT/vCvF82W6s4NVDCG5VhzTXeWY
 e8h344Sg=
X-Gm-Gg: AZFdTZe/+uWL9sEOIH2Kxp6x8Mii70YrKm/bTZbIXRUH+yMRxFmE1M76GPQG7vAhOO0
 QJJjWUhsXmMt/xV4oQzkM9VPrvAE9Q5DW+kREoKK7J472s6cXK5h2pPFerUeKp+R3lF7q8Yzz29
 cTak5u/RWIK+lQQwSGN8AQHzKtTcN3l08AYN692+oBJ3RFBJsTAFwQKeF9TQfGeRexhB94jIPMv
 QrLtabdwqaG8zLrnRDqdmg7+M1udVm2dHbCYEXKRYwvw06jeAjz69L/k2ScOFFPfbWwT7BMhw4N
 8j2n7dsq/Czd+06lVWUKTnGih6VJyHxg0k21cZC4gPces2Q1LdpY/cuCwz/8+Mt2VcohxwGiOp/
 YgsQuHctLgWFzyEwn9OKkYNvCzYuaGFbGBeEnM2ZVdHe6eySMYiVnlX22R8EoNFxgsTyJy7f8DE
 xfp9BC4SxUQhs8DrobxMvgABThlKgyZ8xUEAqaFGneQfjMJRYhS46s9pg/mQT7jHKwTqj9Umg5m
 o0f6qXtX/rbAepRMKC+A+msl4XiCnAbt0VtKGNn+xISTuwqfL6V973Seni8wSEMkRPqX6XIl64h
 fpJjXOj4ufeioT07gYvcUtkMqUpZRv2Q1vHHB4/iW84I0ZE2S1hwADWXxw6Zyv4yym8qUoLyEEV
 P
X-Received: by 2002:a05:7022:b151:20b0:1c3:439b:ba4d with SMTP id
 a92af1059eb24-1c9ba353ee7mr32552205c88.30.1798882459110; 
 Sat, 02 Jan 2027 01:34:19 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.34.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:34:18 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 34/88] include/exec/tlb-common: Move CPUTLBEntryFull from
 hw/core/cpu.h
Date: Sat,  2 Jan 2027 20:32:05 +1100
Message-ID: <20270102093259.2313570-35-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122f;
 envelope-from=richard.henderson@linaro.com; helo=mail-dl1-x122f.google.com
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

CPUTLBEntryFull structures are no longer directly included within
the CPUState structure.  Move the structure definition out of cpu.h
to reduce visibility.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/exec/tlb-common.h | 84 +++++++++++++++++++++++++++++++++++++++
 include/hw/core/cpu.h     | 82 --------------------------------------
 2 files changed, 84 insertions(+), 82 deletions(-)

diff --git a/include/exec/tlb-common.h b/include/exec/tlb-common.h
index e1d4398893..c3c5084b83 100644
--- a/include/exec/tlb-common.h
+++ b/include/exec/tlb-common.h
@@ -19,6 +19,8 @@
 #ifndef EXEC_TLB_COMMON_H
 #define EXEC_TLB_COMMON_H 1
 
+#include "qemu/interval-tree.h"
+
 #define CPU_TLB_ENTRY_BITS  6
 
 /* Minimalized TLB entry for use by TCG fast path. */
@@ -61,4 +63,86 @@ typedef struct CPUTLBDescFast {
     CPUTLBEntry *table;
 } CPUTLBDescFast QEMU_ALIGNED(2 * sizeof(void *));
 
+/*
+ * The full TLB entry, which is not accessed by generated TCG code,
+ * so the layout is not as critical as that of CPUTLBEntry. This is
+ * also why we don't want to combine the two structs.
+ */
+struct CPUTLBEntryFull {
+    /* @section contains physical section. */
+    MemoryRegionSection *section;
+
+    /*
+     * @xlat_offset: TARGET_PAGE_BITS aligned offset which must be added to
+     * the virtual address to obtain:
+     *   + the ram_addr_t of the target RAM (if the physical section
+     *     number is PHYS_SECTION_NOTDIRTY or PHYS_SECTION_ROM)
+     *   + the offset within the target MemoryRegion (otherwise)
+     */
+    hwaddr xlat_offset;
+
+    /*
+     * @host_offset: TARGET_PAGE_BITS aligned offset which must be added to
+     * the virtual address to obtain the host address of the target RAM.
+     */
+    uintptr_t host_offset;
+
+    /*
+     * @phys_addr contains the physical address in the address space
+     * given by cpu_asidx_from_attrs(cpu, @attrs).
+     */
+    hwaddr phys_addr;
+
+    /* @attrs contains the memory transaction attributes for the page. */
+    MemTxAttrs attrs;
+
+    /* @prot contains the original protections for the page. */
+    uint8_t prot;
+
+    /* @xlat_prot contains the post-iommu protections for the page. */
+    uint8_t xlat_prot;
+
+    /* @lg_page_size contains the log2 of the page size. */
+    uint8_t lg_page_size;
+
+    /* Additional tlb flags requested by tlb_fill. */
+    uint8_t tlb_fill_flags;
+
+    /*
+     * Allow target-specific additions to this structure.
+     * This may be used to cache items from the guest cpu
+     * page tables for later use by the implementation.
+     */
+    union {
+        /*
+         * Cache the attrs and shareability fields from the page table entry.
+         *
+         * For ARMMMUIdx_Stage2*, pte_attrs is the S2 descriptor bits [5:2].
+         * Otherwise, pte_attrs is the same as the MAIR_EL1 8-bit format.
+         * For shareability and guarded, as in the SH and GP fields respectively
+         * of the VMSAv8-64 PTEs.
+         */
+        struct {
+            uint8_t pte_attrs;
+            uint8_t shareability;
+            bool guarded;
+        } arm;
+    } extra;
+
+    /*
+     * @itree: The start/last members describe the virtual address range
+     * translated by this entry.
+     */
+    IntervalTreeNode itree;
+
+    /*
+     * @ftree: The start/last members describe the virtual address range
+     * flushed by this entry.  Some targets have two-stage page tables,
+     * and may have different page sizes for the two stages.  In this case
+     * @itree will report the minimum of the two pages and @ftree will
+     * report the maximum of the two pages.
+     */
+    IntervalTreeNode ftree;
+};
+
 #endif /* EXEC_TLB_COMMON_H */
diff --git a/include/hw/core/cpu.h b/include/hw/core/cpu.h
index 675c937ca2..3b9c969876 100644
--- a/include/hw/core/cpu.h
+++ b/include/hw/core/cpu.h
@@ -214,88 +214,6 @@ struct CPUClass {
 #define NB_MMU_MODES 22
 typedef uint32_t MMUIdxMap;
 
-/*
- * The full TLB entry, which is not accessed by generated TCG code,
- * so the layout is not as critical as that of CPUTLBEntry. This is
- * also why we don't want to combine the two structs.
- */
-struct CPUTLBEntryFull {
-    /* @section contains physical section. */
-    MemoryRegionSection *section;
-
-    /*
-     * @xlat_offset: TARGET_PAGE_BITS aligned offset which must be added to
-     * the virtual address to obtain:
-     *   + the ram_addr_t of the target RAM (if the physical section
-     *     number is PHYS_SECTION_NOTDIRTY or PHYS_SECTION_ROM)
-     *   + the offset within the target MemoryRegion (otherwise)
-     */
-    hwaddr xlat_offset;
-
-    /*
-     * @host_offset: TARGET_PAGE_BITS aligned offset which must be added to
-     * the virtual address to obtain the host address of the target RAM.
-     */
-    uintptr_t host_offset;
-
-    /*
-     * @phys_addr contains the physical address in the address space
-     * given by cpu_asidx_from_attrs(cpu, @attrs).
-     */
-    hwaddr phys_addr;
-
-    /* @attrs contains the memory transaction attributes for the page. */
-    MemTxAttrs attrs;
-
-    /* @prot contains the original protections for the page. */
-    uint8_t prot;
-
-    /* @xlat_prot contains the post-iommu protections for the page. */
-    uint8_t xlat_prot;
-
-    /* @lg_page_size contains the log2 of the page size. */
-    uint8_t lg_page_size;
-
-    /* Additional tlb flags requested by tlb_fill. */
-    uint8_t tlb_fill_flags;
-
-    /*
-     * Allow target-specific additions to this structure.
-     * This may be used to cache items from the guest cpu
-     * page tables for later use by the implementation.
-     */
-    union {
-        /*
-         * Cache the attrs and shareability fields from the page table entry.
-         *
-         * For ARMMMUIdx_Stage2*, pte_attrs is the S2 descriptor bits [5:2].
-         * Otherwise, pte_attrs is the same as the MAIR_EL1 8-bit format.
-         * For shareability and guarded, as in the SH and GP fields respectively
-         * of the VMSAv8-64 PTEs.
-         */
-        struct {
-            uint8_t pte_attrs;
-            uint8_t shareability;
-            bool guarded;
-        } arm;
-    } extra;
-
-    /*
-     * @itree: The start/last members describe the virtual address range
-     * translated by this entry.
-     */
-    IntervalTreeNode itree;
-
-    /*
-     * @ftree: The start/last members describe the virtual address range
-     * flushed by this entry.  Some targets have two-stage page tables,
-     * and may have different page sizes for the two stages.  In this case
-     * @itree will report the minimum of the two pages and @ftree will
-     * report the maximum of the two pages.
-     */
-    IntervalTreeNode ftree;
-};
-
 /*
  * Data elements that are per MMU mode, minus the bits accessed by
  * the TCG fast path.
-- 
2.53.0


