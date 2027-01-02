Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A4A606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=o42bUtHF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvUO-0002Vp-AI; Sat, 02 Jan 2027 04:33:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUJ-0002Tt-SA
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:24 -0500
Received: from mail-dl1-x1231.google.com ([2607:f8b0:4864:20::1231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUI-0001WO-84
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:23 -0500
Received: by mail-dl1-x1231.google.com with SMTP id
 a92af1059eb24-1d46385cc95so6825226c88.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882401; x=1799487201;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uaso4MqBcBXOOCNaddD7RO3qdD3ma5YMJVF31np2+2Q=;
 b=o42bUtHFZ/eLbQpH9Ybv7WugYARogs7zKUntUnxWYARTfQBfTeATJEmlLNzF4ZhWVN
 tvMyqYHIISGqBnN9/92+G1wtsVLx3cEmF/D34tmnMFyhnHYKWaJFbsEJeKgi3XIWiBIM
 kEV4xl5raiN5gvCgPbH4etjntQFSNDiQA9wP1jj7oyfgwZvbNyQ0afWUQUujxdLn0iRX
 VPBeVdMJVFDDGBy37WyWfY1+jpWROCD3aZl9Hdj9WRwJzjWwmwL92FIGQjw474Md1cgv
 s5DJXLNShM55Q0mZtmaXcMOa1ny58q40HzbIoGuhsVnjz83Sz2oXFY5c+YR6tXYljwUi
 XPZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882401; x=1799487201;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=uaso4MqBcBXOOCNaddD7RO3qdD3ma5YMJVF31np2+2Q=;
 b=UYZBy8ZcGnqHBKeR19AA5+jJX5uDVQQ97Nq4i/mbW8RalZ4gDOo5v1g6rQxNgVk9ky
 af32mOE6vvdENA1Dy3zCu3qCEzSgwSqOW1bPzFEbTAQjv2DOExpL6QHpJ/b4P08Kz9o5
 hqCGvrln9RWTgwda7+Lf+FJ8R7Riad6/RH5J/HAUlxIB9f+c+XcFsEB7vPyPEXAX26TA
 cTcmmXy4Eygy42DYcPjsNKACFLZKcA4S7XHOZkOqtLyDMzFAjbDPrc0XTAmhO47ouXzB
 ViURBrf4uTqDkq1o9duQWqOM6i3Q790KZu1BYhnfnGYlD0neGMR7UmQAVoyoAitkq0D8
 aJ0g==
X-Gm-Message-State: AB4q+uHdXsI6fgjNDK3xI1nBuh6haUaJuXujtz71OpMP5Bqn42phMdtP
 YqFD1gEyEHIKEELf04uC5FhviX4/ai9bZEnPCxrIl75oq66UrSxvwVfOOqaNm6AFmhza5x0G1xn
 bWjHA+oU=
X-Gm-Gg: AZFdTZfhOlAy2YzF5XZwET3Qi06pOeJ+AQEydpbi4YjIEUfbsEL2rOporemoKC5eYUL
 BsfFs+VmYhfzseGjvYneM05SUDgymyZAjDOtZE/SjLfMprqiYfw/WI5hHhN25/LAURmO3aA0J9h
 rC+bN2sY+auzva+pSRcsvk5Y8T0tVm7UrsHjdZv4esJl2eSlKRzvhrZ7K74bT+Vvj14cTuTUgTy
 LsYEpISq/MUZYNPW18rmxGkdp53h309UonMGwCQ3tSSoPtI13dIEZYPTEZuLvMPgN0EEJid+JUN
 zTxhL0Rypnsl2xiwTJZz7S9G8d/cYeeRcwW0aCImeudYPTEqGChOct2rBdkf0p/7iN52aRX+RfW
 pULrPdUUFviUkOnN3FSgyCXhW/ohfwbNpFxgkS7ZRDgRtgJDvMNNsHVlyUCTT/swx0Yjipd/QgX
 xCn84IeMW5qVeJunSttw67bbwf5Gz/RIOtixAmBIxShgwXBRB6G4LZ6qjW59zWtXWIRgB8eM/8X
 YeyDAy8Q/Np+QpkEttwlpPs01PMOHtlEUAeXUaRtVQk0okhxK93N2ZzrhXQ7AW7FXjZRXzR1B/P
 jRZVBBd/JUGNMJDtEHC1axAb03pyokm41jUUIzpLuZ7dXxn1IqXD/NA=
X-Received: by 2002:a05:7023:c9cc:20b0:1b5:709f:d57a with SMTP id
 a92af1059eb24-1c9b96cd5d0mr32906227c88.31.1798882400694; 
 Sat, 02 Jan 2027 01:33:20 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.33.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:33:20 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 07/88] accel/tcg: Introduce EMPTY_FASTTLB
Date: Sat,  2 Jan 2027 20:31:38 +1100
Message-ID: <20270102093259.2313570-8-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

We want -1 for the comparators, but we'll want NULL
for any embedded pointers.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 244d5276f1..832f9b3aa2 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -63,6 +63,12 @@
     do { (void)(cpu); } while (0)
 #endif
 
+#define EMPTY_FASTTLB     \
+    (CPUTLBEntry){        \
+        .addr_read = -1,  \
+        .addr_write = -1, \
+        .addr_code = -1,  \
+    }
 
 /* run_on_cpu_data.target_ptr should always be big enough for a
  * vaddr even on 32 bit builds
@@ -76,11 +82,6 @@ static inline size_t tlb_n_entries(CPUTLBDescFast *fast)
     return (fast->mask >> CPU_TLB_ENTRY_BITS) + 1;
 }
 
-static inline size_t sizeof_tlb(CPUTLBDescFast *fast)
-{
-    return fast->mask + (1 << CPU_TLB_ENTRY_BITS);
-}
-
 static inline uint64_t tlb_read_idx(const CPUTLBEntry *entry,
                                     MMUAccessType access_type)
 {
@@ -261,8 +262,12 @@ static void tlb_mmu_flush_locked(CPUTLBDesc *desc, CPUTLBDescFast *fast)
     desc->large_page_addr = -1;
     desc->large_page_mask = -1;
     desc->vindex = 0;
-    memset(fast->table, -1, sizeof_tlb(fast));
-    memset(desc->vtable, -1, sizeof(desc->vtable));
+    for (size_t i = 0, n = tlb_n_entries(fast); i < n; ++i) {
+        fast->table[i] = EMPTY_FASTTLB;
+    }
+    for (size_t i = 0, n = CPU_VTLB_SIZE; i < n; ++i) {
+        desc->vtable[i] = EMPTY_FASTTLB;
+    }
 }
 
 static void tlb_flush_one_mmuidx_locked(CPUState *cpu, int mmu_idx,
@@ -439,7 +444,7 @@ static bool tlb_flush_entry_mask_locked(CPUTLBEntry *tlb_entry,
                                         vaddr mask)
 {
     if (tlb_hit_page_mask_anyprot(tlb_entry, page, mask)) {
-        memset(tlb_entry, -1, sizeof(*tlb_entry));
+        *tlb_entry = EMPTY_FASTTLB;
         return true;
     }
     return false;
-- 
2.53.0


