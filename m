Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A7A606A683
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:34:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LciAXNMR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvUw-00031m-JV; Sat, 02 Jan 2027 04:34:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUs-0002qa-Tb
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:59 -0500
Received: from mail-dl1-x122f.google.com ([2607:f8b0:4864:20::122f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUq-00067j-W8
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:58 -0500
Received: by mail-dl1-x122f.google.com with SMTP id
 a92af1059eb24-1b589050416so6949741c88.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:33:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882436; x=1799487236;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1mUbG7GGyahvS2V2mxx6tWqcvtSvlN0p6Iufa8S4Hvo=;
 b=LciAXNMRklNo4J1zQZSQ79vSxzxVzoaGfdEUUSNVQ1bnDaF6cOGwtQ9wNTE+4AJxjC
 A+5dzE32GD/NFTPqWxYzx2AThkT6WSf0so/CEpHvc+QSBoLkFwg46kGt52rvzP10GPZ2
 gWAZqYQoTakN7PCkogyfi53jq9I8Tb2dEQB7aNQMnFxjNgP70WVFFS0FbCGAlghlScrQ
 A3xB2J8ZQFAK+v1n1M3IvPY8HQG3RJ6XAaahbgrkw1sAHLiMEAP2Z9AuM+qg3ikQSxEs
 XfCvT+fy10XhLF4wVCnPzjlrovfNHF80GhDd/3P38IVtXQhnRhimS3XpmFgm9oW6osuI
 k9Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882436; x=1799487236;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1mUbG7GGyahvS2V2mxx6tWqcvtSvlN0p6Iufa8S4Hvo=;
 b=QH0U238ch9jNx6VULRBzYb7/1hbNO3lT1F/gMr9I3+kFe+BjXf8QpJf5odFH8GlNfz
 aHc1QYOyjAeGYmY669c46vJH3QllMsniAsCEd+b7fMeKMXyygSd1jkQJRQtifoQ51nkS
 PNmFdbKTMXlZF0G0HOL+0MAoxmOMpXhkJHNgh0h8qC4/5eNOEtDBZhjlQuPc5KX9EF5L
 XduoGt6QXMOtj/1Y9sNFkrLyiyr6oA1tp448ES/FSiyGo8v8n+E7LOLU6go46p9TAhkG
 JyWRGOVh/2qjnIl9P7smOdtRomGACguwbMlEZeA1imLqy1FTlh3n6VxldGUUD1fKqgx3
 eaLw==
X-Gm-Message-State: AB4q+uEPADPHoER0XBATUr++FX87S96wWLg4TuBZy+0joNRvIqM9ITxn
 GlYxfk3ndlz2nJBU+/M92dzrIsPQL8i/lmpnra9mK5mhz9cPloFFWvvl5lFfUQanktvauAOaPEv
 eJswXF0w=
X-Gm-Gg: AZFdTZdiA6doyV84wSkTcta++hmKGEM119naz+AzdJbU+f2/g0swkPQwY02RAGPE6NY
 Kmj96lvzd8qjIEGxkHwFCQwzgBTrP27h1a0LykucB+vzcnDN+/bsd1qJetISwkkNBxJQwvzIGJN
 8dxUQw2jTak1+nie20Le5BuOF0fNJxaqXRuz0w4y4C3j21pzPdNxKBoQHDKAwLlTM+SKIrTmM4T
 axU/vqasIcdMfMMnHT6AfHH3Tr0cwUTdZihaTB+EQcJJ8UCz0WeA6MgUaFhMLY+02++9JjFDLhf
 rpBLtexg+Y22Ujs1ojUxVPglTwmPTBAcEOAX1M0FJroi9Zuk2HF5oRyTjAZ13vYT7lERQXP0WQD
 pyxnLHkJZWTobSv3zcNSL58FNdRb/SckExcpoCiNxbmKP0xDcTF3rnfIDcCyYTQwL6Xx5Caeyyn
 /IY6aidmI8VHhYx8Wb69OZ5AUE4qkjA26UyTOVap5XPIQF314wEBzWIDd+iI1DSb4IQVf0ffxXu
 net2+3075iKdLFhm3lZ1B3BSBnxX3MDxljMxUmlP6vFLo27S+Fmzd7U6Q/ywHcB58lxo/10rxTX
 Zp5dL91XeB5E56DA05HkdcygH0dU6b3seJ/sV/qGsu58dkaYTjPrOoA=
X-Received: by 2002:a05:7023:a8e:b0:185:b157:f271 with SMTP id
 a92af1059eb24-1c9b78e3c24mr51196222c88.23.1798882435393; 
 Sat, 02 Jan 2027 01:33:55 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.33.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:33:55 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 23/88] accel/tcg: Merge tlb_flush_range_locked into the
 only caller
Date: Sat,  2 Jan 2027 20:31:54 +1100
Message-ID: <20270102093259.2313570-24-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122f;
 envelope-from=richard.henderson@linaro.com; helo=mail-dl1-x122f.google.com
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
 accel/tcg/cputlb.c | 91 +++++++++++++++++++++-------------------------
 1 file changed, 42 insertions(+), 49 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 096bb2d132..ddf49aed70 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -490,53 +490,6 @@ static void tlbdesc_flush_vtlb_page_mask_locked(CPUTLBDesc *d, vaddr page,
     }
 }
 
