Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D38C9606A689
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:45:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=F9cZxPfS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvao-0003ap-LJ; Sat, 02 Jan 2027 04:40:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZS-00005t-89
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:46 -0500
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZQ-0004rb-FQ
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:41 -0500
Received: by mail-dy1-x132b.google.com with SMTP id
 5a478bee46e88-38aa699ce1cso15909900eec.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:38:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882719; x=1799487519;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=y8MmqCU1Lg+VXsHF7qx0R3buJmifomCaRHP5jxmRSms=;
 b=F9cZxPfSXzkWAKqI70eKKON2z8EOMI/ShnGCJESMKmehRJ9H787ySz46fOpuhy3eSK
 F2bp5ay7I1toGFQiC8qCQS/F49bFrzuMwtZp6lV9TGdejKZT6ECnZfBeH5j0SqgZTzD/
 n3jfBtXCYhZMP4ypEIcqF+Svk6k8+BD8Z+UeOA+NOOjOBsx88lSHJjyVCCCPtm+uzvtB
 rnPIodoJRBi2NO8WUFsJyZgOdNWUnr625NVRsg/z4OY8+Vv9yUyLhifhMaXGElfmNQ3Z
 nif2hmtJbndeTa/cPYmRwaFFYsUq79tXTt7KVdRI5ny3dQf5cE16xYOY+1UvG7cb3BKS
 yUNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882719; x=1799487519;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=y8MmqCU1Lg+VXsHF7qx0R3buJmifomCaRHP5jxmRSms=;
 b=utbkxuVHzLVaM0fSYbM06/UgtG5t6/e7Wed88QHjdyxajjaLhIbzDI7sKpZ+uElawF
 pFJ1p0o11XHu5BX4QKomQDu2kk/z5X3A9weDXCHmhdCSwuDxGFPNavlma0dyPLlSpxaa
 HJzWgBOqoBlhRg7YhDUWUCzV6gicSCrBvMuMrnR0bpiinTOhsHFqaD6BNqGCbifVFevd
 e5ZTlRfoPVo+HSuXQgTMQBSmGBj3rXlv04UPg5M6GbNoI3SptNWRMzzxMowlp9rydb4g
 r7akrm/vVFo2TYkQxGMSA/aLhGCzK4BtmwOY7076SrkQjosO6j5FIzXZDKoZMQDYocGS
 caLw==
X-Gm-Message-State: AB4q+uFpFfw1XIpHdVEXBYVk1Z3++/PpahaJ+ngUQl3+td+RdpmNsrr4
 BAdX1Flxas1TlcQBWEjmt0KyLnm9I0Bg0W14ZydQpU14IxRyfFOsqs1BRtpNnfGzQdkAMKT5zZ1
 SZY2Qs4I=
X-Gm-Gg: AZFdTZfB6YVS0mOeDceiH7qX4C9iomjWgpfZ9jbyaToiuJ2vHipROUzG/H10f85iB09
 hEkVhC2ghkFmKAKuVUBtG2nX9nmiH/4EvjfiFUKfzQTWBRu5FDb4Dn+75myvDVUMBrlq741RbE8
 WsYPpQIiM+eROzF1rJJXAENorLiXw574UWsTYfZWJ9CuSGgnZlGAcN0o53rL811EkeDkvNN/E6z
 nVB4ZJHpKLzfmixwDyFXfweUPSj8QREQYjB0iIeSk0AVJbfThPArQXTtNe/X/I3YVSvXW7kg5+I
 1Phgcwq/Rh8ua0Pn7ld4254h/66uXjNRxf2m+Kf+4JzyptH+YNmsYp8OoafNxm+e/LWjBoRI27h
 DBqPd9YxpBI72QbFxFdYyylIWKOP5BAGzfDE5vuMs/HnHxPBcHSzGEi3Kb2+58Kl9CjiA5pY3bf
 VORjtCm0NmxbKtl7E18Qpt4dLAJwJdnQnQDxKO7b9DrQsSVULZvN16JrqQk62elgVY+EzPeQGNy
 BB7Vx7uRNRAuca36tV1O++y2/j1XUPXnfNoTRkKQ5ZKdaJPu29ieYbhtOjdbTotUyi7MBVxXq4c
 Ack5Nfiy/xrpuI1mwCj0qUrxj337CXC+g6pjFQfPmHYiiX77HjIZmvgXdb/IT/9WlYZezFbgrd8
 l
