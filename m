Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED31A606A333
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 03:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ua5nIukY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfqyQ-00051p-Kc; Mon, 21 Dec 2026 22:55:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fritchleybohrer@gmail.com>)
 id 1xfqyP-00051I-Bu
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 22:55:37 -0500
Received: from mail-pj2-x02.google.com ([2607:f8b0:4864:39::2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <fritchleybohrer@gmail.com>)
 id 1xfqyN-0006Vr-MC
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 22:55:37 -0500
Received: by mail-pj2-x02.google.com with SMTP id
 98e67ed59e1d1-3bb8e6d04f8so121134a91.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 19:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797911734; x=1798516534; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KEYEgRP1FxjzIwXmMkk4A4Sn3NK+gFwwvresvvHCiuQ=;
 b=ua5nIukYT8wAW31xMk7P8LhVCWw1zyW9gt5etyS3NLcPCuOrMNjAwVsXaL/OE5dvw3
 ITaCvu4RNEiQ/io++oWHuXJIHqiu8psKbajMdQvBU9jPq2W3ClShf4OZFPvpZ7Hp4/Ci
 +r1nLRO7O9/B8tajyXst+tbZyaA5KSlAvQWimoLX3bmIPli5qoUKW2DsETpOcaMWdAcn
 kfSROoIo42ihierIiDBXG8imTRRxhs7d2I9HQmVBXy5vOuY45GyDr5/CmnNFjO7RYA/F
 8k6LHzafkDpsDj5DQGuuOhqRJIti9ctcJlOIc+cuCDkWbLyHxsQ4bYWdbP6GUK1VOr+3
 48sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797911734; x=1798516534;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=KEYEgRP1FxjzIwXmMkk4A4Sn3NK+gFwwvresvvHCiuQ=;
 b=J/g1o8rX1zkG4BuT36szhsl8b63JhKKHjIdGCwS/oqn2z3WHl+rKZxGjMMjvln5Lec
 LJjFxoDkKuJKIQ4E4Gh3whJBYVaCsWxWbd6KSsRcDTR20WDU5wccrPRslnhxD58TplOz
 tZuwVWHMQMI+9AInYachp4n1Mc46S5nfSM1ub74xOyGSvt9eZcOh1MOmnb4b+VlMXCjl
 addVb+BPIlhbwaUWe5xgrbb0cICB6kkDECuF1zjpaELjJi9zqg9aZ419UXWgOridu7IV
 EMFJw6hGuXBQUWJ0+lKQM80ApOwTf5yWl388Pp0+Koxfp0uD42KrtVhBmJypAnqJMd8G
 3rIg==
X-Forwarded-Encrypted: i=1;
 AL+hErFQnm3y7E3Io4E5bv1mq79/KepGwj2zz5Z1eQE0xlMKdnYmX6Wh49TpYSR08x6oAB8V2sAeDSRaMMAh@nongnu.org
X-Gm-Message-State: AB4q+uHFYo30iqGkJg2mTzyxKSUK8NDpeLpSBp5aWftMQtxP/GeWa0UO
 r2ESf2DgoJsZpec+YIBO4Qp8Gjb3mAhCwl4bql8dcIK5chTBfVuzh3tA
X-Gm-Gg: AZFdTZeD2ryezhASmj7nsmrCt3JA18zoPtgK8dirRtLBYBig10iWLdyhcYhx4kXoPJV
 Hwcb5ZtDoWFgIvibQyDvQxXIQbNq6OuQJoUGqOWO09d/CmgWLLTufls3hhqGgB++3oZJTmfEE1T
 xPGPHgPbPX0gfhR17AKOq0gu2+zsKRCyq1ca4N7EoGi1O3NXAxHrKWN1V+kaWaItibz9wCuuIVj
 RK0CcI9rKl6CgHNne9Fh2VuKuL07NtBOiuZqHJ6Or6LCklxViFY18ejZ94jt0kiELF8A3NZzuj4
 zSNUba47SSnnF5g32sEF5j2FQKehA7ldEmv+04qGdICUm/5spetKOunFFHwyKyCs0zrKsC5ycEU
 n1+Vwljt5MmecFXRnKUnVIuiNwxDBjRC/vxCUiN+IO/5RdNfLarFjiWKaj3AXvsb6Wia7co1xut
 qZHBhtMiKfniWM92m8qT0+VqdRKy/E9nXn2NS7XbmMgBPzZ7PUVNmVWFBfV1cI4Eqg0T+xtY8Ae
 yCb1H4VWbj3xzKoRpspB90ipeDRCE3v4siiwLAOLiZkaGyjpSoSVfAVTppRkeHImb4D2Y1OeS3j
 eoGggIo37bIQTQfWEuAS27VJK5tmJfs6ppoTIqVAPysLMv0Re2utS7cLvKM4Nk9v2Ii6A18PmEA
 Dv68=
X-Received: by 2002:a17:90b:2745:b0:3b0:a970:caad with SMTP id
 98e67ed59e1d1-3bbbb6bc28fmr718150a91.28.1797911734164; 
 Mon, 21 Dec 2026 19:55:34 -0800 (PST)
Received: from Dell-WorkStation.localdomain ([149.118.62.92])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce41d153c34sm7052236a12.20.2026.12.21.19.55.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 19:55:33 -0800 (PST)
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
Subject: [PATCH v3 1/2] hw/riscv/iommu: Extract MSI PTE fetching
Date: Tue, 22 Dec 2026 11:55:00 +0800
Message-ID: <20261222035501.394486-2-fritchleybohrer@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222035501.394486-1-fritchleybohrer@gmail.com>
References: <20261222035501.394486-1-fritchleybohrer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:39::2;
 envelope-from=fritchleybohrer@gmail.com; helo=mail-pj2-x02.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Extract MSI PTE fetching and validation from riscv_iommu_msi_write()
into a separate helper. This allows the MSI PTE parsing logic to be
reused by register-based debug translation requests without delivering
an interrupt.

No functional change intended.

Signed-off-by: Zephyr Li <fritchleybohrer@gmail.com>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>
---
 hw/riscv/riscv-iommu.c | 75 +++++++++++++++++++++++++-----------------
 1 file changed, 45 insertions(+), 30 deletions(-)

diff --git a/hw/riscv/riscv-iommu.c b/hw/riscv/riscv-iommu.c
index 5209ed2..7577041 100644
--- a/hw/riscv/riscv-iommu.c
+++ b/hw/riscv/riscv-iommu.c
@@ -641,43 +641,37 @@ static void riscv_iommu_report_fault(RISCVIOMMUState *s,
     riscv_iommu_fault(s, &ev);
 }
 
-/* Redirect MSI write for given GPA. */
-static MemTxResult riscv_iommu_msi_write(RISCVIOMMUState *s,
-    RISCVIOMMUContext *ctx, uint64_t gpa, uint64_t data,
-    unsigned size, MemTxAttrs attrs)
+/* Fetch and validate an MSI PTE, leaving fault reporting to the caller. */
+static MemTxResult riscv_iommu_msi_pte_fetch(RISCVIOMMUState *s,
+    RISCVIOMMUContext *ctx, uint64_t gpa, uint64_t pte[2], int *cause)
 {
     MemTxResult res;
     dma_addr_t addr;
     uint64_t intn;
     size_t offset;
-    uint32_t n190;
-    uint64_t pte[2];
-    int fault_type = RISCV_IOMMU_FQ_TTYPE_UADDR_WR;
-    int cause;
 
     /* Interrupt File Number */
     intn = riscv_iommu_pext_u64(PPN_DOWN(gpa), ctx->msi_addr_mask);
-    offset = intn * sizeof(pte);
+    offset = intn * 2 * sizeof(*pte);
 
     /* fetch MSI PTE */
     addr = PPN_PHYS(get_field(ctx->msiptp, RISCV_IOMMU_DC_MSIPTP_PPN));
     if (addr & offset) {
         /* Interrupt file number out of range */
-        res = MEMTX_ACCESS_ERROR;
-        cause = RISCV_IOMMU_FQ_CAUSE_MSI_LOAD_FAULT;
-        goto err;
+        *cause = RISCV_IOMMU_FQ_CAUSE_MSI_LOAD_FAULT;
+        return MEMTX_ACCESS_ERROR;
     }
 
     addr |= offset;
-    res = dma_memory_read(s->target_as, addr, &pte, sizeof(pte),
-            MEMTXATTRS_UNSPECIFIED);
+    res = dma_memory_read(s->target_as, addr, pte, 2 * sizeof(*pte),
+                          MEMTXATTRS_UNSPECIFIED);
     if (res != MEMTX_OK) {
         if (res == MEMTX_DECODE_ERROR) {
-            cause = RISCV_IOMMU_FQ_CAUSE_MSI_PT_CORRUPTED;
+            *cause = RISCV_IOMMU_FQ_CAUSE_MSI_PT_CORRUPTED;
         } else {
-            cause = RISCV_IOMMU_FQ_CAUSE_MSI_LOAD_FAULT;
+            *cause = RISCV_IOMMU_FQ_CAUSE_MSI_LOAD_FAULT;
         }
-        goto err;
+        return res;
     }
 
     le64_to_cpus(&pte[0]);
@@ -690,9 +684,8 @@ static MemTxResult riscv_iommu_msi_write(RISCVIOMMUState *s,
          * defined.". We'll abort with cause = 262 for this
          * case too.
          */
-        res = MEMTX_ACCESS_ERROR;
-        cause = RISCV_IOMMU_FQ_CAUSE_MSI_INVALID;
-        goto err;
+        *cause = RISCV_IOMMU_FQ_CAUSE_MSI_INVALID;
+        return MEMTX_ACCESS_ERROR;
     }
 
     switch (get_field(pte[0], RISCV_IOMMU_MSI_PTE_M)) {
@@ -713,11 +706,40 @@ static MemTxResult riscv_iommu_msi_write(RISCVIOMMUState *s,
          * In other words, bits 62:54 and 9:3 of pte[0] are reserved.
          */
         if (pte[0] & (GENMASK_ULL(62, 54) | GENMASK_ULL(9, 3))) {
-            res = MEMTX_DECODE_ERROR;
-            cause = RISCV_IOMMU_FQ_CAUSE_MSI_MISCONFIGURED;
-            goto err;
+            *cause = RISCV_IOMMU_FQ_CAUSE_MSI_MISCONFIGURED;
+            return MEMTX_DECODE_ERROR;
         }
+        break;
+    case RISCV_IOMMU_MSI_PTE_M_MRIF:
+        break;
+    default:
+        *cause = RISCV_IOMMU_FQ_CAUSE_MSI_MISCONFIGURED;
+        return MEMTX_ACCESS_ERROR;
+    }
 
+    return MEMTX_OK;
+}
+
+/* Redirect MSI write for given GPA. */
+static MemTxResult riscv_iommu_msi_write(RISCVIOMMUState *s,
+    RISCVIOMMUContext *ctx, uint64_t gpa, uint64_t data,
+    unsigned size, MemTxAttrs attrs)
+{
+    MemTxResult res;
+    dma_addr_t addr;
+    uint64_t intn;
+    uint32_t n190;
+    uint64_t pte[2];
+    int fault_type = RISCV_IOMMU_FQ_TTYPE_UADDR_WR;
+    int cause;
+
+    res = riscv_iommu_msi_pte_fetch(s, ctx, gpa, pte, &cause);
+    if (res != MEMTX_OK) {
+        goto err;
+    }
+
+    if (get_field(pte[0], RISCV_IOMMU_MSI_PTE_M) ==
+        RISCV_IOMMU_MSI_PTE_M_BASIC) {
         /* MSI Pass-through mode */
         addr = PPN_PHYS(get_field(pte[0], RISCV_IOMMU_MSI_PTE_PPN));
 
@@ -732,13 +754,6 @@ static MemTxResult riscv_iommu_msi_write(RISCVIOMMUState *s,
         }
 
         return MEMTX_OK;
-    case RISCV_IOMMU_MSI_PTE_M_MRIF:
-        /* MRIF mode, continue. */
-        break;
-    default:
-        res = MEMTX_ACCESS_ERROR;
-        cause = RISCV_IOMMU_FQ_CAUSE_MSI_MISCONFIGURED;
-        goto err;
     }
 
     /*
-- 
2.43.0


