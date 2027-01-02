Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D820606A683
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Gv6XtnEI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvUi-0002gG-Ar; Sat, 02 Jan 2027 04:33:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUg-0002fI-Hf
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:46 -0500
Received: from mail-dl1-x1233.google.com ([2607:f8b0:4864:20::1233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUe-0004J5-Ms
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:46 -0500
Received: by mail-dl1-x1233.google.com with SMTP id
 a92af1059eb24-1bbf8d5afe9so5634589c88.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:33:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882423; x=1799487223;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8c/jTWOcPwWI3VVSgmZOhMdstBWqERY1tSc0B5qfWQ4=;
 b=Gv6XtnEI9k6w2fM+Ze1Xmq+Hmrp1uqU9weF6unrt+Mv7NUmXAJMhhfXpsUcfYnTVon
 LZwQRFq4PMXkdov4/ZhnaMhge7QYUeRgATrPkTWo6Pk4NOrDNtqrVnRr+m2TN1ShUaLr
 CCT64VoiD12tWVFA8/2TpZfZs3hSgNL6OlNohaKHEI4txmzTGpgSklbTCn2RLytnHioV
 +ZnAcs3TIR0OONCbsFVR/evyGqoGaGMuf9lxrfqwt6dHoGeCfA2j7gQlZzy7X53Cmx66
 A2jwldMvTRd/AG2lS7jR++c2NekCiCn9abhTscXfCXtTb+tBY2GxMy7tKFajdjb9fC1E
 RQiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882423; x=1799487223;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8c/jTWOcPwWI3VVSgmZOhMdstBWqERY1tSc0B5qfWQ4=;
 b=0pAZt3WfdDuNViC9OR8xIl+jgETd0q47K7+5X752HR27wRwXwWUFxSDOiPfVPaSq/i
 3g48jPwRNUCti8ektDPvstfTf1dxynd28WC09WUIiQIofwtqbTHLZFkq+bj60ZLB4qNp
 ZCMuNyZNPhoG174Ph040f/HqeWKhaxEI6rvAciwWKBgukSYZhX2++niienj3zVMrV6r3
 km5tG8uyRlFhG8PptMJfiUBIT3dGup8wsbU1lUE1UjwCyov2zF6ILMuxjgl5NNdpdLYa
 eTuuuukYu+pynZVBC0U97kGDEuyT0AsQe4TlDFH7VZcpxx4I9PXUkcCOBcU/FbIkPyrZ
 i1JQ==
X-Gm-Message-State: AB4q+uE+L9JeRembEhAPy5S1TJDBFp9P6s3xKIXbK8VUiBFaYPnDG5LM
 4EnDpN7MyE06wkHz1UdPFFF5c8q8SygjFSi7cIdFJtRnnQ2fDgoU5FtSa/7oHAd41SGWRA7sOmu
 Ig+08lHA=
X-Gm-Gg: AZFdTZfDeQrX6nY8kCj205261gxWXA63vWQrmyGZtKWLY87uiUeo5jo19BScnBPfx8f
 zKIqQvsVgpjuzhf4XxFCrgd5ZGQ3O/IVui/9AjV6SnKgzMgqiAIcCO0GzhCU2yX5SOO5zVhjdv6
 XeJYlVGT0e49aZePvGBtHHvsFLslCgauSIkR35mzRF/lawfoU/BBWApOtz47RABvFWDrDfn53td
 tK8H2UertNZBlnWDDYI5dKJJGvxpUx1fA89rySDizGwTVJT1ec7cc4AUKyJ/PLhcXDh/VvtrNln
 qSAiDgaKIBv2etkb+a8VF9CPbJ5OHQyowpPlpkTCn0sEIxQZBakTkZXHcAy8imgCiQL92XY8U/x
 kVA5d6T9IHdobnMDEWcuJmfxpb3/sFhbIbmaIyUxevThSnpin/BFC0hzA5w+GM4Vf+6uh1NeJdj
 jSkeG/1YEAIZYDOfaVIgX2khyiJe18Uhz88xoJ4CbjJvAQkUANPEV/8Rd18pk7KnrAXsF5z0lJk
 IohEBpiCdvhXda6xn6j3Qu5xb4aThy7IiPml8KYbW4GVcSheQZq7S71TLcInRrjV1UQo6EgxpMG
 l2i9wTmWtcuURr0vmRY6Q+T2KUhFTW8+dwu8kbFAotKXz753PgwupdI=
X-Received: by 2002:a05:7022:281:20b0:1b5:5915:bb34 with SMTP id
 a92af1059eb24-1c9b40ec12fmr32287270c88.4.1798882422537; 
 Sat, 02 Jan 2027 01:33:42 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.33.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:33:42 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 17/88] accel/tcg: Add IntervalTreeRoot to CPUTLBDesc
Date: Sat,  2 Jan 2027 20:31:48 +1100
Message-ID: <20270102093259.2313570-18-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1233;
 envelope-from=richard.henderson@linaro.com; helo=mail-dl1-x1233.google.com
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

Add the data structures for tracking softmmu pages via balanced interval
trees.  So far, only initialize and destroy the data structures.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/hw/core/cpu.h | 19 +++++++++++++++++++
 accel/tcg/cputlb.c    |  6 ++++++
 2 files changed, 25 insertions(+)

diff --git a/include/hw/core/cpu.h b/include/hw/core/cpu.h
index 7f890e87e7..de39c2d03f 100644
--- a/include/hw/core/cpu.h
+++ b/include/hw/core/cpu.h
@@ -35,6 +35,7 @@
 #include "qemu/queue.h"
 #include "qemu/lockcnt.h"
 #include "qemu/thread.h"
+#include "qemu/interval-tree.h"
 #include "qom/object.h"
 
 typedef int (*WriteCoreDumpFunction)(const void *buf, size_t size,
@@ -272,6 +273,21 @@ struct CPUTLBEntryFull {
             bool guarded;
         } arm;
     } extra;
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
 };
 
 /*
@@ -298,6 +314,9 @@ typedef struct CPUTLBDesc {
     CPUTLBEntry vtable[CPU_VTLB_SIZE];
     CPUTLBEntryFull vfulltlb[CPU_VTLB_SIZE];
     CPUTLBEntryFull *fulltlb;
+    /* All active tlb entries for this address space. */
+    IntervalTreeRoot iroot;
+    IntervalTreeRoot froot;
 } CPUTLBDesc;
 
 /*
diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 6f0e00b80b..c34a06eda0 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -276,6 +276,8 @@ static void tlb_mmu_flush_locked(CPUTLBDesc *desc, CPUTLBDescFast *fast)
     for (size_t i = 0, n = CPU_VTLB_SIZE; i < n; ++i) {
         desc->vtable[i] = EMPTY_FASTTLB;
     }
+    interval_tree_free_nodes(&desc->iroot, offsetof(CPUTLBEntryFull, itree));
+    memset(&desc->froot, 0, sizeof(desc->froot));
 }
 
 static void tlb_flush_one_mmuidx_locked(CPUState *cpu, int mmu_idx,
@@ -297,6 +299,8 @@ static void tlb_mmu_init(CPUTLBDesc *desc, CPUTLBDescFast *fast, int64_t now)
     fast->mask = (n_entries - 1) << CPU_TLB_ENTRY_BITS;
     fast->table = g_new(CPUTLBEntry, n_entries);
     desc->fulltlb = g_new(CPUTLBEntryFull, n_entries);
+    memset(&desc->iroot, 0, sizeof(desc->iroot));
+    memset(&desc->froot, 0, sizeof(desc->froot));
     tlb_mmu_flush_locked(desc, fast);
 }
 
@@ -336,6 +340,8 @@ void tlb_destroy(CPUState *cpu)
 
         g_free(fast->table);
         g_free(desc->fulltlb);
+        interval_tree_free_nodes(&desc->iroot,
+                                 offsetof(CPUTLBEntryFull, itree));
     }
 }
 
-- 
2.53.0


