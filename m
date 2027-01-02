Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3E4F606A683
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:38:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dKcYDowt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvYj-0007LJ-Sd; Sat, 02 Jan 2027 04:37:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYc-0006ks-OY
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:37:51 -0500
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYZ-0005hW-MA
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:37:50 -0500
Received: by mail-dy1-x1334.google.com with SMTP id
 5a478bee46e88-386bd881d39so700981eec.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:37:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882665; x=1799487465;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Cnngafp6sKM3L5cMl9XykkaJayWJH+f7XH6IweCIbtw=;
 b=dKcYDowtFBLpNp8YVHBzIDTah1H+TpYE8g44+F01hbnQ9rcLt7InH+PMAR/lEqSOW5
 9zBdYZVR6WgMJ4FkxyfID+CDccjVh8ARyw6jrlT6TWGrUndEIt2V1R7P8MZF6TlsC1Y+
 QGIckS+v40Yr0ypKFwO/Dm++glp2SIz9QG45rYlzYRYyxEnJ9eRs28LS5HhDswZDeAO2
 5keOVR5NSfr2mxGOHrPeaTe+8ts2n1G1HHc8ZZTRvp4jyA7uBruEYDPXUo+pc/dbSbrH
 VZDJJak+qplMK5oRRldxPOlwBm5ljNIGV+wgeSrm7Bn5NQ8YG0TOfxVdjwByQx1Hf8Av
 4OWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882665; x=1799487465;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Cnngafp6sKM3L5cMl9XykkaJayWJH+f7XH6IweCIbtw=;
 b=nfRN1Yd8jeefMU78DONaMq/3LZFmkkOqSVYqYltjXwGjeLqXz3WvlsJi3UkRjvU7vC
 CJHAB+om7J+Ckf4MzzUFWJvQ/5utxp8N2+0rLQugba/DSJwSFfJzDuNvJvPIDeai1itM
 lj+jdfJ7awzAXUhTjJ99TCMy4kM9vk6mfJChcQspZkeepUlrIOpWgap60aysP6hPSQEG
 RzapwbRb8F0v41AdhKc+y5exPZyDany/4nhml5QbGz9IZzGGJCV95fa9QLZUTjcHMyCY
 KltZ5lGYOu57TPDguccFlIKGqqEAyUUDpzo6sCarcHJVfahQBC7iaL8InUJVB9UVIrwt
 F5ww==
X-Gm-Message-State: AB4q+uEGsVF9LJEQP6eqeEGOvd0GKIBltd9RXIj3yxPSIpI6H9Yyk+J3
 DAVOsR7O3izSi6NBAUfDNucHaiMV4DI0GHgbvRSJO3ux1cv5iFXs9R7xLMvDgUHHgq9uy2AdTi1
 VQMMhu6g=
X-Gm-Gg: AZFdTZe46/jE9GjKAVYWaZJ9SchZCEtzreK44VYHMUPXRfp9hwNvnReSpJQPbfY2e4I
 BuERHyJdsRXI++5Fr8CA4T3mnwLaIllgr++Wdmaus8jYWpuiYYVINlfpM6y1YrYQvPEZ0fEt8pY
 8/loHWyOQ9QDgAA7u2QJ8Wia+erh4lo8PHjHfXDTXmgFMeNuAlCJQbMcbg+GIZECh7rQBcM6V6T
 SXfkPM5eKIl0E+Ri79GMuQmGWgHSPbfVcAKkEUFDCuzloLEwMvPvV6/c8ThnmjCS1h08zt3r11i
 HyBIwqrxQ/Zatuv53tES9rCpZHPyTGbIVvcjfrnix75CPgqruS9Yyn63o77dBO2ILzcIeg7DZFu
 tOJGxM97NqfXlBuKswcoylnWpEJh3ritVZTcYqrHanf5ZIZHMUlJ13PEPbynH5j/ZUK8UpJvYxO
 gltQjmWUmBHObB6OnoNLmIqnS2dMuI3FdIvoKnfb9+gc2PDuw24NqwPsBZF/g55BOnDMijiPLuh
 6w1vf1CTntGQ2NnbuNrkcJ2jIIdpiMf52U58rOpZ53kY27WCatggKcPTalgaaaOMLp0xM4PtTBn
 jK6LEeMiGYhOcGshl7pfNE9UZjNoG5hzzL3YAIbec482n3Pq6vmgcdY=