-/* Return true if the entire tlb was flushed. */
-static bool tlb_flush_range_locked(CPUState *cpu, int midx,
-                                   vaddr start, vaddr last,
-                                   vaddr mask)
-{
-    CPUTLBDesc *d = &cpu->neg.tlb.d[midx];
-    CPUTLBDescFast *f = cpu_tlb_fast(cpu, midx);
-    int64_t n_pages;
-
-    /*
-     * If @bits is smaller than the tlb size, there may be multiple entries
-     * within the TLB; otherwise all addresses that match under @mask hit
-     * the same TLB entry.
-     * TODO: Perhaps allow bits to be a few bits less than the size.
-     * For now, just flush the entire TLB.
-     *
-     * If @len is larger than the tlb size, then it will take longer to
-     * test all of the entries in the TLB than it will to flush it all.
-     */
-    if (mask < f->mask || (last - start) >= f->mask) {
-        tlb_flush_one_mmuidx_locked(cpu, midx, get_clock_realtime());
-        return true;
-    }
-
-    /*
-     * Check if we need to flush due to large pages.
-     * Because large_page_mask contains all 1's from the msb,
-     * we only need to test the end of the range.
-     */
-    if ((last & d->large_page_mask) == d->large_page_addr) {
-        tlb_flush_one_mmuidx_locked(cpu, midx, get_clock_realtime());
-        return true;
-    }
-
-    n_pages = ((last - start) >> TARGET_PAGE_BITS) + 1;
-    for (int64_t i = 0; i < n_pages; ++i) {
-        vaddr page = start + (i << TARGET_PAGE_BITS);
-        CPUTLBEntry *entry = tlb_entry(cpu, midx, page);
-
-        if (tlb_flush_entry_mask_locked(entry, page, mask)) {
-            tlb_n_used_entries_dec(cpu, midx);
-        }
-        tlbdesc_flush_vtlb_page_mask_locked(d, page, mask);
-    }
-    return false;
-}
-
 typedef struct {
     vaddr start;
     vaddr last;
@@ -558,8 +511,48 @@ static void tlb_flush_range_by_mmuidx_async_0(CPUState *cpu,
      * entries, so only the dirty ones need scanning.
      */
     for (MMUIdxMap w = d.idxmap & cpu->neg.tlb.c.dirty; w != 0; w &= w - 1) {
-        flush_all |= tlb_flush_range_locked(cpu, ctz32(w), d.start,
-                                            d.last, d.mask);
+        int mmu_idx = ctz32(w);
+        CPUTLBDesc *desc = &cpu->neg.tlb.d[mmu_idx];
+        CPUTLBDescFast *fast = cpu_tlb_fast(cpu, mmu_idx);
+
+        /*
+         * If mask is smaller than the tlb size, there may be
+         * multiple entries within the TLB; otherwise all addresses
+         * that match under mask hit the same TLB entry.
+         * TODO: Perhaps allow bits to be a few bits less than the size.
+         * For now, just flush the entire TLB.
+         *
+         * If the range is larger than the tlb size, then it will take
+         * longer to test all of the entries in the TLB than it will
+         * to flush it all.
+         */
+        if (d.mask < fast->mask || (d.last - d.start) >= fast->mask) {
+            tlb_flush_one_mmuidx_locked(cpu, mmu_idx, get_clock_realtime());
+            flush_all = true;
+            continue;
+        }
+
+        /*
+         * Check if we need to flush due to large pages.
+         * Because large_page_mask contains all 1's from the msb,
+         * we only need to test the end of the range.
+         */
+        if ((d.last & desc->large_page_mask) == desc->large_page_addr) {
+            tlb_flush_one_mmuidx_locked(cpu, mmu_idx, get_clock_realtime());
+            flush_all = true;
+            continue;
+        }
+
+        n_pages = ((d.last - d.start) >> TARGET_PAGE_BITS) + 1;
+        for (int64_t i = 0; i < n_pages; ++i) {
+            vaddr page = d.start + (i << TARGET_PAGE_BITS);
+            CPUTLBEntry *entry = tlbfast_entry(fast, page);
+
+            if (tlb_flush_entry_mask_locked(entry, page, d.mask)) {
+                desc->n_used_entries--;
+            }
+            tlbdesc_flush_vtlb_page_mask_locked(desc, page, d.mask);
+        }
     }
     qemu_spin_unlock(&cpu->neg.tlb.c.lock);
 
-- 
2.53.0


