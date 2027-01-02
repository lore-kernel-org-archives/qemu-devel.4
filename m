Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3175F606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DoyQmfuw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvZn-0000pr-Hh; Sat, 02 Jan 2027 04:39:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZQ-0008Tf-4t
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:41 -0500
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZO-0004bI-7O
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:39 -0500
Received: by mail-dy1-x1331.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso756434eec.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:38:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882717; x=1799487517;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=52snXegUJPBf+7utqxO5g+5oD1ei4tyFmYSEJwc7JDs=;
 b=DoyQmfuwEWDu6kivZ4i95YydibbyLMOxJvaCavV1a4xejdPeoZovi+6u1RIj2zPF6Z
 Ym/tIXbsONJzuCc2GQJ0uUHQMgsjhBW+j0IWroqSFSQ17N6SU6BLw+Py95uyN3pNZHxZ
 vmJ9eRdsvd/To8hw/q6BdO29c/ItVa6nbb0o4mx+Bx9bax0Lxor4jp+EKgWxqOhssQie
 Dk4UNXQvoxlbEAKYlyDk3POaS6thpsRVnKnJVq+QxrSZ1lQCUiFpGBcEAbSprbd+jRKD
 ZV7sq2JN3mCYNF3VZpWwWM4QMkMk1sCyAcl8/Vnh6tOecTE5Z6CqaXH+LDuimuUYH5jM
 zaUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882717; x=1799487517;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=52snXegUJPBf+7utqxO5g+5oD1ei4tyFmYSEJwc7JDs=;
 b=wIotWDL8Qmwq1r0DQDe5YuK+vcSSn+mO0vZzUrWSTUGfHH/MC015Hr5tRfnTZYCTO3
 oGtM5F9CujXH+UGvXZrrIA28iQDZ5dC5nBooH3GaoZRraFGmsCJTiurco7IjZX1wDK/2
 69cvjX2vq5SpiBPtSaBoGkiRzR4C+n/C+snvJOtCUy6IX9eEofg5ph3iF7v55fKDHCd/
 YEaTdsHNylMjyPb37/XwVLO4zygD6ICcloRu73i0YpSQ1yVFG81n9kUlKP6SL5ByBLgg
 Z0s/1mhhbgvjVVJGnU268cl3yaEwc615E4N2pBBZc756H4VzEDz82SnupDiEJOeYmaef
 LxHg==
X-Gm-Message-State: AB4q+uFR8Y4z6kDO3TQzqVUI32NVBi8yI5d/lx9e3KWCHxUAcbZPALsT
 hlFDMNW3ybt1cTMPbCaV5e7YJk4Owu2q+rHcawVm+OVIkCFAiigv6ffRFowYYvJ7SJegh5HO5jz
 hbqM8P2U=
X-Gm-Gg: AZFdTZfstDzAxdvaFwNBHGuJn4EDZs+y6XCW9PMCEoZMbdSQ50tgkGzG8O0aCx5PfpZ
 PM5hwi7YUhW2HyXHM4a+jU6QT/E7fqPKOxZOzVrh2X7ii5OBfkKmpabAJB9M+s3b1RLn52BcFlE
 xfnxh3Yu3GdiBx17fN4Iu58dRIJ+XTdQdrbcoXWVnbDe4jFwUU+UzIC09HSEa9FeM2WM4ftpIrg
 /HMBJpKDfU1FMpl09edNBVEYY0Nersf/MiRl7pW0K1KY3lFrQopUKb/89TTOjY+S5EY0pOkuM0w
 jIsFOGWML6X7QobdgmUbkJEja3+d/wLcf4KRRIJGGPNHeCDd+2PRn/SFAV0AunfZtjLcYIlGuD6
 7ayUIrMKaBDgY4dQHe7VhL+LjFYGdog8x88LWds8jYeEBH3FtTSU+xGHo+B2WSLJ3/HrJGmOKso
 6twk29/TpX/T94+1gKp6T+CK2p86KoGzomsaxvwjnZCHGQWTE7QCWJNFgUxa3PIEj8vCzpqrSJp
 /7Jl4tq3Wz5VgeZv5fMyOggiRnw/YHBFMF7XkjOARIs4iAejHul1s8NYpC+Olu2cP1mm7lro3ip
 AUynvcODmFG7Pgla9FaF2M+p2N37g2KDiRZr0AXTodbhEcKzeF7vXYE=
X-Received: by 2002:a05:693c:37ca:b0:38a:91d3:194d with SMTP id
 5a478bee46e88-38b2785a78dmr52559092eec.9.1798882716596; 
 Sat, 02 Jan 2027 01:38:36 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.38.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:38:36 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 69/88] accel/tcg: Unexport tlb_set_page*
Date: Sat,  2 Jan 2027 20:32:40 +1100
Message-ID: <20270102093259.2313570-70-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1331;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x1331.google.com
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

