Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF1E1606A683
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:38:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ahv2c+Qm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvYg-00074K-PE; Sat, 02 Jan 2027 04:37:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYd-0006nC-IW
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:37:51 -0500
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYb-0005zx-Io
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:37:50 -0500
Received: by mail-dy1-x1334.google.com with SMTP id
 5a478bee46e88-38a2a394335so12361299eec.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882667; x=1799487467;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=o2Jv3luA7ElA90D3OC1fUVjA/DUp542afV3NbVrGILA=;
 b=Ahv2c+Qm44y7Q/cR6I9Pirg7JhD1EzVFoo+GbKh26jlSZO0VayZPq6pqcxZoGe3+fX
 Nks2jkLk1S3mumku2PG37g0MtsCwXkF+v5QQa0D8U45zCVtqr+DQeKIKTdB2ua+hKWrs
 UitByufZa3c2L9H941SfvNbWV+1FToO6eP0jdM5KWmajC8z1EsuDBtku88JYS29QZg9t
 8fRRTeGhHUY0kaG0U1lbaLOadbXAXQm3pXDqYMWCwT5qzr3B928vQR+uBa+a9KOz8Bk5
 0aRd1M9d0tjJ+/bnJgQMHuE5wyPuYFlEdd/Y3qCxSP8tocD4E1OiDePGzG6E+Spaemfg
 eKGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882667; x=1799487467;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=o2Jv3luA7ElA90D3OC1fUVjA/DUp542afV3NbVrGILA=;
 b=PQBOnVhVLxz7D0JWM7N/XrXfAE6CSMxskCb2515uUScsTNE1P+D4zsmp6Zm9kYgH+2
 caPoD1c4oVHZJhv61PdDODQCIiBwyEjH9ryZ0UBJnnKR+L88vESBFccygunuAEY06x+W
 rXfDe/X6U39HI8xXfUOL5w6J9uvvNTz0W6XtNt7KTVD+SwN3wSNWw0gGRIJjiRL2XNKO
 F0vjaR1xuCr81WbeQwTeXaKL6e3WLk+AswM14ikd98m2N77utMd96vPMafIaUBRhRHx3
 IGCMF9lmbdyAX0YIsPXq8RGWo6IJkXG0o06wU3V/C603huNCA0kePC32aTG+Qnqp0yIA
 53zA==
X-Gm-Message-State: AB4q+uH/3111Svugn7O/TAjNTIdbEUNhSMxPw56bekt1hKfWh6n2W/49
 Pay4RiCZrHHNhNAFMvtA5EqqClk8+eDo0NJTHmOfV09KBkBXnG5ezbqEIFzMBayRfdHTo2HJTvI
 8bQTDitQ=
X-Gm-Gg: AZFdTZd9dwYzsvGcuciLvmVjUfdjc6xdOpJtf6o4vN58vGGXsgmVZG2XWkmlOjlGuhu
 EgjFZPKhhgTQbXc29XbHaritm8H7jZVfB9IaLb2HG4nwIU4jCKwJ4bTH2cr8EEer2bYPOyWmZrI
 t5HxoFRRfXi11g4ae0aIwakleZtMyWu5TFbmPLwUjvzrurnvEAch8akqe6WCusN+IPzhYOLgEb8
 ual70TY3gRHrhspKZaxoa93oPx/POi+OQmYMSy/0t2EAqYS0RDl0s+Gr/a5NFfxKz1/iL6PtGdF
 wrxP8PjqJWm5Ig/K6ggLsJyDq+ar/H9Cac1+xtBwskFTeZ7HmFf/8iwsg8k1+mt3PKGZKsB+pQb
 vPwlG2jbKIPy7cJ+kPfvP881JMGjCtepapBWZwnOZ4q0Em69yN/yk1850BGT7XXfDjtM+PCVjng
 dszG+SHdcsplYRmB1z0n9bIzxC+30tI1aPipG6mkPvjJ4CJSz9bRAeofNj/tVZqTufH1RymeA/3
 mDSR0b+w/czm01YLLFyWoSMUmdlu3Sv4Q63D1jaEmY0d1tEUKc2P+BSMn+fxTy64qWh7c0mJ35p
 eEbgPF/KEk0ZbjK0Dj4aOou31Y69UUQwirfjMTxMN+B6wvGPvHM+rXta
X-Received: by 2002:a05:693c:2d8a:b0:389:cc57:b225 with SMTP id
 5a478bee46e88-38d7240d5fbmr18151532eec.10.1798882667356; 
 Sat, 02 Jan 2027 01:37:47 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.37.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:37:47 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 46/88] system: Merge tlb_reset_dirty_range_all into caller
Date: Sat,  2 Jan 2027 20:32:17 +1100
Message-ID: <20270102093259.2313570-47-richard.henderson@linaro.com>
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

This function is only called once.  Merge it into
physical_memory_dirty_bits_cleared, where the assert
is obviously true from the preceding if.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/exec/cputlb.h |  1 -
 system/physmem.c      | 36 +++++++++++++++---------------------
 2 files changed, 15 insertions(+), 22 deletions(-)

diff --git a/include/exec/cputlb.h b/include/exec/cputlb.h
index f7f7020382..d65ced695b 100644
--- a/include/exec/cputlb.h
+++ b/include/exec/cputlb.h
@@ -29,7 +29,6 @@
 #include "system/ram_addr.h"
 
 void tlb_reset_dirty(CPUState *cpu, uintptr_t start, uintptr_t length);
-void tlb_reset_dirty_range_all(ram_addr_t start, ram_addr_t length);
 #endif
 
 /**
diff --git a/system/physmem.c b/system/physmem.c
index 0720ec5b17..3b88495e30 100644
--- a/system/physmem.c
+++ b/system/physmem.c
@@ -879,30 +879,24 @@ found:
     return block;
 }
 
-void tlb_reset_dirty_range_all(ram_addr_t start, ram_addr_t length)
-{
-    CPUState *cpu;
-    ram_addr_t start1;
-    RAMBlock *block;
-    ram_addr_t end;
-
-    assert(tcg_enabled());
-    end = TARGET_PAGE_ALIGN(start + length);
-    start &= TARGET_PAGE_MASK;
-
-    RCU_READ_LOCK_GUARD();
-    block = qemu_get_ram_block(start);
-    assert(block == qemu_get_ram_block(end - 1));
-    start1 = (uintptr_t)ramblock_ptr(block, start - block->offset);
-    CPU_FOREACH(cpu) {
-        tlb_reset_dirty(cpu, start1, length);
-    }
-}
-
 void physical_memory_dirty_bits_cleared(ram_addr_t start, ram_addr_t length)
 {
     if (tcg_enabled()) {
-        tlb_reset_dirty_range_all(start, length);
+        CPUState *cpu;
+        ram_addr_t start1;
+        RAMBlock *block;
+        ram_addr_t end;
+
+        end = TARGET_PAGE_ALIGN(start + length);
+        start &= TARGET_PAGE_MASK;
+
+        RCU_READ_LOCK_GUARD();
+        block = qemu_get_ram_block(start);
+        assert(block == qemu_get_ram_block(end - 1));
+        start1 = (uintptr_t)ramblock_ptr(block, start - block->offset);
+        CPU_FOREACH(cpu) {
+            tlb_reset_dirty(cpu, start1, length);
+        }
     }
 }
 
-- 
2.53.0


