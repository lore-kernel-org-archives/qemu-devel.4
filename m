Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0AE4606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CfogM5Pu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvYg-00070i-6q; Sat, 02 Jan 2027 04:37:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYZ-0006cM-UP
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:37:49 -0500
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYW-0005N9-OH
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:37:47 -0500
Received: by mail-dy1-x1335.google.com with SMTP id
 5a478bee46e88-33fb4680717so556740eec.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:37:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882663; x=1799487463;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RmZm3UFucCOXjtv1NMEC1Q6pL6NfEBpU3ky9qBocno8=;
 b=CfogM5Pu7dsRmbUCbwfr1crKhYK6KYZY1MoBHrVUd1jayUom7/P5yzaFCKYY0+ylSJ
 YWaeIxzeQ2eafsVV+iVMrrGs3/iwkKh0F6ozf+TnXM7ppPyGl13/DGHqqjACJinzGrT0
 a9nJqBD8BRhxakNaHs1vsOsYP59DUgBawDBIHhW1s0LozZPa/L44TEQrfr7Tg5To3yo3
 GXCuNMzeInuHBQpdw33VNk7XpyJCgg8blKB3ZrJea+u7bgIoWQaWXLA8WdQQ9tG0hQdQ
 zV/qMK059cY8DK4VWRsMgD3lc6X2GG9Efi1eheBLRxcRyVE7GrXwe+RHQlqnUN/5X58Z
 WwzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882663; x=1799487463;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RmZm3UFucCOXjtv1NMEC1Q6pL6NfEBpU3ky9qBocno8=;
 b=OQUecUxl0VcQjZuQJ88XXmwu3MuQwTwwQcwq6C4Lg9UpwWNHkkJ7iSHmpzEvsK9WT4
 dPTCnwZIz/Ut32P22Wt5chT7jvAmN2aluBoJS3DNcEFBKYGUKTZG6lmhhX/YIkW9lzm8
 O408WoDXUOYtp+WWmIsJNyFlFvn3ag3NI676VYO0r1D8mxuexv202yHEXnX91Xz0aats
 QfeJ2BgNbdeNzfdZ5Kv1VeVlMrMnSwfjpe5GNw2Hx1pU+zhifcH1SFHmVDhWKdj/3jQM
 Fb3hplG1hTxub0fBXb3iLDpVB8S3YOE/7GTnuBy8CroRW9WPA0zDALhNpBh1nRYd4ZER
 z2Ag==
X-Gm-Message-State: AB4q+uEgoraUmdjYnv12HX+IfC8jNbXdUIGOwoqIpXQwkeqPYDyyuWzX
 PxHwJI2u19VZvWYIxRi6+g38hE672pslYq4oZjeaRo6hoTUb2B+JEJdKwKifavHB7z+R1UbD6Ai
 J/txuY38=
X-Gm-Gg: AZFdTZeWdSsQGeT6RLFbPg/VEFDsZWVWf18KyNg2bnGyt3ke3QbFoqlZRn2HGMsh13X
 xeB9J5qck8iuatlEQ+nOZ/3iMTj8vHsrfsH5C5c+mtUoPQPebFEZgwzXKEfJMtHjqdZRSXzojIk
 TRmu+PG7oEjdkEEzOhNFylizvcvLMOPLmQfRuK9U4ACPD+XCd3wT+QJ4uiNrs5lR0ZpNXyGU24i
 Lm2FyQTLwcDcytybonNHKGl9Q5sUpsbrAMZSrHgQ4iSOebO+L52jUmQlZdWYlgMSYKqNfOyAhv1
 xyA+Gh2qRWOp9lIhbT3e3Uq4ti8rVhHAGH6hqqhb+DDa1HjiWAw4N2K0Alzkc4x9nBa8rg6H4Qg
 eUviJeVZ8k+XlwHCHuFJ9ihcsvFFbjYkvw67zjiK0dn7uURF92vxTdZi9VYxskYT3x8ZjYI/YgG
 1WPTLTnb0Gwvq9TSva+ZZWMAOeC68pgqbv9pqv2Xdk2pvENHIruEFADoN95F94IOWvPRI3EQvdN
 xIiy0ftsCc7URBw8nShur/3Z6fYYN6y6232z8zp9xj2Fj9a2chrFIIU/6b1Mz6L//exK9WhxE4l
 pro+HHM5YHZrVUKQFd4gekfvlaJSvE4bs7h0b1MNDTl8fzAt5kx4ZCE=
X-Received: by 2002:a05:7300:f691:b0:38a:b193:6151 with SMTP id
 5a478bee46e88-38b278cf5bemr54023308eec.9.1798882663190; 
 Sat, 02 Jan 2027 01:37:43 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.37.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:37:42 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 44/88] accel/tcg: Add tracepoints for tlb_reset_dirty
Date: Sat,  2 Jan 2027 20:32:15 +1100
Message-ID: <20270102093259.2313570-45-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1335;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x1335.google.com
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
 accel/tcg/cputlb.c     | 5 ++++-
 accel/tcg/trace-events | 2 ++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 061b084d1b..924be63749 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -686,9 +686,11 @@ static void tlb_reset_dirty_range_locked(CPUTLBEntry *ent,
 
     flags &= TLB_INVALID_MASK | TLB_MMIO | TLB_DISCARD_WRITE | TLB_NOTDIRTY;
     if (flags == 0) {
-        uintptr_t host = (addr & TARGET_PAGE_MASK) + ent->addend;
+        vaddr addr_page = addr & TARGET_PAGE_MASK;
+        uintptr_t host = addr_page + ent->addend;
         if ((host - start) < length) {
             qatomic_set(&ent->addr_write, addr | TLB_NOTDIRTY);
+            trace_tlb_reset_dirty_entry(host, addr_page);
         }
     }
 }
@@ -700,6 +702,7 @@ static void tlb_reset_dirty_range_locked(CPUTLBEntry *ent,
  */
 void tlb_reset_dirty(CPUState *cpu, uintptr_t start, uintptr_t length)
 {
+    trace_tlb_reset_dirty(start, length);
     qemu_spin_lock(&cpu->neg.tlb.c.lock);
     /*
      * An mmu_idx that is clean in c.dirty has been flushed and holds no
diff --git a/accel/tcg/trace-events b/accel/tcg/trace-events
index ebbae23b54..37d7da4ec5 100644
--- a/accel/tcg/trace-events
+++ b/accel/tcg/trace-events
@@ -11,6 +11,8 @@ memory_notdirty_write_access(uint64_t vaddr, uint64_t ram_addr, unsigned size) "
 memory_notdirty_set_dirty(uint64_t vaddr) "0x%" PRIx64
 tlb_set_page(uint64_t start, uint64_t last, int lps, uint64_t page, int prot) "[%016" PRIx64 ":%016" PRIx64 "]/%d -> %016" PRIx64 " prot %x"
 tlb_set_entry(uint64_t page, uint64_t r, uint64_t w, uint64_t x, uint64_t a) "[%016" PRIx64 "] -> r:%016" PRIx64 " w:%016" PRIx64 " x:%016" PRIx64 " a:%016" PRIx64
+tlb_reset_dirty(uintptr_t host, uintptr_t length) "host:0x%016" PRIxPTR " len:0x%" PRIxPTR
+tlb_reset_dirty_entry(uintptr_t host, uint64_t aa) "host:0x%016" PRIxPTR " va:0x%016" PRIx64
 
 # translate-all.c
 translate_block(void *tb, uintptr_t pc, const void *tb_code) "tb:%p, pc:0x%"PRIxPTR", tb_code:%p"
-- 
2.53.0


