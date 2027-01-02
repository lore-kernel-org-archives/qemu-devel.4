Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 751B8606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:37:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PYZb+qQU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvVT-00054Z-NQ; Sat, 02 Jan 2027 04:34:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvVR-0004u7-48
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:34:33 -0500
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvVP-0002KL-7y
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:34:32 -0500
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-38ab8092b33so13922497eec.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:34:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882470; x=1799487270;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gdxmwnIGvvswLu6iWjN9SoxZ68Tr5vDQ1DTOaNeMkNc=;
 b=PYZb+qQUkAhx0JrbYZaGjOi8PdSuUyTjXIfqzc8KN0KqG6Sa7d2jhaYTh5I5XH/AAX
 gJhMiT5Lshkw3M/JNvRBayFbt+8W78fkvvVXApFWEvqHE6qMnXIXeqStfmHGiXHtnnMP
 xkM3xWk5p/BsgTU4O8/oYaPrYPqCuyGVQYZSOiEv9anfMYl6SY63XTSmgjk9wgFxxvAw
 TT8Hq29dQrxGlBERLBK/52nPnuflFPgR+7VZOb8VIkn4lFtnuR+g4fsOKHJl6CKpap4q
 JIb6avfAXDEbttfSC1eU/IGKM3cw1LDPZi4t+vaWBkoplDr26a2b/TzPwr4dDK//Kqrj
 N9vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882470; x=1799487270;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gdxmwnIGvvswLu6iWjN9SoxZ68Tr5vDQ1DTOaNeMkNc=;
 b=18lrCDly/h+0NirhsGLvfMKEe3VsKwH/2/Uv4vL834Ql1DBejWTyjWoWW4uQxXuI6t
 bgAkx7XaI7BzCZdgCXQGrcvWJs5T7XsaXdRq3+qv6I4V1W4dy/jru73A7zGcnu7t5uba
 eKcVRbRBgMZYBModJjI6yHbkblMkZnPklOUEtWrgl5XsRtyslkpyodGhoJchlHycUNbE
 FAi5LHjsFWBWnnnTUgMZgHugf4MuoclqQKeHWcK7DYnXWLVh9BlJrD09H2ZxgNzpvIyd
 4fE4Ugnqzm2okP+pbBWToMX5cki7TvyuFlAVetOBMQvwnNMKHJ1sbo+A9s0c5QEu0hJy
 +ZkQ==
X-Gm-Message-State: AB4q+uEWRBuR3USKrNBcrR/T+HJCV+lAMz5cT1EoQhBWgz/Dv6Szo0UN
 izHNd4WUtNOn/t+m5dVEWTIi7acJVPkx3nk3IDk+aCfniWFRxrv+ZRG2slXD7s2Y75FUQdLuPC6
 VjFeokJw=
X-Gm-Gg: AZFdTZcU16bKJzsA7brr6bnqPBcLTRacYeYcSmty8SAHa9AK0wKBZuKpnCrhj6/htYt
 za/5JH5t0+ycSZ3EIJ5w2qvkWYILRSe8xI5td9yJMNxTk5i1wTsZtreZ0YKcAtXj3WL77pwjzu7
 op8eEe8sdbMMNe+izLz/Uud3pNa6p1qToMxcrccGswDyBqplb4imAbMl7F9Rrd81sayn0W6J4dd
 pkejH/6GhYtEU53WGNbQ6u4WCBdxS86emRUTiEgam1a+PN2Pyz465D4cOt8tC0MR3cYIoJVJfVo
 npsfBcz9M9MbzW0aMEsxGfAjx/VgSeAapdBMi8s6aTSTBNZoYHW+lKfMzovvWwSwKfC/2nNFYpJ
 klDbD+DEurqulvZHieNUiJfsiJ/ZcN3WQHDUxwTmrkbnIOwF8O687HVmrtHUyfR/3BLexPYcTL6
 f3oi/M5k5wUP8EoAGZzxxLIdcSXBpwhEreeUsS5fSO69dswv6vPdPslcQN6P2s4vsDh4eRfV7A1
 8J7K9TbQ7mbi0hGAzBnhFd4iLHj/0YR/cSTBm3uAdqj4/OBFOFKMtFWaWRJ6b8/FOydtXQl35lr
 GwVsBXd39Dh9YiH2f1CQmr0DQO3crt56DuaywIbxnX79eXfGhoro2E8=
