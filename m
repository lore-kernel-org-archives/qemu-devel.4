Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C9BC606A683
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mP6h+iUw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvZq-00013s-TQ; Sat, 02 Jan 2027 04:39:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZA-0008D4-Gb
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:31 -0500
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZ8-0002Iv-OI
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:24 -0500
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-38acbc73b74so8896003eec.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:38:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882700; x=1799487500;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AT6/MAInfJ5Rpo3Wi3zbzbHauhuzxjfJGAQuYhK8ddA=;
 b=mP6h+iUwMLoJ5LMJmo9zS7EJKQK/1iIxDgm3N2die4tHjoTagmo91QtchYXrd++kqr
 vFoBeIG1mdTuTFof1XUz96r5j9rdy1DbbraP+k38RfYX59jjHXX79NJrPih2tEGpUDBg
 lZBEKLTIuA4YuzpSmL3KXhyhmeBkSAuxx10rH9oxcK4H0q4LsFiHhTFbMW7obqxQPg7w
 gNneefaEEjX8Li3nOGqty7qG+tOGL7Me2cA50AJ9Hfm2wedGKcu/c4zhI49Z8Uma9qUm
 FENoZ5Tb12FfsNeYsZtTnHURthMyusVz/GFOv+QMlmR/7Ra2StCtsy2phYXw4XaYZJda
 6PpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882700; x=1799487500;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=AT6/MAInfJ5Rpo3Wi3zbzbHauhuzxjfJGAQuYhK8ddA=;
 b=Ux95JqKHSt185W22mOxlMyOKeMBysrAs9JcWuoTSM236hIBB/a+uQ8TeIhEfSPjdSm
 4KYGwQjQcNV6e4uC+ZKp87YJENKpc8wfw2zkPBajFTwORrtXN+5lvg7PIL04TLY+dtEG
 SD4A8aJ+Mtm5ojDTQjcqY5MqAEeP2PlJ87C55UygDfj7vfniGHj2lzZFu0kAkYMYjgw6
 HAQUg6F+eqey6peoGOvnup47NgWNgWp7K9EAC9FOZvPVkyvOMVorrVz5WHlO/oMCI0CM
 Gfu8CyfyzGwurz9FCzBfam0Oun0SuYDZP+giPnzPUVq/rsJGGnUU35cv1W+KCilM/+y9
 zssA==
X-Gm-Message-State: AB4q+uG3+wFws110sc1m3cljivgfKqwBBHTsaZiFh09+5SlA23pwy8q9
 YERGhn1IL6xw+Gbqofsrnxz+Beiy27ecBf3zTuyWzMUOachVBr9gZDysHE6gTdJcWimLRbR/KDd
 eHoLZvoA=
X-Gm-Gg: AZFdTZddpGkPW32/vWsMt9J7BwouQAuIlMIAaG71/rlxTDlj8QTM1Eq0cQNbT32cufe
 xhSlFWSjGniLqO7zuXdFpn2XWCQAIY7jQ3WlMuGkdgD5lMK2IMATNaUS+uraOTphJtuESPdfBDJ
 0oxEBAzHL8bwaOxcYgqx2mGxvPVGVKrPvJjVoj4Ewr9cMy3YrzPEZKNpLpUsfX61gH04I8ocvs6
 qklgJAzqYHBtXiS8ovIY6r6EJ73fmvsmX2jC5JmlUSveliDmkUtQ6t5F0Ya8pZ5wyOF1CCZ2/36
 IbXeaGkkmrX0FCVXRypDNZOLUkLCVsXV3A7lbH4vlsz0+/D6jznmhuc0G04rjbc4B06elhQ1U1T
 nibjq+kr9WTZtrV56gpV5lLxwM5NAHjrA2CdsPswg/oHtBsMgoVEQ/oMA+HrsjxCSzyfRjzdxNK
 3V3qEtdH7NZAOmiuxNMC7q9KSmOSm5beKuG37k5Lzz9IkwW0B855V+kJCh5o9iYu6UzFTjatOVK
 +YRHSACAjh37xiWIaRPzE5vdXK1flGKGDJF2IYAUoLUEq1k9f2kWWbixJJSH1PAH9FVMZfYEozg
 /6YRaCE2FG0iAyqlKyuSTCpMcEdqxZDVpbJ9LuANzBgzvF3ZJeq++uE=
X-Received: by 2002:a05:7300:fd13:b0:38a:b66c:f8ef with SMTP id
 5a478bee46e88-38b181e8bbbmr61132173eec.2.1798882699745; 
 Sat, 02 Jan 2027 01:38:19 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.38.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:38:19 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 61/88] target/rx: Convert to TCGCPUOps.tlb_fill_align
Date: Sat,  2 Jan 2027 20:32:32 +1100
Message-ID: <20270102093259.2313570-62-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132c;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x132c.google.com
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
 target/rx/cpu.c | 24 ++++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/target/rx/cpu.c b/target/rx/cpu.c
index 8fba419945..7dd08d2217 100644
--- a/target/rx/cpu.c
+++ b/target/rx/cpu.c
@@ -185,16 +185,24 @@ static void rx_cpu_disas_set_info(const CPUState *cpu, disassemble_info *info)
     info->print_insn = print_insn_rx;
 }
 
-static bool rx_cpu_tlb_fill(CPUState *cs, vaddr addr, int size,
-                            MMUAccessType access_type, int mmu_idx,
-                            bool probe, uintptr_t retaddr)
+static bool rx_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                                  vaddr addr, MMUAccessType access_type,
+                                  int mmu_idx, MemOp memop, int size,
+                                  bool probe, uintptr_t retaddr)
 {
-    uint32_t address, physical, prot;
+    /* TODO: alignment faults not currently handled. */
 
     /* Linear mapping */
-    address = physical = addr & TARGET_PAGE_MASK;
-    prot = PAGE_READ | PAGE_WRITE | PAGE_EXEC;
-    tlb_set_page(cs, address, physical, prot, mmu_idx, TARGET_PAGE_SIZE);
+    *out = (CPUTLBEntryFull){
+        .itree.start = 0,
+        .itree.last = UINT32_MAX,
+        .ftree.start = 0,
+        .ftree.last = UINT32_MAX,
+        .phys_addr = 0,
+        .prot = PAGE_READ | PAGE_WRITE | PAGE_EXEC,
+        .lg_page_size = 32,
+        .attrs = MEMTXATTRS_UNSPECIFIED,
+    };
     return true;
 }
 
@@ -223,7 +231,7 @@ static const TCGCPUOps rx_tcg_ops = {
     .synchronize_from_tb = rx_cpu_synchronize_from_tb,
     .restore_state_to_opc = rx_restore_state_to_opc,
     .mmu_index = rx_cpu_mmu_index,
-    .tlb_fill = rx_cpu_tlb_fill,
+    .tlb_fill_align = rx_cpu_tlb_fill_align,
     .pointer_wrap = cpu_pointer_wrap_uint32,
 
     .cpu_exec_interrupt = rx_cpu_exec_interrupt,
-- 
2.53.0