The new tlb_fill_align hook returns page data via structure
rather than by function call, so we can make tlb_set_page_full
be local to cputlb.c.  There are no users of tlb_set_page
or tlb_set_page_with_attrs, so those can be eliminated.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/exec/cputlb.h | 57 -------------------------------------------
 accel/tcg/cputlb.c    | 27 +-------------------
 2 files changed, 1 insertion(+), 83 deletions(-)

diff --git a/include/exec/cputlb.h b/include/exec/cputlb.h
index 3f64cc29c3..14b0cfaef3 100644
--- a/include/exec/cputlb.h
+++ b/include/exec/cputlb.h
@@ -31,63 +31,6 @@
 void tlb_reset_dirty(CPUState *cpu, uintptr_t start, uintptr_t length);
 #endif
 
-/**
- * tlb_set_page_full:
- * @cpu: CPU context
- * @mmu_idx: mmu index of the tlb to modify
- * @full: the details of the tlb entry
- *
- * Add an entry to @cpu tlb index @mmu_idx.  All of the fields of
- * @full must be filled, except for xlat_offset & section, and
- * constitute the complete description of the translated page.
- *
- * This is generally called by the target tlb_fill function after
- * having performed a successful page table walk to find the physical
- * address and attributes for the translation.
- *
- * At most one entry for a given virtual address is permitted. Only a
- * single TARGET_PAGE_SIZE region is mapped; @full->lg_page_size is only
- * used by tlb_flush_page.
- */
-void tlb_set_page_full(CPUState *cpu, int mmu_idx, CPUTLBEntryFull *full);
-
-/**
- * tlb_set_page_with_attrs:
- * @cpu: CPU to add this TLB entry for
- * @addr: virtual address of page to add entry for
- * @paddr: physical address of the page
- * @attrs: memory transaction attributes
- * @prot: access permissions (PAGE_READ/PAGE_WRITE/PAGE_EXEC bits)
- * @mmu_idx: MMU index to insert TLB entry for
- * @size: size of the page in bytes
- *
- * Add an entry to this CPU's TLB (a mapping from virtual address
- * @addr to physical address @paddr) with the specified memory
- * transaction attributes. This is generally called by the target CPU
- * specific code after it has been called through the tlb_fill()
- * entry point and performed a successful page table walk to find
- * the physical address and attributes for the virtual address
- * which provoked the TLB miss.
- *
- * At most one entry for a given virtual address is permitted. Only a
- * single TARGET_PAGE_SIZE region is mapped; the supplied @size is only
- * used by tlb_flush_page.
- */
-void tlb_set_page_with_attrs(CPUState *cpu, vaddr addr,
-                             hwaddr paddr, MemTxAttrs attrs,
-                             int prot, int mmu_idx, vaddr size);
-
-/**
- * tlb_set_page:
- *
- * This function is equivalent to calling tlb_set_page_with_attrs()
- * with an @attrs argument of MEMTXATTRS_UNSPECIFIED. It's provided
- * as a convenience for CPUs which don't use memory transaction attributes.
- */
-void tlb_set_page(CPUState *cpu, vaddr addr,
-                  hwaddr paddr, int prot,
-                  int mmu_idx, vaddr size);
-
 #if defined(CONFIG_TCG) && !defined(CONFIG_USER_ONLY)
 /**
  * tlb_flush_page:
diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 2cdf66f106..1caba6d2ca 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -764,7 +764,7 @@ static inline void tlb_set_compare(CPUTLBEntry *ent, vaddr address, int flags,
  * Add a new TLB entry.
  * At most one entry for a given virtual address is permitted.
  */
-void tlb_set_page_full(CPUState *cpu, int mmu_idx, CPUTLBEntryFull *full)
+static void tlb_set_page_full(CPUState *cpu, int mmu_idx, CPUTLBEntryFull *full)
 {
     CPUTLB *tlb = &cpu->neg.tlb;
     CPUTLBDesc *desc = &tlb->d[mmu_idx];
@@ -914,31 +914,6 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx, CPUTLBEntryFull *full)
     qemu_spin_unlock(&tlb->c.lock);
 }
 
-void tlb_set_page_with_attrs(CPUState *cpu, vaddr addr,
-                             hwaddr paddr, MemTxAttrs attrs, int prot,
-                             int mmu_idx, vaddr size)
-{
-    CPUTLBEntryFull full = {
-        .itree.start = addr,
-        .itree.last = addr,
-        .phys_addr = paddr,
-        .attrs = attrs,
-        .prot = prot,
-        .lg_page_size = ctz64(size)
-    };
-
-    assert(is_power_of_2(size));
-    tlb_set_page_full(cpu, mmu_idx, &full);
-}
-
-void tlb_set_page(CPUState *cpu, vaddr addr,
-                  hwaddr paddr, int prot,
-                  int mmu_idx, vaddr size)
-{
-    tlb_set_page_with_attrs(cpu, addr, paddr, MEMTXATTRS_UNSPECIFIED,
-                            prot, mmu_idx, size);
-}
-
 /**
  * tlb_hit_page: return true if page aligned @addr is a hit against the
  * TLB entry @tlb_addr
-- 
2.53.0


