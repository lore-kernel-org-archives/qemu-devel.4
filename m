Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6905606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:39:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GRXCztGS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvYg-00072e-Ga; Sat, 02 Jan 2027 04:37:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYY-0006Xo-Ay
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:37:47 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYU-00052p-In
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:37:44 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-38adaf3b69aso10160255eec.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882661; x=1799487461;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8ZfYQaXAvn9GTBspVnWAuCmqBksOJtsd2qg2okgRLPE=;
 b=GRXCztGSwz9wWs1ZVzU+jO7r6oOl6VzeRGFbTJodCa3Kd7FFEalbxX3DLbouHK0n0Y
 P4YvagW9EalAYQazSKq/OYGdr+c+qurLBSis8cIK/iZQkbvbxzFDMsrH6/Q7Oh+K82lB
 L6Rh9NWyRI16MQuVnvGhtIka3SiXqtwE/e+cxXFcxVnRWgINWAsTkr9tFgtjcpX54zPN
 MX6+RIFshSKIprAVLB7IELvK1oFYUgbnDa9w3t4h2iULde9syGGya4oicFGUp+pLYau0
 otU3s8pAQQzhs0vqjzR6yZ7ZeCdog5uajWFZHS0JQY36+poiYiPQKyeN0yz/zfJYALu9
 CwDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882661; x=1799487461;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8ZfYQaXAvn9GTBspVnWAuCmqBksOJtsd2qg2okgRLPE=;
 b=AcUrntPn18y8eFsssrBQscn3p5RDyyRs6LdDr50B/CyS9XI/bAkmUVARULLJJL5c6U
 ocqzIa1s0c83iyS0uNTr3kt9/51Z5TFOpvJygDRHDL36BnWs9v1r/bl1dWXTM31rtlg4
 FCs95nwtSO2BA6jQht0AOMfNmCBCEwPxQiWcx4n3h1jXIQUprVBrYijsBoO68afi4elH
 ZRirCkK++H6wi65XYOlqWDcycodZ8pR3YVmcN5/Tuw+J1GZTMq7k7HRwNm6g7ueNjzlJ
 EQehiwFSxzDhIRg89fQJhZLxeBGNBDmr3PyHKwjjYfVN/HHjN1aq3Ren9++gToGhzQgJ
 d8Sg==
X-Gm-Message-State: AB4q+uFmg1PhvDjguTn6/8SplilT47WR8JN/Dp5S9I3NW71sLEo5URk8
 vJdAHGYWBua+y8k0D25KEdZewXFwlEkVQjmQ6B3OXb0N69mCtGg8O58kZeY1GQyLC1WkSlqn8tL
 lsdpesbI=
X-Gm-Gg: AZFdTZcZiuOG1f7SdxHqStmqykUh2kP6XZO7WosHoYDPqz6DwckH1J5KOdbH9mKIsaq
 MSFm5ZWN+0U5GhsrXYiVzZKDRPwpgNH5SX907NG+FVZgvt/ucSAzZyfgKE1S9i1+7BRfu5MBjvW
 jrpnO3uPpFythbysXbsgVSqBWSSVwktvDK5wdUe6ZKgCacZV5f/lm/MzYaDCCnwlHoYWuFkepja
 PTXr+zzJok6waP5oN2Yqcp/JrBBNyZe/kbkHOQ3tmSLVH7ZjuRSUDj8TRema4CPq66HPZ3hZDY1
 Yn6v6zTscc7DM9C2VSuXVIca9+TsbCQKFscQQML4K8KA8yLKqjOLXh2fdcIBD8LaUmmxYJ9ijln
 XGrL4Je6BrjGLkGqhPP99WKsl44Q07CRdHVuWUfB2OBLupRoNzvTNDX8hR1ncSi4xHuWmtvferE
 eDERY5gLe+fvCou6pjslLrWhwqSbDhalEak6YBrPNJO/STNqdMXOWFXL5xP1sWgo0uEoSsTQfvv
 G7Hp8c1/qEbWrXrU0Jyb7x1lF+i2VAOAv6PE30ectZPJ/1wh34XI+V1osnYdYdHn+rV2y7cBzNc
 LbyLOj2CS0oCUMtD9jEegCdjzYS8NNG7S0i++9XpqRXs0TGpGPV33vg=
X-Received: by 2002:a05:7300:5b88:b0:387:4c40:b7a0 with SMTP id
 5a478bee46e88-38b182a9d4amr46751415eec.14.1798882661063; 
 Sat, 02 Jan 2027 01:37:41 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.37.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:37:40 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 43/88] accel/tcg: Add tracepoint for tlb entry install
Date: Sat,  2 Jan 2027 20:32:14 +1100
Message-ID: <20270102093259.2313570-44-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132e;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x132e.google.com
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
 accel/tcg/cputlb.c     | 3 +++
 accel/tcg/trace-events | 1 +
 2 files changed, 4 insertions(+)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 1504a6ce98..061b084d1b 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -1107,6 +1107,9 @@ static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
 
         desc->n_used_entries++;
         qemu_spin_unlock(&cpu->neg.tlb.c.lock);
+
+        trace_tlb_set_entry(addr_page, entry->addr_read, entry->addr_write,
+                            entry->addr_code, entry->xlat_offset + addr_page);
     }
 
     cmp = tlb_read_idx(entry, access_type);
diff --git a/accel/tcg/trace-events b/accel/tcg/trace-events
index 9eafab5749..ebbae23b54 100644
--- a/accel/tcg/trace-events
+++ b/accel/tcg/trace-events
@@ -10,6 +10,7 @@ exec_tb_exit(void *last_tb, unsigned int flags) "tb:%p flags=0x%x"
 memory_notdirty_write_access(uint64_t vaddr, uint64_t ram_addr, unsigned size) "0x%" PRIx64 " ram_addr 0x%" PRIx64 " size %u"
 memory_notdirty_set_dirty(uint64_t vaddr) "0x%" PRIx64
 tlb_set_page(uint64_t start, uint64_t last, int lps, uint64_t page, int prot) "[%016" PRIx64 ":%016" PRIx64 "]/%d -> %016" PRIx64 " prot %x"
+tlb_set_entry(uint64_t page, uint64_t r, uint64_t w, uint64_t x, uint64_t a) "[%016" PRIx64 "] -> r:%016" PRIx64 " w:%016" PRIx64 " x:%016" PRIx64 " a:%016" PRIx64
 
 # translate-all.c
 translate_block(void *tb, uintptr_t pc, const void *tb_code) "tb:%p, pc:0x%"PRIxPTR", tb_code:%p"
-- 
2.53.0