X-Received: by 2002:a05:7301:685:b0:387:4ec4:82ab with SMTP id
 5a478bee46e88-38b181e792emr52350980eec.3.1798882469627; 
 Sat, 02 Jan 2027 01:34:29 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.34.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:34:29 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 39/88] accel/tcg: Add mr + xlat_offset to CPUTLBEntry
Date: Sat,  2 Jan 2027 20:32:10 +1100
Message-ID: <20270102093259.2313570-40-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1336;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x1336.google.com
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

Prepare for CPUTLBEntryFull representing more than one page,
and CPUTLBEntry representing a single page subset.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/exec/tlb-common.h |  9 ++++++++-
 accel/tcg/cputlb.c        | 13 ++++++-------
 2 files changed, 14 insertions(+), 8 deletions(-)

diff --git a/include/exec/tlb-common.h b/include/exec/tlb-common.h
index c94d8dc48b..f0d1afff97 100644
--- a/include/exec/tlb-common.h
+++ b/include/exec/tlb-common.h
@@ -36,12 +36,19 @@ typedef union CPUTLBEntry {
         uintptr_t addend;
 
         CPUTLBEntryFull *full;
+
+        /* MemoryRegion for the physical page. */
+        MemoryRegion *mr;
+
+        /* Addend to virtual address to get iotlb value for @mr */
+        hwaddr xlat_offset;
+
         /*
          * Additional tlb flags for use by the slow path. If non-zero,
          * the corresponding comparator above must have TLB_FORCE_SLOW.
          */
         uint8_t slow_flags[MMU_ACCESS_COUNT];
-        /* 21 unused bytes */
+        /* 5 unused bytes */
     };
     /*
      * Padding to get a power of two size, as well as index
diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index eb879361f8..d15e9598d8 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -1080,6 +1080,8 @@ static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
 
         entry->addend = full->host_offset;
         entry->full = full;
+        entry->mr = full->section->mr;
+        entry->xlat_offset = full->xlat_offset;
 
         tlb_set_compare(entry, addr_page, read_flags,
                         MMU_INST_FETCH, prot & PAGE_EXEC);
@@ -1130,8 +1132,8 @@ static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
         *o = (TLBLookupOutput){
             .full = full,
             .haddr = (void *)((uintptr_t)addr + entry->addend),
-            .mr = full->section->mr,
-            .xlat_offset = full->xlat_offset,
+            .mr = entry->mr,
+            .xlat_offset = entry->xlat_offset,
             .flags = flags,
             .did_tlb_fill = did_tlb_fill,
         };
@@ -1402,20 +1404,17 @@ bool tlb_plugin_lookup(CPUState *cpu, vaddr addr, int mmu_idx,
     CPUTLBEntry *tlbe = tlb_entry(cpu, mmu_idx, addr);
     MMUAccessType access_type = is_store ? MMU_DATA_STORE : MMU_DATA_LOAD;
     uint64_t tlb_addr = tlb_read_idx(tlbe, access_type);
-    CPUTLBEntryFull *full;
 
     if (unlikely(!tlb_hit(tlb_addr, addr))) {
         return false;
     }
 
-    full = tlbe->full;
-    data->phys_addr = phys_addr_from_full(full, addr);
+    data->phys_addr = phys_addr_from_full(tlbe->full, addr);
 
     /* We must have an iotlb entry for MMIO */
     if (tlbe->slow_flags[access_type] & TLB_MMIO) {
-        MemoryRegionSection *section = full->section;
         data->is_io = true;
-        data->mr = section->mr;
+        data->mr = tlbe->mr;
     } else {
         data->is_io = false;
         data->mr = NULL;
-- 
2.53.0


