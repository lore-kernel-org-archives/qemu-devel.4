Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6360C606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 15:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EZKWwuu1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgOWZ-0002q0-Aw; Wed, 23 Dec 2026 10:45:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xgOWV-0002oz-Cd
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:45:04 -0500
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xgOWR-0006EM-1P
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:45:01 -0500
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4f13ac1b76bso779628f8f.1
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 07:44:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798040696; x=1798645496; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dYn2OrRn3A6wLehl5SACPtWtKV6S3F9pXqIAiSgYvLo=;
 b=EZKWwuu13XzIAjm/JOei0Vv6PwZZ8JXDFnWkPN7LaGfJHguxhfCp93Ivqe5Hd+OIpe
 rekNLdimvWc6aTDdlKcgsmaJyKAvyH+WmYHG77qDCD50qgrhXSgb/c0zUSFF5aGopamZ
 GyccjbSWBZIwe7sa4M9HwdKS4uznXYWt+PZg/pqQDiEWRUiY3I0PVEYxTbY7xEh2sV1k
 wbsoQKaOHYAbAeXpKXzrkBx7X8Ljcsck90cGxSY6h1FhH+o3JvG5mmDjYP1sfdyzdVPy
 vHu1zBfECbyjY57RpNBEhjMw645UCMTk/yA2DV1/93nfQ6OjT9qOZKtM7Y6YV4HeY3rs
 E/+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798040696; x=1798645496;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dYn2OrRn3A6wLehl5SACPtWtKV6S3F9pXqIAiSgYvLo=;
 b=Zm2JFTAjTU4XvPEQoVQZGMG+9rKkN4RK5T/q7eq7p5lqbGLQQpwYLZJ32FXgKl9Voe
 reLGiVwgP0xuwNDYHs39cfPmVIlrca46ME5vVentS3fRfX+l7xaziGyc6KuTu5FxNGYB
 ZG5+JdGBcNBWj8pPkb6aWg7eBi12BKSJC4QV+1XyuYm+SvGaYb0/oR6HEP//WtLftcpz
 JSho+HWaYo8TXP/eJlwnbollcdIPeOFW9FwcJP7WtOFssKZb4qW+MIBidgB40+hfXsMs
 3zHgtHregCMqgqwBoOMaWi+Kp/jku2FUT4stDuC80txv4gxnBB+ybRKtoVpOe1Y9Hxol
 eSEQ==
X-Gm-Message-State: AB4q+uFy1zFOy4iQdHtSMNZGqk+t6NW+FNibyi3RK7dcduCg26rl1FiM
 pbIU8LbeonBgjvcFLpPTyyyPAr+/ogjmQuT0GALwf+hsnqg3mEOdiKK7anlu/9sRK0Q=
X-Gm-Gg: AZFdTZfcsc6eooBHPqJ6vq+UIumkZXLvIRrZ1Spm+KT3hsI9Rmodd8ZsNEybKOjfzU3
 W9o2NFh9pISEPFMapQbDaf/OT3Q9Sa8OckD7w2H/qpxr96XLYcUPkec7kg/mi0C919bipDkDhQa
 dmUPB8iq+jiNf04IX77w76QpEIUD/npL8dHY64JwwvOnHtQAe7a8ukBvWzoo+uDQUoVF4lyHcBi
 XVGUghgy446ZD4ELoLgwIZm9lweXR1kipHkdKsD609Ns6P62B1aadzmcBZxbL6GN9fFdKbOEU8j
 q++SEQqgpnU1CaKTOHZ1IFdzAQcEEvz2hXzX8XTkNl5W9AvVJRPR4Oy5sDofUtsyyrbX3oZGutB
 7yAPJ8liJF8f3nESwbz3RjBPoZSki27CBXOtndYVNJ59vkKtLdt3U/pDEYE/DWTnvrSoeyzQdrG
 p9vFnrAx30DkwyLUL7trX/yc7H0WbVNa8vRqpxDNO/1aVl1asRqZJxf747zdU66Vf0bfcBmrhAm
 CqXTdC87iQY0tdDpWV4IDsNuexNQMTmmh9MGVxw4Oquk0mnURKGoQjTvOh9Yc/p0BEVl4aHJyfS
 n/AVF8ul3wuZZ3PaTrIFOYxLsVmUI5emxU0/dL15uxyeZrE7BlFSGr8QWruH4qZ7bBk5ZPuuEIz
 D
