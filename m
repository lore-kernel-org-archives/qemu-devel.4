Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADABD606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:38:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rBoE+3FU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvYy-00080v-Kq; Sat, 02 Jan 2027 04:38:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYn-0007kv-WD
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:02 -0500
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYm-0007aL-54
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:01 -0500
Received: by mail-dy1-x1331.google.com with SMTP id
 5a478bee46e88-38a456f1491so1121274eec.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:37:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882678; x=1799487478;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fgItdRGOw/e9i/rAWHe+bM80m3KpSUPa4erNyvsGewc=;
 b=rBoE+3FUZd1WKRopMMzI9W7cUMGncoB2LhfE4kmkJKZ6THxBKLj0LypUEJKJ8k5Rja
 ySQicSlcX7ZRezmGhzj4tTcvglVPKyvoQTaj5rw4LP/LZRTVNgM6QnxoT/1Ek6r1sHTT
 ZqmkXZ6eT/hFDwGHxjJvVgMJgjvj+2Cwf9tN5blQobgtBrRjThd2Z93Xc1j1Lkk+UgWq
 ASpZxo71rA2DbMzW+hhwpFLAhgssHAJVvzN+hZQdHLhANU9J+qG2HTmX3InmekPOwIVE
 zM2W3x0YLCT9TM+LEv6p+FJ2NwyUnUcMOlbX9IREae4qc/OVawHBIVupZh4ucI7DW/6c
 qyFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882678; x=1799487478;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=fgItdRGOw/e9i/rAWHe+bM80m3KpSUPa4erNyvsGewc=;
 b=MoKpZz+049dne42oJHjM139BHfSCoF+8N7bl6u1M3J29YhDsqHW/HVDuZxMCX+dsDD
 LOPw8fhqGlac71trUK5GE/RYcmF2SCMdUTZ+bZpSSTl8tz0ecPQeHOrhUYstfhvHt5yv
 h0wHJhzCvBVd31mo5cWVF/Rw/y3fyEicbhLg4+bAIf2rNQQKRMXl8VVUUMWurP0kUmVx
 GDOtYVK95G881ToSefHQs5GYgHM6rusXCRjfhfdFK6HI1dy1jRw4+xJRjux38XcUA4BW
 FmRVRV1cDkYVC2ut+W0PU48rkIJX2fAynBUGnCgcgQWOB43figIir9UtMTE6CiQhilYG
 Pldg==
X-Gm-Message-State: AB4q+uHsXmRt6Y8i7rnNQxNSTULHJBUc/J+Uu4P7ECtRKHJfviC2BQOR
 imTi9fRSIdeuoGSH3djucRP4vLy+Cci7SFfti/VjJ+dBtXScWeKi/tuzSs3+ja7TYJcMJkAuyZa
 +V5YDIYM=
X-Gm-Gg: AZFdTZf2jgw1QRGlnlZb81Jq6uyi2kqeli33wcQUSBx3XpiXnVrjHbvA5cz9wm+XICg
 cUz5pAG+Pm4vSzZObJ6cFrmEJIAEFApPPTokKvrTcOh6Rt8RYEAILfs1BZifKm8GC+uqLw/YU9L
 K649dKbbJOu/XTOKvkHFqqlEP4/CkNUAeqoVWrpbcyweChY3vDAA5VwsitMpXfuyumHKPceskNi
 8BI/bcOW0Ud+0ziG70FodA/uKrvvLQfXOnMxO9nT0zmaWzpnbZxY3VpENNOYS14iwMeOvDYayHM
 PuuS/0PcyepZvKHqhhQlMgeky2DdlzuNc2fyc0GimWgof2OmToqu8wjv+QXyum4khmcmbDtwF85
 QibJZRtfsWJO+EzI5kW999v/jEjKdMlVehyvbYkuqa116xXQP8E+mL3AfLcZTYNhOYDM/m9ajkE
 B/xhHt660UwOxxnJMlgZsBgWtUgsWgNcBbm7Thn5Apk0LWDcyCmL/9kdQYyxgYAyARDIvUSr11K
 TKuVbURJBCQ9/6UnWw6PhvM7A1/iJXSGRMsePX7jfFFnmjQq9++OVmiU+XBW+TJBnl9Lql2y2NP
 l2PVFO4RuiFFfBaZaHFjrV2M3jWsRy6GIp2ZECe1dEl+9dkSQRoQWls=
X-Received: by 2002:a05:7300:4351:b0:389:e2ab:16e2 with SMTP id
 5a478bee46e88-38b1820840emr56524302eec.11.1798882678347; 
 Sat, 02 Jan 2027 01:37:58 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.37.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:37:58 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 51/88] target/hexagon: Convert to TCGCPUOps.tlb_fill_align