X-Received: by 2002:a05:7300:1913:b0:378:314:4042 with SMTP id
 5a478bee46e88-38b27893b4fmr53429365eec.14.1798882665358; 
 Sat, 02 Jan 2027 01:37:45 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.37.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:37:45 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 45/88] accel/tcg: Add tracepoint for tlb_set_dirty
Date: Sat,  2 Jan 2027 20:32:16 +1100
Message-ID: <20270102093259.2313570-46-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1334;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x1334.google.com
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
 accel/tcg/cputlb.c     | 15 +++++----------
 accel/tcg/trace-events |  1 +
 2 files changed, 6 insertions(+), 10 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 924be63749..c435336667 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -719,15 +719,6 @@ void tlb_reset_dirty(CPUState *cpu, uintptr_t start, uintptr_t length)
     qemu_spin_unlock(&cpu->neg.tlb.c.lock);
 }
 
-/* Called with tlb_c.lock held */
-static inline void tlb_set_dirty1_locked(CPUTLBEntry *tlb_entry,
-                                         vaddr addr)
-{
-    if (tlb_entry->addr_write == (addr | TLB_NOTDIRTY)) {
-        tlb_entry->addr_write = addr;
-    }
-}
-
 /* update the TLB corresponding to virtual page vaddr
    so that it is no longer dirty */
 static void tlb_set_dirty(CPUState *cpu, vaddr addr)
@@ -742,8 +733,12 @@ static void tlb_set_dirty(CPUState *cpu, vaddr addr)
      */
     for (MMUIdxMap work = cpu->neg.tlb.c.dirty; work != 0; work &= work - 1) {
         int mmu_idx = ctz32(work);
+        CPUTLBEntry *entry = tlb_entry(cpu, mmu_idx, addr);
 
-        tlb_set_dirty1_locked(tlb_entry(cpu, mmu_idx, addr), addr);
+        if (entry->addr_write == (addr | TLB_NOTDIRTY)) {
+            entry->addr_write = addr;
+            trace_tlb_set_dirty_entry(addr);
+        }
     }
     qemu_spin_unlock(&cpu->neg.tlb.c.lock);
 }
diff --git a/accel/tcg/trace-events b/accel/tcg/trace-events
index 37d7da4ec5..a827a1b661 100644
--- a/accel/tcg/trace-events
+++ b/accel/tcg/trace-events
@@ -13,6 +13,7 @@ tlb_set_page(uint64_t start, uint64_t last, int lps, uint64_t page, int prot) "[
 tlb_set_entry(uint64_t page, uint64_t r, uint64_t w, uint64_t x, uint64_t a) "[%016" PRIx64 "] -> r:%016" PRIx64 " w:%016" PRIx64 " x:%016" PRIx64 " a:%016" PRIx64
 tlb_reset_dirty(uintptr_t host, uintptr_t length) "host:0x%016" PRIxPTR " len:0x%" PRIxPTR
 tlb_reset_dirty_entry(uintptr_t host, uint64_t aa) "host:0x%016" PRIxPTR " va:0x%016" PRIx64
+tlb_set_dirty_entry(uint64_t va) "va:0x%016" PRIx64
 
 # translate-all.c
 translate_block(void *tb, uintptr_t pc, const void *tb_code) "tb:%p, pc:0x%"PRIxPTR", tb_code:%p"
-- 
2.53.0