X-Received: by 2002:adf:e008:0:10b0:4a7:1428:13dd with SMTP id
 ffacd0b85a97d-4effe7bd25fmr8041590f8f.21.1798040695876; 
 Wed, 23 Dec 2026 07:44:55 -0800 (PST)
Received: from [127.0.1.1] ([2a10:d582:31e:0:66d4:a5ec:4a17:de30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efd74898d5sm24616626f8f.25.2026.12.23.07.44.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:44:55 -0800 (PST)
From: Jim MacArthur <jim.macarthur@linaro.org>
Date: Wed, 23 Dec 2026 15:44:49 +0000
Subject: [PATCH v4 1/2] hw/arm/smmuv3: define Root registers and
 x-root-offset flag
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-jmac-smmu-root-registers-v4-1-8bde347fe9e6@linaro.org>
References: <20261223-jmac-smmu-root-registers-v4-0-8bde347fe9e6@linaro.org>
In-Reply-To: <20261223-jmac-smmu-root-registers-v4-0-8bde347fe9e6@linaro.org>
To: qemu-devel@nongnu.org
Cc: Eric Auger <eric.auger@redhat.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Leif Lindholm <leif.lindholm@oss.qualcomm.com>, 
 Gustavo Romero <gromero@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Jim MacArthur <jim.macarthur@linaro.org>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
X-Mailer: b4 0.17-dev-6be7c
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=jim.macarthur@linaro.org; helo=mail-wr1-x42c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

From: Pierrick Bouvier <pierrick.bouvier@linaro.org>

Adds all the non-optional SMMUv3.3 Root registers. These registers
do nothing at the moment, but accessors are provided for future
use. Also adds migration for the new state.

The extra space will only be allocated if x-root-offset is >1. This
is zero by default, and in most machines the Root registers will be
outside the SMMU register space and hence inaccessible.

Based on original work by Pierrick Bouvier <pierrick.bouvier@linaro.org>

Signed-off-by: Jim MacArthur <jim.macarthur@linaro.org>
---
 hw/arm/smmuv3.c                | 303 ++++++++++++++++++++++++++++++++++++++++-
 hw/arm/trace-events            |   2 +
 include/hw/arm/smmuv3-common.h |  26 ++++
 include/hw/arm/smmuv3.h        |  14 ++
 4 files changed, 344 insertions(+), 1 deletion(-)

diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
index 96fefd4b85..d905769c04 100644
--- a/hw/arm/smmuv3.c
+++ b/hw/arm/smmuv3.c
@@ -316,6 +316,14 @@ static void smmuv3_init_id_regs(SMMUv3State *s)
     s->idr[5] = FIELD_DP32(s->idr[5], IDR5, GRAN64K, 1);
     s->aidr = 0x1;
     smmuv3_accel_idr_override(s);
+
+    /*
+     * Initialize Root bank. This register is inaccessible if we don't have
+     * Root, so the value can be 1 in all cases.
+     */
+    s->root.idr0 = FIELD_DP32(s->root.idr0, ROOT_IDR0, ROOT_IMPL, 1);
+    /* Set this to 1 when SMMU Realms are implemented */
+    s->root.idr0 = FIELD_DP32(s->root.idr0, ROOT_IDR0, REALM_IMPL, 0);
 }
 
 bool smmuv3_ats_enabled(SMMUv3State *s)
@@ -343,6 +351,11 @@ static void smmuv3_reset(SMMUv3State *s)
     s->gerrorn = 0;
     s->statusr = 0;
     s->gbpa = SMMU_GBPA_RESET_VAL;
+
+    s->root.cr0 = 0;
+    s->root.cr0ack = 0;
+    s->root.gpf_far = 0;
+    s->root.gpt_cfg_far = 0;
 }
 
 static int smmu_get_ste(SMMUv3State *s, dma_addr_t addr, STE *buf,
@@ -1845,6 +1858,127 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
     return MEMTX_OK;
 }
 
