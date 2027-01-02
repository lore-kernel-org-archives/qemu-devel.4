Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FEA2606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NSsiyqvk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvUQ-0002Vx-1h; Sat, 02 Jan 2027 04:33:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUN-0002VY-82
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:27 -0500
Received: from mail-dl1-x1231.google.com ([2607:f8b0:4864:20::1231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUK-0001lF-Tc
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:26 -0500
Received: by mail-dl1-x1231.google.com with SMTP id
 a92af1059eb24-1e1a25c75d3so2840535c88.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:33:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882403; x=1799487203;
 darn=nongnu.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=bV0A4GsBg/2HORVR5BZl5WacuMIIzficZPHgym9Ue4g=;
 b=NSsiyqvkc1fnG6B/dfEO8l0qt5Z+dmMlVZz7Nd/E936bzsLuhGl2IJQGR0xo3TwRse
 eyCrU5xlbRsLHfBMObAoIIiqbFfruBgTQvheMIrMUDc/F70DnMByQ3dYQpdppk3Lxj4R
 k4IsBPTjTE303zvLLCi7i1Pwk6/RPTdY5kTUFxlgUu0DztLYcFX5i0KHsM1hX03nMzo7
 Sm1ccGqxcmQGQG6Y8NIuf+g0gRLGgHWPqGVlqMuUqHQS6ZBjH/7Fe5OkkjEykrd++obl
 rBljocz9Mmx8iNGvDCjPxUY7ZLhAqZV8715OH6Te6U32brd5YB5U9XMcvI2FAJdyr/e+
 Zq9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882403; x=1799487203;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bV0A4GsBg/2HORVR5BZl5WacuMIIzficZPHgym9Ue4g=;
 b=tXtRns+z03PO7CzFTOyyKnBza7ZImnHmbKEUxWMP9BXFjExTzI3kMXxOXSdslMq+UO
 E9yqRn6py8S/CVEIX3mDt8kXytamBd9JyWljotwldvBFt1MnCj7iT+0iG4xiIw5Rug7W
 JyVusleBBBMmFvfwRrAjHwugO3Bgrinsr4VVEQSUHbB3WaW9s8efd6aWdcx6D4EztSFv
 UC8zVOdeihGtrbSXwirmbQgLaidzZf1KS13Rs2lUgZBZlxnSEfs3Q8BvFEOGtGD84cCr
 AZceSZo4o4KLgyBHDJd/fUFMaxc2YrWTkzHyez9dFBM69qQVwpn9mVVXgMTDe5nf6Hkz
 +8Rg==
X-Gm-Message-State: AB4q+uFxtB5zhMi4K8zhlHPsd9btgtg6TEV2jSy2putGrbFKBWj8+Lnv
 YHaeiHeumLinxx9bDSsJFNHPRfhOC0gcYgja+0cGHmH09XqKvJRjvhJ8QgQEl+QF5RJZbVkI+ve
 1crZVbrM=
X-Gm-Gg: AZFdTZfvs2vrLQxulrbsxkQj91E6Nnd8QgItWBTVv/gKlDu2lCTk7hu0qbZHOBOzDFB
 q/qqBS+BcwXUV9AZAEb6SifzLzV2ZeY+SBOP1PQ8ljAKFsr8viL77zX3bmdVv5KfcKTfsoggUNl
 ZIs9sdqj0tl2Fo9eM9A6zAEbzMuxOLcThArGs2evJ/1pgHTXvlrrrS9ST5MMmxBukgutVIKXPd6
 1iRPMd7EDkMbRbI3k92ABMLaQ1ztKoVrZ8cqMWC/miD/DleuW0RhZ8ccPRBKmsj/rWxjAXwfJiJ
 mph5AGYCXHAPxvWkXQpF+lPNUz3+rdAU1mY/sQP1TrVBINJMnQSvB9BRa5O2H71tolPkNeHa2sf
 Nc7RUuHxLh0ZavVJqeQRF4gqNdNu4rfwh826S5g/A5EpdI4CWlxKpI0UP7ET3tdI+5ZcM7lqUWw
 +FGXwn9xsdfohKmhJKI/4DvOfE2N5T9ANMwEpa0lnX9dNSbVALHJnoRUfYTu6tB0Iv+R3wlWs6k
 a+UV6HOzetn6DiWKrig6NTha1kxOI6dh0ZyvM6QldGSGFQZA5T6Jnj88zncMgmWcqLAwISTjeQI
 8jVBrDb7BoKN6x9xtSRo4sHmB2NcdIZT1ZWbWgheKQ3Fy0up4Zg/2GA=
X-Received: by 2002:a05:7022:b150:20b0:1c4:b62b:d6df with SMTP id
 a92af1059eb24-1c9b893f53cmr33188400c88.31.1798882403352; 
 Sat, 02 Jan 2027 01:33:23 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.33.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:33:22 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v4 08/88] accel/tcg: Split out tlbfast_{index,entry}
Date: Sat,  2 Jan 2027 20:31:39 +1100
Message-ID: <20270102093259.2313570-9-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1231;
 envelope-from=richard.henderson@linaro.com; helo=mail-dl1-x1231.google.com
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

Often we already have the CPUTLBDescFast structure pointer.
Allows future code simplification.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 832f9b3aa2..2d7b7a6a0d 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -103,20 +103,28 @@ static inline uint64_t tlb_addr_write(const CPUTLBEntry *entry)
     return tlb_read_idx(entry, MMU_DATA_STORE);
 }
 
+static inline uintptr_t tlbfast_index(const CPUTLBDescFast *fast, vaddr addr)
+{
+    return (addr >> TARGET_PAGE_BITS) & (fast->mask >> CPU_TLB_ENTRY_BITS);
+}
+
+static inline CPUTLBEntry *tlbfast_entry(const CPUTLBDescFast *fast, vaddr addr)
+{
+    return fast->table + tlbfast_index(fast, addr);
+}
+
 /* Find the TLB index corresponding to the mmu_idx + address pair.  */
 static inline uintptr_t tlb_index(CPUState *cpu, uintptr_t mmu_idx,
                                   vaddr addr)
 {
-    uintptr_t size_mask = cpu_tlb_fast(cpu, mmu_idx)->mask >> CPU_TLB_ENTRY_BITS;
-
-    return (addr >> TARGET_PAGE_BITS) & size_mask;
+    return tlbfast_index(cpu_tlb_fast(cpu, mmu_idx), addr);
 }
 
 /* Find the TLB entry corresponding to the mmu_idx + address pair.  */
 static inline CPUTLBEntry *tlb_entry(CPUState *cpu, uintptr_t mmu_idx,
                                      vaddr addr)
 {
-    return &cpu_tlb_fast(cpu, mmu_idx)->table[tlb_index(cpu, mmu_idx, addr)];
+    return tlbfast_entry(cpu_tlb_fast(cpu, mmu_idx), addr);
 }
 
 static void tlb_window_reset(CPUTLBDesc *desc, int64_t ns,
-- 
2.53.0