Date: Sat,  2 Jan 2027 20:32:22 +1100
Message-ID: <20270102093259.2313570-52-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1331;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x1331.google.com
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
 target/hexagon/cpu.c | 54 ++++++++++++++++++++++++++++----------------
 1 file changed, 35 insertions(+), 19 deletions(-)

diff --git a/target/hexagon/cpu.c b/target/hexagon/cpu.c
index 3b0156b6c5..5b52c4766c 100644
--- a/target/hexagon/cpu.c
+++ b/target/hexagon/cpu.c
@@ -834,15 +834,28 @@ static void raise_misaligned_exception(CPUState *cs, uint32_t VA, int slot,
     env->cause_code = excp;
 }
 
+static G_NORETURN
+void hexagon_cpu_do_unaligned_access(CPUState *cs, vaddr addr,
+                                     MMUAccessType access_type, int mmu_idx,
+                                     uintptr_t retaddr)
+{
+    CPUHexagonState *env = cpu_env(cs);
+
+    raise_misaligned_exception(cs, addr, 0, access_type);
+    do_raise_exception(env, cs->exception_index, env->gpr[HEX_REG_PC],
+                       retaddr);
+}
+
 static const char *access_type_names[] = { "MMU_DATA_LOAD ", "MMU_DATA_STORE",
                                            "MMU_INST_FETCH" };
 
 static const char *mmu_idx_names[] = { "MMU_USER_IDX", "MMU_GUEST_IDX",
                                        "MMU_KERNEL_IDX" };
 
-static bool hexagon_tlb_fill(CPUState *cs, vaddr address, int size,
-                             MMUAccessType access_type, int mmu_idx, bool probe,
-                             uintptr_t retaddr)
+static bool hexagon_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                                   vaddr address, MMUAccessType access_type,
+                                   int mmu_idx, MemOp memop, int size,
+                                   bool probe, uintptr_t retaddr)
 {
     CPUHexagonState *env = cpu_env(cs);
     int slot = 0;
@@ -852,6 +865,14 @@ static bool hexagon_tlb_fill(CPUState *cs, vaddr address, int size,
     int32_t excp = 0;
     bool ret = 0;
 
+    if (address & ((1 << memop_alignment_bits(memop)) - 1)) {
+        if (probe) {
+            return false;
+        }
+        hexagon_cpu_do_unaligned_access(cs, address, access_type,
+                                        mmu_idx, retaddr);
+    }
+
     qemu_log_mask(
         CPU_LOG_MMU,
         "%s: tid = 0x%" PRIx32 ", pc = 0x%08" PRIx32
@@ -863,8 +884,16 @@ static bool hexagon_tlb_fill(CPUState *cs, vaddr address, int size,
     if (ret) {
         if (!excp) {
             find_qemu_subpage(&address, &phys, page_size);
-            tlb_set_page(cs, address, phys, prot, mmu_idx, TARGET_PAGE_SIZE);
-            return ret;
+
+            *out = (CPUTLBEntryFull){
+                .itree.start = address,
+                .itree.last = address,
+                .phys_addr = phys,
+                .prot = prot,
+                .lg_page_size = TARGET_PAGE_BITS,
+                .attrs = MEMTXATTRS_UNSPECIFIED,
+            };
+            return true;
         }
         if (probe) {
             return false;
@@ -932,19 +961,6 @@ static vaddr hexagon_pointer_wrap(CPUState *cs, int mmu_idx,
 {
     return result;
 }
-
-static G_NORETURN
-void hexagon_cpu_do_unaligned_access(CPUState *cs, vaddr addr,
-                                     MMUAccessType access_type, int mmu_idx,
-                                     uintptr_t retaddr)
-{
-    CPUHexagonState *env = cpu_env(cs);
-
-    raise_misaligned_exception(cs, addr, 0, access_type);
-    do_raise_exception(env, cs->exception_index, env->gpr[HEX_REG_PC],
-                       retaddr);
-}
-
 #endif
 
 static const TCGCPUOps hexagon_tcg_ops = {
@@ -960,7 +976,7 @@ static const TCGCPUOps hexagon_tcg_ops = {
     .cpu_exec_interrupt = hexagon_cpu_exec_interrupt,
     .pointer_wrap = hexagon_pointer_wrap,
     .cpu_exec_reset = cpu_reset,
-    .tlb_fill = hexagon_tlb_fill,
+    .tlb_fill_align = hexagon_tlb_fill_align,
     .do_unaligned_access = hexagon_cpu_do_unaligned_access,
     .do_interrupt = hexagon_cpu_do_interrupt,
 #endif /* !CONFIG_USER_ONLY */
-- 
2.53.0