+/*
+ * Check we are from the Root PA space to read from or write to the
+ * SMMU Root register area.
+ */
+static bool smmu_check_root_access(SMMUv3State *s, MemTxAttrs attrs,
+                                   hwaddr offset, bool is_read)
+{
+    /* Check if the access is from Root PA */
+    if (attrs.space != ARMSS_Root) {
+        qemu_log_mask(LOG_GUEST_ERROR,
+            "%s: Non-root %s attempt at offset 0x%" PRIx64 " (%s)\n",
+            __func__, is_read ? "read" : "write", offset,
+            is_read ? "RAZ" : "WI");
+        return false;
+    }
+    return true;
+}
+
+static MemTxResult smmu_root_writel(SMMUv3State *s, hwaddr offset,
+                                    uint64_t data, MemTxAttrs attrs)
+{
+    switch (offset) {
+    case A_ROOT_IDR0:
+    case A_ROOT_IIDR:
+    case A_ROOT_CR0ACK:
+        /* RO registers, write ignored */
+        return MEMTX_OK;
+    case A_ROOT_TLBI_CTRL:
+        /* Optional, not implemented. Present if IDR0.RGPTM == 1 */
+        return MEMTX_OK;
+    case A_ROOT_GPT_BASE_UPDATE:
+        /* Unimplemented at present; has side effects */
+        return MEMTX_OK;
+    case A_ROOT_CR0:
+        s->root.cr0 = data;
+        s->root.cr0ack = s->root.cr0;
+        return MEMTX_OK;
+    default:
+        qemu_log_mask(LOG_UNIMP,
+                      "%s unhandled 32-bit access at 0x%"PRIx64" (WI)\n",
+                      __func__, offset);
+        /*
+         * Locations not associated with a register (including registers that we
+         * have not implemented yet) are RES0, and will follow RAZ/WI behaviour.
+         */
+        return MEMTX_OK;
+    }
+}
+
+static MemTxResult smmu_root_writell(SMMUv3State *s, hwaddr offset,
+                                     uint64_t data, MemTxAttrs attrs)
+{
+    switch (offset) {
+    case A_ROOT_GPT_BASE:
+        s->root.gpt_base = data;
+        return MEMTX_OK;
+    case A_ROOT_GPT_BASE_CFG:
+        s->root.gpt_base_cfg = data;
+        return MEMTX_OK;
+    case A_ROOT_GPF_FAR:
+        s->root.gpf_far = data;
+        return MEMTX_OK;
+    case A_ROOT_GPT_CFG_FAR:
+        s->root.gpt_cfg_far = data;
+        return MEMTX_OK;
+    case A_ROOT_TLBI:
+        /* Optional, not implemented. Present if ROOT_IDR0.RGPTM == 1 */
+        return MEMTX_OK;
+    case A_ROOT_GPT_BASE2:
+        s->root.gpt_base2 = data;
+        return MEMTX_OK;
+    case A_ROOT_GPCBW:
+        /* Optional, not implemented. Present if ROOT_IDR0.GPTS == 1 */
+        return MEMTX_OK;
+    default:
+        qemu_log_mask(LOG_UNIMP,
+                      "%s unhandled 64-bit access at 0x%"PRIx64" (WI)\n",
+                      __func__, offset);
+        /* RES0; See smmu_root_writel */
+        return MEMTX_OK;
+    }
+}
+
+static MemTxResult smmu_write_root(SMMUv3State *s, hwaddr offset, uint64_t data,
+                                   unsigned size, MemTxAttrs attrs)
+{
+    MemTxResult r;
+
+    switch (size) {
+    case 8:
+        r = smmu_root_writell(s, offset, data, attrs);
+        break;
+    case 4:
+        r = smmu_root_writel(s, offset, data, attrs);
+        break;
+    default:
+        r = MEMTX_ERROR;
+        break;
+    }
+
+    trace_smmuv3_write_root_mmio(offset, data, size, r);
+    return r;
+}
+
+/* Has Root Control Page */
+static bool smmu_has_rcp(void *opaque)
+{
+    SMMUv3State *s = opaque;
+
+    /* 0 indicates no RCP; 1 is invalid. */
+    return s->root_control_page_offset > 1;
+}
+
+/* Offset of Root Control Page */
+static hwaddr smmu_rcp_offset(SMMUv3State *state)
+{
+    assert(smmu_has_rcp(state));
+    return state->root_control_page_offset * SMMUV3_PAGE_SIZE;
+}
+
+
 static MemTxResult smmu_write_mmio(void *opaque, hwaddr offset, uint64_t data,
                                    unsigned size, MemTxAttrs attrs)
 {
@@ -1852,6 +1986,20 @@ static MemTxResult smmu_write_mmio(void *opaque, hwaddr offset, uint64_t data,
     SMMUv3State *s = ARM_SMMUV3(sys);
     MemTxResult r;
 
+    if (smmu_has_rcp(s) && offset >= smmu_rcp_offset(s)) {
+        hwaddr root_offset = offset - smmu_rcp_offset(s);
+        if (!smmu_check_root_access(s, attrs, root_offset, false)) {
+            /*
+             * As per 6.2.8, accesses in any PA space other
+             * than Root are completed as RAZ/WI.
+             */
+            trace_smmuv3_write_root_mmio(root_offset, data, size, MEMTX_OK);
+            return MEMTX_OK;
+        }
+
+        return smmu_write_root(s, root_offset, data, size, attrs);
+    }
+
     /* CONSTRAINED UNPREDICTABLE choice to have page0/1 be exact aliases */
     offset &= ~0x10000;
 
@@ -1997,6 +2145,99 @@ static MemTxResult smmu_readl(SMMUv3State *s, hwaddr offset,
     }
 }
 
+static MemTxResult smmu_root_readl(SMMUv3State *s, hwaddr offset,
+                                   uint64_t *data, MemTxAttrs attrs)
+{
+    switch (offset) {
+    case A_ROOT_IDR0:
+        *data = s->root.idr0;
+        return MEMTX_OK;
+    case A_ROOT_IIDR:
+        *data = s->root.iidr;
+        return MEMTX_OK;
+    case A_ROOT_TLBI_CTRL:
+        /* Optional, not implemented. Present if ROOT_IDR0.RGPTM == 1 */
+        *data = 0;
+        return MEMTX_OK;
+    case A_ROOT_GPT_BASE_UPDATE:
+        /* Not a regular register; reads as 0 once update is complete */
+        *data = 0;
+        return MEMTX_OK;
+    case A_ROOT_CR0:
+        *data = s->root.cr0;
+        return MEMTX_OK;
+    case A_ROOT_CR0ACK:
+        *data = s->root.cr0ack;
+        return MEMTX_OK;
+    default:
+        qemu_log_mask(LOG_UNIMP,
+                      "%s unhandled 32-bit access at 0x%"PRIx64" (RAZ)\n",
+                      __func__, offset);
+        *data = 0;
+        /* RES0; See smmu_root_writel */
+        return MEMTX_OK;
+    }
+}
+
+static MemTxResult smmu_root_readll(SMMUv3State *s, hwaddr offset,
+                                    uint64_t *data, MemTxAttrs attrs)
+{
+    switch (offset) {
+    case A_ROOT_GPT_BASE:
+        *data = s->root.gpt_base;
+        return MEMTX_OK;
+    case A_ROOT_GPT_BASE_CFG:
+        *data = s->root.gpt_base_cfg;
+        return MEMTX_OK;
+    case A_ROOT_GPF_FAR:
+        *data = s->root.gpf_far;
+        return MEMTX_OK;
+    case A_ROOT_GPT_CFG_FAR:
+        *data = s->root.gpt_cfg_far;
+        return MEMTX_OK;
+    case A_ROOT_TLBI:
+        /* Optional, not implemented. Present if ROOT_IDR0.RGPTM == 1 */
+        *data = 0;
+        return MEMTX_OK;
+    case A_ROOT_GPT_BASE2:
+        *data = s->root.gpt_base2;
+        return MEMTX_OK;
+    case A_ROOT_GPCBW:
+        /* Optional, not implemented. Present if ROOT_IDR0.GPTS == 1 */
+        *data = 0;
+        return MEMTX_OK;
+    default:
+        qemu_log_mask(LOG_UNIMP,
+                      "%s unhandled 64-bit access at 0x%"PRIx64" (RAZ)\n",
+                      __func__, offset);
+        *data = 0;
+        /* RES0; See smmu_root_writel */
+        return MEMTX_OK;
+    }
+}
+
+static MemTxResult smmu_read_root(SMMUv3State *s, hwaddr offset, uint64_t *data,
+                                  unsigned size, MemTxAttrs attrs)
+{
+    MemTxResult r;
+
+    switch (size) {
+    case 8:
+        r = smmu_root_readll(s, offset, data, attrs);
+        break;
+    case 4:
+        r = smmu_root_readl(s, offset, data, attrs);
+        break;
+    default:
+        r = MEMTX_ERROR;
+        break;
+    }
+
+    trace_smmuv3_read_root_mmio(offset, *data, size, r);
+    return r;
+}
+
+
 static MemTxResult smmu_read_mmio(void *opaque, hwaddr offset, uint64_t *data,
                                   unsigned size, MemTxAttrs attrs)
 {
@@ -2004,6 +2245,21 @@ static MemTxResult smmu_read_mmio(void *opaque, hwaddr offset, uint64_t *data,
     SMMUv3State *s = ARM_SMMUV3(sys);
     MemTxResult r;
 
+    if (smmu_has_rcp(s) && offset >= smmu_rcp_offset(s)) {
+        if (!smmu_check_root_access(s, attrs, offset, true)) {
+            /*
+             * As per 6.2.8, accesses in any PA space other
+             * than Root are completed as RAZ/WI.
+             */
+            trace_smmuv3_read_root_mmio(offset - smmu_rcp_offset(s), *data,
+                                        size, MEMTX_OK);
+            return MEMTX_OK;
+        }
+
+        return smmu_read_root(s, offset - smmu_rcp_offset(s), data, size,
+                              attrs);
+    }
+
     /* CONSTRAINED UNPREDICTABLE choice to have page0/1 be exact aliases */
     offset &= ~0x10000;
 
@@ -2142,7 +2398,10 @@ static void smmu_realize(DeviceState *d, Error **errp)
     qemu_mutex_init(&s->mutex);
 
     memory_region_init_io(&sys->iomem, OBJECT(s),
-                          &smmu_mem_ops, sys, TYPE_ARM_SMMUV3, 0x20000);
+                          &smmu_mem_ops, sys, TYPE_ARM_SMMUV3,
+                          smmu_has_rcp(s) ? SMMUV3_REGS_SIZE +
+                                            SMMUV3_CTRL_PAGE_SIZE
+                                          : SMMUV3_REGS_SIZE);
 
     sys->mrtypename = TYPE_SMMUV3_IOMMU_MEMORY_REGION;
 
@@ -2184,6 +2443,37 @@ static const VMStateDescription vmstate_gbpa = {
     }
 };
 
+static const VMStateDescription vmstate_smmuv3_rootregs = {
+    .name = "smmuv3_rootregs",
+    .version_id = 1,
+    .minimum_version_id = 1,
+    .fields = (const VMStateField[]) {
+        VMSTATE_UINT32(idr0, SMMUv3RootRegBank),
+        VMSTATE_UINT32(iidr, SMMUv3RootRegBank),
+        VMSTATE_UINT32(cr0, SMMUv3RootRegBank),
+        VMSTATE_UINT32(cr0ack, SMMUv3RootRegBank),
+        VMSTATE_UINT64(gpt_base, SMMUv3RootRegBank),
+        VMSTATE_UINT64(gpt_base_cfg, SMMUv3RootRegBank),
+        VMSTATE_UINT64(gpf_far, SMMUv3RootRegBank),
+        VMSTATE_UINT64(gpt_cfg_far, SMMUv3RootRegBank),
+        VMSTATE_UINT64(gpt_base2, SMMUv3RootRegBank),
+        /* Add gpcbw here when it is implemented */
+        VMSTATE_END_OF_LIST(),
+    },
+};
+
+static const VMStateDescription vmstate_root_regs = {
+    .name = "smmuv3/rootregs",
+    .version_id = 1,
+    .minimum_version_id = 1,
+    .needed = smmu_has_rcp,
+    .fields = (const VMStateField[]) {
+        VMSTATE_STRUCT(root, SMMUv3State, 0, vmstate_smmuv3_rootregs,
+                       SMMUv3RootRegBank),
+        VMSTATE_END_OF_LIST()
+    }
+};
+
 static const VMStateDescription vmstate_smmuv3 = {
     .name = "smmuv3",
     .version_id = 1,
@@ -2215,6 +2505,7 @@ static const VMStateDescription vmstate_smmuv3 = {
         VMSTATE_END_OF_LIST(),
     },
     .subsections = (const VMStateDescription * const []) {
+        &vmstate_root_regs,
         &vmstate_gbpa,
         NULL
     }
@@ -2232,6 +2523,16 @@ static const Property smmuv3_properties[] = {
     /* Identifier used for ACPI IORT SMMUv3 (and DSDT for CMDQV) generation */
     DEFINE_PROP_UINT8("identifier", SMMUv3State, identifier, 0),
     DEFINE_PROP_BOOL("accel", SMMUv3State, accel, false),
+    /*
+     * Offset in SMMUV3_PAGE_SIZE units of the Root Control Page.
+     * 0: no Root Control page present
+     * 1: invalid value
+     * any other value: Root Control page present at offset
+     *                  value * SMMUV3_PAGE_SIZE
+     */
+    DEFINE_PROP_UINT32("x-root-offset", SMMUv3State, root_control_page_offset,
+                       0),
+
     /* GPA of MSI doorbell, for SMMUv3 accel use. */
     DEFINE_PROP_UINT64("msi-gpa", SMMUv3State, msi_gpa, 0),
     /*
diff --git a/hw/arm/trace-events b/hw/arm/trace-events
index 579d4b12c2..4d6c334181 100644
--- a/hw/arm/trace-events
+++ b/hw/arm/trace-events
@@ -32,6 +32,7 @@ smmu_iotlb_insert(int asid, int vmid, uint64_t addr, uint8_t tg, uint8_t level)
 
 # smmuv3.c
 smmuv3_read_mmio(uint64_t addr, uint64_t val, unsigned size, uint32_t r) "addr: 0x%"PRIx64" val:0x%"PRIx64" size: 0x%x(%d)"
+smmuv3_read_root_mmio(uint64_t addr, uint64_t val, unsigned size, uint32_t r) "addr: 0x%"PRIx64" val:0x%"PRIx64" size: 0x%x(%d)"
 smmuv3_trigger_irq(int irq) "irq=%d"
 smmuv3_write_gerror(uint32_t toggled, uint32_t gerror) "toggled=0x%x, new GERROR=0x%x"
 smmuv3_write_gerrorn(uint32_t acked, uint32_t gerrorn) "acked=0x%x, new GERRORN=0x%x"
@@ -41,6 +42,7 @@ smmuv3_cmdq_opcode(const char *opcode) "<--- %s"
 smmuv3_cmdq_consume_out(uint32_t prod, uint32_t cons, uint8_t prod_wrap, uint8_t cons_wrap) "prod:%d, cons:%d, prod_wrap:%d, cons_wrap:%d "
 smmuv3_cmdq_consume_error(const char *cmd_name, uint8_t cmd_error) "Error on %s command execution: %d"
 smmuv3_write_mmio(uint64_t addr, uint64_t val, unsigned size, uint32_t r) "addr: 0x%"PRIx64" val:0x%"PRIx64" size: 0x%x(%d)"
+smmuv3_write_root_mmio(uint64_t addr, uint64_t val, unsigned size, uint32_t r) "addr: 0x%"PRIx64" val:0x%"PRIx64" size: 0x%x(%d)"
 smmuv3_propagate_event(const char *type, uint32_t sid) "%s sid=0x%x"
 smmuv3_find_ste(uint16_t sid, uint32_t features, uint16_t sid_split) "sid=0x%x features:0x%x, sid_split:0x%x"
 smmuv3_find_ste_2lvl(uint64_t strtab_base, uint64_t l1ptr, int l1_ste_offset, uint64_t l2ptr, int l2_ste_offset, int max_l2_ste) "strtab_base:0x%"PRIx64" l1ptr:0x%"PRIx64" l1_off:0x%x, l2ptr:0x%"PRIx64" l2_off:0x%x max_l2_ste:%d"
diff --git a/include/hw/arm/smmuv3-common.h b/include/hw/arm/smmuv3-common.h
index e4dea9ea3d..f9351b1368 100644
--- a/include/hw/arm/smmuv3-common.h
+++ b/include/hw/arm/smmuv3-common.h
@@ -414,6 +414,32 @@ REG32(EVENTQ_IRQ_CFG2,     0xbc)
 #define SMMU_STRTAB_BASE_RESERVED       0x40FFFFFFFFFFFFC0
 #define SMMU_QUEUE_BASE_RESERVED        0x40FFFFFFFFFFFFFF
 
+#define SMMUV3_PAGE_SIZE        0x10000
+#define SMMUV3_REGS_SIZE        (2 * SMMUV3_PAGE_SIZE) /* Page 0 and Page 1 */
+/* Size of Root Control Page */
+#define SMMUV3_CTRL_PAGE_SIZE   SMMUV3_PAGE_SIZE
+
+/* Registers in the Root Control Page */
+REG32(ROOT_IDR0,            0x0)
+    FIELD(ROOT_IDR0, ROOT_IMPL,   0,  1)
+    FIELD(ROOT_IDR0, BGTPM,       1,  1)
+    FIELD(ROOT_IDR0, RGPTM,       2,  1)
+    FIELD(ROOT_IDR0, REALM_IMPL,  3,  1)
+    FIELD(ROOT_IDR0, BA_REALM,   22, 10)
+
+REG32(ROOT_IIDR,             0x8)
+REG32(ROOT_CR0,             0x20)
+REG32(ROOT_CR0ACK,          0x24)
+REG64(ROOT_GPT_BASE,        0x28)
+REG64(ROOT_GPT_BASE_CFG,    0x30)
+REG64(ROOT_GPF_FAR,         0x38)
+REG64(ROOT_GPT_CFG_FAR,     0x40)
+REG64(ROOT_TLBI,            0x50)
+REG32(ROOT_TLBI_CTRL,       0x58)
+REG64(ROOT_GPT_BASE2,       0x60)
+REG32(ROOT_GPT_BASE_UPDATE, 0x68)
+REG64(ROOT_GPCBW,           0x70)
+
 /* Commands */
 
 typedef enum SMMUCommandType {
diff --git a/include/hw/arm/smmuv3.h b/include/hw/arm/smmuv3.h
index d39fe8850b..53f1ff9a27 100644
--- a/include/hw/arm/smmuv3.h
+++ b/include/hw/arm/smmuv3.h
@@ -34,6 +34,18 @@ typedef struct SMMUQueue {
      uint8_t log2size;
 } SMMUQueue;
 
+typedef struct SMMUv3RootRegBank {
+    uint32_t idr0;
+    uint32_t iidr;
+    uint32_t cr0;
+    uint32_t cr0ack;
+    uint64_t gpt_base;
+    uint64_t gpt_base_cfg;
+    uint64_t gpf_far;
+    uint64_t gpt_cfg_far;
+    uint64_t gpt_base2;
+} SMMUv3RootRegBank;
+
 struct SMMUv3State {
     SMMUState     smmu_state;
 
@@ -80,6 +92,8 @@ struct SMMUv3State {
     OnOffAuto cmdqv;
 
     Notifier machine_done;
+    uint32_t root_control_page_offset;
+    SMMUv3RootRegBank root;
 };
 
 typedef enum {

-- 
2.43.0