X-Received: by 2002:a05:7300:1157:10b0:38d:1dbc:97ef with SMTP id
 5a478bee46e88-38d1dbcad07mr26995563eec.16.1798882718689; 
 Sat, 02 Jan 2027 01:38:38 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.38.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:38:38 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 70/88] accel/tcg: Merge tlb_fill_align into callers
Date: Sat,  2 Jan 2027 20:32:41 +1100
Message-ID: <20270102093259.2313570-71-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132b;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x132b.google.com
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

In tlb_lookup, we still call tlb_set_page_full.
In atomic_mmu_lookup, we're expecting noreturn.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 40 +++++++++++++---------------------------
 1 file changed, 13 insertions(+), 27 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 1caba6d2ca..95ab14614e 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -937,27 +937,6 @@ static inline bool tlb_hit(uint64_t tlb_addr, vaddr addr)
     return tlb_hit_page(tlb_addr, addr & TARGET_PAGE_MASK);
 }
 
-/*
- * Note: tlb_fill_align() can trigger a resize of the TLB.
- * This means that all of the caller's prior references to the TLB table
- * (e.g. CPUTLBEntry pointers) must be discarded and looked up again
- * (e.g. via tlb_entry()).
- */
-static bool tlb_fill_align(CPUState *cpu, vaddr addr, MMUAccessType type,
-                           int mmu_idx, MemOp memop, int size,
-                           bool probe, uintptr_t ra)
-{
-    CPUTLBEntryFull full;
-
-    if (cpu->cc->tcg_ops->tlb_fill_align(cpu, &full, addr, type, mmu_idx,
-                                         memop, size, probe, ra)) {
-        tlb_set_page_full(cpu, mmu_idx, &full);
-        return true;
-    }
-    assert(probe);
-    return false;
-}
-
 static inline void cpu_unaligned_access(CPUState *cpu, vaddr addr,
                                         MMUAccessType access_type,
                                         int mmu_idx, uintptr_t retaddr)
@@ -1018,10 +997,15 @@ static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
     }
 
     /* Finally, query the target hook. */
-    if (!tlb_fill_align(cpu, addr, access_type, i->mmu_idx,
-                        memop, i->size, probe, i->ra)) {
-        tcg_debug_assert(probe);
-        return false;
+    {
+        CPUTLBEntryFull fill;
+        if (!cpu->cc->tcg_ops->tlb_fill_align(cpu, &fill, addr, access_type,
+                                              i->mmu_idx, memop, i->size,
+                                              probe, i->ra)) {
+            tcg_debug_assert(probe);
+            return false;
+        }
+        tlb_set_page_full(cpu, i->mmu_idx, &fill);
     }
     did_tlb_fill = true;
 
@@ -1627,8 +1611,10 @@ static void *atomic_mmu_lookup(CPUState *cpu, vaddr addr, MemOpIdx oi,
      * We have just verified that the page is writable.
      */
     if (unlikely(!(o.full->prot & PAGE_READ))) {
-        tlb_fill_align(cpu, addr, MMU_DATA_LOAD, i.mmu_idx,
-                       0, i.size, false, i.ra);
+        CPUTLBEntryFull discard;
+
+        cpu->cc->tcg_ops->tlb_fill_align(cpu, &discard, addr, MMU_DATA_LOAD,
+                                         i.mmu_idx, 0, i.size, false, i.ra);
         /*
          * Since we don't support reads and writes to different
          * addresses, and we do have the proper page loaded for
-- 
2.53.0


