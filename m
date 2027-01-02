Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D0C606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=b1qah1C9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvVN-0004pH-2z; Sat, 02 Jan 2027 04:34:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvVL-0004hy-D0
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:34:27 -0500
Received: from mail-dl1-x1236.google.com ([2607:f8b0:4864:20::1236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvVJ-0001S1-0p
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:34:27 -0500
Received: by mail-dl1-x1236.google.com with SMTP id
 a92af1059eb24-1c00498b978so5381333c88.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:34:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882463; x=1799487263;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=r8tHDXqWT9HW/hv6Q0Sze96WecUZWLpsdPoj8zYLkiM=;
 b=b1qah1C9kDEQRXMlU6t1vyTE8Z8SbgJr/Bn/51n7f3j8UdVhK+N7g4L0Df8R9gunwC
 UIGiMnDgRWs84ixqAGsY/khl+aV9tX7ZyyyQEzJ3WrxCtTOc0fAcO6RyMBICgUPXtH++
 keGygFDhX9OsnwG21gXk3mTF2XkNPCsWKB9+sWORFFAfm23JAJf7De63PrYHfLsO2z7d
 uM0a6bGtYmE4VyNaJ0j6j1moGDbtR6ZfeeCPl/GLY6DRHTato14Do0l1oK87Hp/EhybO
 IrrAwkTDRrbwvFzxZvMO+CbNVcO9wSQjKWBTyKGnTbvfP9oXC30fs2jMSYeoh81s1Zjl
 I3Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882463; x=1799487263;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=r8tHDXqWT9HW/hv6Q0Sze96WecUZWLpsdPoj8zYLkiM=;
 b=kvdUbthqNaqcTpNZ32GOOzVM2vvZBgZctLBFLThkRLzuSqLpCAuf0K92ocGSHqvGlP
 8NGiZFkdjC2JqlG3SDRMyBu8pLP/91fH5qdBEE8PNyEdfoWIY3TEDVUt8KfkvdloYLbV
 J+MGrPa+SFU2CN5BzgwhxtYUUTcD9jlkFVJGOqvQc5feB99z5Ji20hRf8MvgFWsFJBAU
 9g13ft+qkRlFtQoLsGAyv+bPfSFUgWbhgb9/LyYDut0RKUCe1pGxuLW7gvheiq4O6GBl
 rK5w+6/VPybqRRnn6NXvaVlhPiV107F2tJDB1qvbz5kFCMekn1yOIcvcGqxM7IB5OcjG
 jDHQ==
X-Gm-Message-State: AB4q+uHnwAaHGXUoE+zNW9fYA9LLAFvnhESdSUqYLrw197ln3Xsgq12C
 bP/WsQkr7y/Skny2ovZ61KHgIbl+XvoasJ7ncAGT5FwDJJJygMaG1Dr8pIGhQuK81TIwHP8rKpM
 qaExqo6o=
X-Gm-Gg: AZFdTZfuI7OYZcs5oJwXIvUjSNBDC2lpqf/bfQfKTzn5IrTsMTjvEBmBVjw8fNB5D3c
 dm4ww5qC4Bjl5Yywf3skMOP4wtVDU6siouT+wjR3NwcZpu7x7safqdwMSZxH52AtdQzxXcvq6dL
 nvnBsehULh9y0atUCDkuHmhKc2KD+Vk7I5ox13ZJ5GwGJ7RvoqAJNcwdfTeZO6C0WAv5BLdy4NP
 U6zExS0Q7wWt//VBQWgGKmUYhsfnumhtDmuVt1tVlDrLZyxGC1yeznUNbrWNUlp7j6/oVaQIiGI
 l8Kn2SvDpCqbbaIb+KfNcHwMUMmyzvX/Y4RZBdV/8Io3YRlFW6HhzhbIEfmTCHgeg5w7OdL5akU
 VxOyJI8q4g4pRUR8u2EQ/lEZc2rPl/9Z9+M2VecHeGCJM0tNixyEiV6NF/vU+bhyVUBVC1NUC4N
 emsAZUqmw286nhjHeP/MwgMwiOk/5fsK8eyl7f8hSENHtCsOCXflEAtG7k8UTlHQqGXr7ah1Iy1
 f6eTA5qg0otnV6msyMDisSeKnSl1u9mwvL0vM5cSfYa7wTmtYEzzO7w9UU2JSa1S+4qdxoFYN6Y
 y7PqhYWej3wMLdCXDpbRKGdkF37vJCqDusfp3kBiXeO9+yXb/CEHwhA=
X-Received: by 2002:a05:701b:4582:20b0:1b5:aa3f:5eda with SMTP id
 a92af1059eb24-1c9bbc5bb1emr33356003c88.13.1798882463426; 
 Sat, 02 Jan 2027 01:34:23 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.34.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:34:23 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 36/88] target/arm: Use phys_addr_from_full
Date: Sat,  2 Jan 2027 20:32:07 +1100
Message-ID: <20270102093259.2313570-37-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1236;
 envelope-from=richard.henderson@linaro.com; helo=mail-dl1-x1236.google.com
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
 target/arm/ptw.c            | 15 ++++++++-------
 target/arm/tcg/cpregs-at.c  |  7 ++++---
 target/arm/tcg/m_helper.c   | 12 ++++++++----
 target/arm/tcg/mte_helper.c |  2 +-
 4 files changed, 21 insertions(+), 15 deletions(-)

diff --git a/target/arm/ptw.c b/target/arm/ptw.c
index d6ccc86113..d6e1339b4d 100644
--- a/target/arm/ptw.c
+++ b/target/arm/ptw.c
@@ -749,7 +749,7 @@ static bool S1_ptw_translate(CPUARMState *env, S1Translate *ptw,
             goto fail;
         }
 
-        ptw->out_phys = s2.f.phys_addr;
+        ptw->out_phys = phys_addr_from_full(&s2.f, addr);
         pte_attrs = s2.cacheattrs.attrs;
         ptw->out_host = NULL;
         ptw->out_rw = false;
@@ -768,7 +768,7 @@ static bool S1_ptw_translate(CPUARMState *env, S1Translate *ptw,
         if (unlikely(flags & TLB_INVALID_MASK)) {
             goto fail;
         }
-        ptw->out_phys = full->phys_addr | (addr & ~TARGET_PAGE_MASK);
+        ptw->out_phys = phys_addr_from_full(full, addr);
         ptw->out_rw = full->prot & PAGE_WRITE;
         pte_attrs = full->extra.arm.pte_attrs;
         ptw->out_space = full->attrs.space;
@@ -3745,7 +3745,7 @@ static bool get_phys_addr_twostage(CPUARMState *env, S1Translate *ptw,
         return ret;
     }
 
-    ipa = result->f.phys_addr;
+    ipa = phys_addr_from_full(&result->f, address);
     ipa_secure = result->f.attrs.secure;
     ipa_space = result->f.attrs.space;
 
@@ -3995,9 +3995,10 @@ static bool get_phys_addr_gpc(CPUARMState *env, S1Translate *ptw,
             .support_sel2 = cpu_isar_feature(aa64_sel2, cpu),
             .gpt_as = arm_addressspace(env_cpu(env), attrs)
         };
-        if (!arm_granule_protection_check(config, result->f.phys_addr,
-                                          result->f.attrs.space, ptw->in_space,
-                                          fi)) {
+        hwaddr pa = phys_addr_from_full(&result->f, address);
+
+        if (!arm_granule_protection_check(config, pa, result->f.attrs.space,
+                                          ptw->in_space, fi)) {
             fi->type = ARMFault_GPCFOnOutput;
             return false;
         }
@@ -4133,7 +4134,7 @@ static bool arm_cpu_get_phys_addr(CPUARMState *env, vaddr addr,
 
     if (ok) {
         /* translation succeeded */
-        result->physaddr = res.f.phys_addr;
+        result->physaddr = phys_addr_from_full(&res.f, addr);
         result->attrs = res.f.attrs;
         result->attrs.debug = 1;
         result->lg_page_size = res.f.lg_page_size;
diff --git a/target/arm/tcg/cpregs-at.c b/target/arm/tcg/cpregs-at.c
index d6d5b73430..4f76f1c563 100644
--- a/target/arm/tcg/cpregs-at.c
+++ b/target/arm/tcg/cpregs-at.c
@@ -146,7 +146,7 @@ static uint64_t do_ats_write(CPUARMState *env, uint64_t value,
         /* Create a 64-bit PAR */
         par64 = (1 << 11); /* LPAE bit always set */
         if (ok) {
-            par64 |= res.f.phys_addr & ~0xfffULL;
+            par64 |= phys_addr_from_full(&res.f, value) & ~0xfffULL;
             if (!res.f.attrs.secure) {
                 par64 |= (1 << 9); /* NS */
             }
@@ -172,11 +172,12 @@ static uint64_t do_ats_write(CPUARMState *env, uint64_t value,
          */
         if (ok) {
             /* We do not set any attribute bits in the PAR */
+            par64 = phys_addr_from_full(&res.f, value);
             if (res.f.lg_page_size == 24
                 && arm_feature(env, ARM_FEATURE_V7)) {
-                par64 = (res.f.phys_addr & 0xff000000) | (1 << 1);
+                par64 = (par64 & 0xff000000) | (1 << 1);
             } else {
-                par64 = res.f.phys_addr & 0xfffff000;
+                par64 = par64 & 0xfffff000;
             }
             if (!res.f.attrs.secure) {
                 par64 |= (1 << 9); /* NS */
diff --git a/target/arm/tcg/m_helper.c b/target/arm/tcg/m_helper.c
index a52ec30273..ea1d2b4376 100644
--- a/target/arm/tcg/m_helper.c
+++ b/target/arm/tcg/m_helper.c
@@ -255,7 +255,8 @@ static bool v7m_stack_write(ARMCPU *cpu, uint32_t addr, uint32_t value,
         }
         goto pend_fault;
     }
-    address_space_stl_le(arm_addressspace(cs, res.f.attrs), res.f.phys_addr,
+    address_space_stl_le(arm_addressspace(cs, res.f.attrs),
+                         phys_addr_from_full(&res.f, addr),
                          value, res.f.attrs, &txres);
     if (txres != MEMTX_OK) {
         /* BusFault trying to write the data */
@@ -331,7 +332,8 @@ static bool v7m_stack_read(ARMCPU *cpu, uint32_t *dest, uint32_t addr,
     }
 
     value = address_space_ldl(arm_addressspace(cs, res.f.attrs),
-                              res.f.phys_addr, res.f.attrs, &txres);
+                              phys_addr_from_full(&res.f, addr),
+                              res.f.attrs, &txres);
     if (txres != MEMTX_OK) {
         /* BusFault trying to read the data */
         qemu_log_mask(CPU_LOG_INT, "...BusFault with BFSR.UNSTKERR\n");
@@ -2031,7 +2033,8 @@ static bool v7m_read_half_insn(ARMCPU *cpu, ARMMMUIdx mmu_idx, bool secure,
         return false;
     }
     *insn = address_space_lduw_le(arm_addressspace(cs, res.f.attrs),
-                                  res.f.phys_addr, res.f.attrs, &txres);
+                                  phys_addr_from_full(&res.f, addr),
+                                  res.f.attrs, &txres);
     if (txres != MEMTX_OK) {
         env->v7m.cfsr[M_REG_NS] |= R_V7M_CFSR_IBUSERR_MASK;
         armv7m_nvic_set_pending(env->nvic, ARMV7M_EXCP_BUS, false);
@@ -2078,7 +2081,8 @@ static bool v7m_read_sg_stack_word(ARMCPU *cpu, ARMMMUIdx mmu_idx,
         return false;
     }
     value = address_space_ldl(arm_addressspace(cs, res.f.attrs),
-                              res.f.phys_addr, res.f.attrs, &txres);
+                              phys_addr_from_full(&res.f, addr),
+                              res.f.attrs, &txres);
     if (txres != MEMTX_OK) {
         /* BusFault trying to read the data */
         qemu_log_mask(CPU_LOG_INT,
diff --git a/target/arm/tcg/mte_helper.c b/target/arm/tcg/mte_helper.c
index ad4ad5b4cc..03c0924af1 100644
--- a/target/arm/tcg/mte_helper.c
+++ b/target/arm/tcg/mte_helper.c
@@ -171,7 +171,7 @@ uint8_t *allocation_tag_mem_probe(CPUARMState *env, int ptr_mmu_idx,
      * Remember these values across the second lookup below,
      * which may invalidate this pointer via tlb resize.
      */
-    ptr_paddr = full->phys_addr | (ptr & ~TARGET_PAGE_MASK);
+    ptr_paddr = phys_addr_from_full(full, ptr);
     attrs = full->attrs;
     full = NULL;
 
-- 
2.53.0


