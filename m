Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F282606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=l6LirhSB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvUX-0002YE-6k; Sat, 02 Jan 2027 04:33:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUV-0002Xx-R1
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:35 -0500
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUT-0002mG-RC
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:35 -0500
Received: by mail-dy1-x132d.google.com with SMTP id
 5a478bee46e88-38acbc73b74so8894173eec.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:33:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882412; x=1799487212;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IENiB7FQZId94/3XVPUgIhVVI14ZwItMhak/eIydKmM=;
 b=l6LirhSB+uXLF80HFDw/C4QC2WY3a927IrsudK2Tii4bXjmpVsVKIEQfcP9G9ppTdP
 LbHyWgsg7uNAzu8tgSgNKU6AtHbIzvDqkibuahsYiuNatuilfQseFO6PSh1OCtmwb2vz
 qiW6uONRFooP24BBTrJ6JaIFXHMDR7XRWj7YSCvbAPZE8XDPb1duPl/7ahT1lWt8ojix
 EkpJRPWuk8BI4qLFnhg2oxNSX9SCd+W+yRTj3NgM0EnUprz1UsxFwxRpWbHd240JL1Di
 PTygST00wogPbUQQ78ElTwiKSqFdRkZsLTIKQtEJkWyX5M20pOe0xQr13Lp0u3HJQ895
 QbcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882412; x=1799487212;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=IENiB7FQZId94/3XVPUgIhVVI14ZwItMhak/eIydKmM=;
 b=kJ/mc40/+G/P6UrqDfBrx6pvxjo6p+Jrfv8CwYVfSOvXSU50NncpQdd0ePe+AhL75Z
 ubrDnDHRaOj8RazoHS+8jJHqC0GQRBcPX8Y9OZ2QD5RliIEct+TB8WQJuElBTRtMrVoQ
 jSTbLz1WmHk8hpOv8XJc0RjM7UFvZqnZ/U6S/UrZg9VsgDeDpMuvZ1N8+hiZUH9syQmV
 qZRoBEzWonUvz9W1y0SnYB/hv6fiPc0B39NpZ3ISlMqDf6HTPjz9W+ZIMem/sLRzLbV2
 ezy3u0oTVkG45KdhQQkHUcSNi3hLwLiFuhymvEcFptXBe3UELW+Z2Y1/TB+jr5cKAv5J
 XMtw==
X-Gm-Message-State: AB4q+uHl5RuI3gILvUMbPPP3pcXc+oVXf6EFYig3mD5OUlEZvLu2T/8d
 bV2RINs5RatskNMG19pPlOKF46tDy+0KCnqqedSVKM4/HUiscoS87s8BHblKJfiuC9Mrp/mD08t
 URl1l3BQ=
X-Gm-Gg: AZFdTZfsnFFEGksQ3ux+fOuiAaUyzg5bEZqyNFuzZ45gdBSFzTXYty4ieJugsX25oa/
 7sn9R92X4SCn2w+SkJfC1Sqd7vMQ4fK7zRySezdY47k3ogOd7RREiqFVitF1Xpo+jhz8zmG6O6z
 W47dupoAZlLE4uq0HLtPDFjZDwSnO9RZ4aQH+qVvmmLpgDaKpWgJgRl+/T7Ya66vL+MnQITjboO
 u65/LF4H9iVDSKI/rGFPUm4gg3sEMhBYdapk/yzULzH5BNeHh6NJGIrfzVB+6sDGTh8cgxe++jG
 o5X5OCtVLpd1pHx8Kd+TCnku0ZSm57D/AkinESVUx34e35BjeD1yIMt1ZTqKNO4sSBMwY1PYGyY
 kf4eYj/oQpk/29iY+cG7s/tQF65GZczJHGDtLdL//fwXbfgaPSHF2CApOcZMir5Gz+IKOMBp7QY
 ydGsbR+TbdwT6I/+EbhsTMyOm4tSLSIcdxONvcpwXAlkwtbrZBfC5TFeKUkYv53uQbWmG0mQb+i
 +mwC2kcCuPGzrMU3FtjME7EkndiiHxfPQ9EnbzYix6gBtHoVT9rEmPpoS/impzHbzzp6yZMnTOT
 xUF4+7Uh2Fja8UWe6HaTMUW+4JYXM27VYMVDSG5MIrq4XXE+LGrIyvw=
X-Received: by 2002:a05:7300:a202:b0:38a:c2d4:6025 with SMTP id
 5a478bee46e88-38ad4a71408mr37300260eec.7.1798882411917; 
 Sat, 02 Jan 2027 01:33:31 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.33.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:33:31 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 12/88] accel/tcg: Rewrite address_space_translate_for_tcg
Date: Sat,  2 Jan 2027 20:31:43 +1100
Message-ID: <20270102093259.2313570-13-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132d;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x132d.google.com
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

Rename from address_space_translate_for_iotlb.
Pass in start/last instead of addr/len.
Pass in AddressSpace instaed of asidx.
Return NULL if start/last cannot be satisfied with
a single MemoryRegionSection.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/accel/tcg/iommu.h | 12 ++---
 accel/tcg/cputlb.c        | 20 ++++----
 system/physmem.c          | 99 ++++++++++++++++++++++++---------------
 3 files changed, 78 insertions(+), 53 deletions(-)

diff --git a/include/accel/tcg/iommu.h b/include/accel/tcg/iommu.h
index a4032a292e..96509cebd2 100644
--- a/include/accel/tcg/iommu.h
+++ b/include/accel/tcg/iommu.h
@@ -21,13 +21,11 @@
 void tcg_iommu_init_notifier_list(CPUState *cpu);
 void tcg_iommu_free_notifier_list(CPUState *cpu);
 
-MemoryRegionSection *address_space_translate_for_iotlb(CPUState *cpu,
-                                                       int asidx,
-                                                       hwaddr addr,
-                                                       hwaddr *xlat,
-                                                       hwaddr *plen,
-                                                       MemTxAttrs attrs,
-                                                       int *prot);
+MemoryRegionSection *address_space_translate_for_tcg(CPUState *cpu,
+                                                     AddressSpace *as,
+                                                     hwaddr start, hwaddr last,
+                                                     MemTxAttrs attrs,
+                                                     hwaddr *xlat, int *prot);
 
 #endif
 
diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index a669ae6487..4ad4397be8 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -1009,27 +1009,29 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
     unsigned int index, read_flags, write_flags;
     uintptr_t addend;
     CPUTLBEntry *te, tn;
-    hwaddr iotlb, xlat, sz, paddr_page;
+    hwaddr iotlb, xlat, paddr_page;
     vaddr addr_page;
     int asidx, wp_flags, prot;
     bool is_ram, is_romd;
 
     assert_cpu_is_self_or_stopped(cpu);
 
-    if (full->lg_page_size <= TARGET_PAGE_BITS) {
-        sz = TARGET_PAGE_SIZE;
-    } else {
-        sz = (hwaddr)1 << full->lg_page_size;
-        tlb_add_large_page(cpu, mmu_idx, addr, sz);
+    if (full->lg_page_size > TARGET_PAGE_BITS) {
+        tlb_add_large_page(cpu, mmu_idx, addr, (hwaddr)1 << full->lg_page_size);
     }
     addr_page = addr & TARGET_PAGE_MASK;
     paddr_page = full->phys_addr & TARGET_PAGE_MASK;
 
     prot = full->prot;
     asidx = cpu_asidx_from_attrs(cpu, full->attrs);
-    section = address_space_translate_for_iotlb(cpu, asidx, paddr_page,
-                                                &xlat, &sz, full->attrs, &prot);
-    assert(sz >= TARGET_PAGE_SIZE);
+    section = address_space_translate_for_tcg(cpu,
+                                              cpu_get_address_space(cpu, asidx),
+                                              paddr_page,
+                                              paddr_page + TARGET_PAGE_SIZE - 1,
+                                              full->attrs, &xlat, &prot);
+
+    /* We're asking for one TARGET_PAGE, which should always be available. */
+    assert(section != NULL);
 
     read_flags = full->tlb_fill_flags;
     if (full->lg_page_size < TARGET_PAGE_BITS) {
diff --git a/system/physmem.c b/system/physmem.c
index a7300bb9d9..0720ec5b17 100644
--- a/system/physmem.c
+++ b/system/physmem.c
@@ -680,71 +680,96 @@ void tcg_iommu_init_notifier_list(CPUState *cpu)
 }
 
 /* Called from RCU critical section */
-MemoryRegionSection *
-address_space_translate_for_iotlb(CPUState *cpu, int asidx, hwaddr orig_addr,
-                                  hwaddr *xlat, hwaddr *plen,
-                                  MemTxAttrs attrs, int *prot)
+MemoryRegionSection *address_space_translate_for_tcg(CPUState *cpu,
+                                                     AddressSpace *as,
+                                                     hwaddr start, hwaddr last,
+                                                     MemTxAttrs attrs,
+                                                     hwaddr *xlat, int *prot)
 {
+    AddressSpaceDispatch *d = address_space_to_dispatch(as);
+    hwaddr section_ofs, region_ofs = start;
     MemoryRegionSection *section;
-    IOMMUMemoryRegion *iommu_mr;
-    IOMMUMemoryRegionClass *imrc;
-    IOMMUTLBEntry iotlb;
-    int iommu_idx;
-    hwaddr addr = orig_addr;
-    AddressSpaceDispatch *d = address_space_to_dispatch(cpu->cpu_ases[asidx].as);
+    bool multiple_pages = (start ^ last) & TARGET_PAGE_MASK;
 
+    if (multiple_pages) {
+        /* Multiple target pages */
+        FlatView *view = address_space_to_flatview(as);
+        AddrRange range = { int128_make64(start), int128_one() };
+        FlatRange *fr = flatview_lookup(view, range);
+
+        if (!fr) {
+            /* Unassigned memory */
+            return NULL;
+        }
+
+        if (int128_le(int128_add(fr->addr.start, fr->addr.size),
+                      int128_make64(last))) {
+            /* No one mapping covers the entire request. */
+            return NULL;
+        }
+
+        /* Fall through to find the MemoryRegionSection */
+    }
+
+    /* Resolve all iommu. */
     for (;;) {
-        section = address_space_translate_internal(d, addr, &addr, plen, false);
+        section = address_space_lookup_region(d, region_ofs, false);
+        section_ofs = region_ofs - section->offset_within_address_space;
+        region_ofs = section_ofs + section->offset_within_region;
 
-        iommu_mr = memory_region_get_iommu(section->mr);
+        IOMMUMemoryRegion *iommu_mr = memory_region_get_iommu(section->mr);
         if (!iommu_mr) {
             break;
         }
+        /*
+         * TODO: Pass the entire range to imrc->translate.
+         * Until then, translation can only handle single pages.
+         */
+        if (multiple_pages) {
+            return NULL;
+        }
 
-        imrc = memory_region_get_iommu_class_nocheck(iommu_mr);
+        IOMMUMemoryRegionClass *imrc =
+            memory_region_get_iommu_class_nocheck(iommu_mr);
 
-        iommu_idx = imrc->attrs_to_index(iommu_mr, attrs);
+        int iommu_idx = imrc->attrs_to_index(iommu_mr, attrs);
         tcg_register_iommu_notifier(cpu, iommu_mr, iommu_idx);
-        /* We need all the permissions, so pass IOMMU_NONE so the IOMMU
+
+        /*
+         * We need all the permissions, so pass IOMMU_NONE so the IOMMU
          * doesn't short-cut its translation table walk.
          */
-        iotlb = imrc->translate(iommu_mr, addr, IOMMU_NONE, iommu_idx);
-        addr = ((iotlb.translated_addr & ~iotlb.addr_mask)
-                | (addr & iotlb.addr_mask));
-        /* Update the caller's prot bits to remove permissions the IOMMU
+        IOMMUTLBEntry iotlb =
+            imrc->translate(iommu_mr, region_ofs, IOMMU_NONE, iommu_idx);
+
+        region_ofs = ((iotlb.translated_addr & ~iotlb.addr_mask) |
+                      (region_ofs & iotlb.addr_mask));
+
+        /*
+         * Update the caller's prot bits to remove permissions the IOMMU
          * is giving us a failure response for. If we get down to no
          * permissions left at all we can give up now.
          */
+        int prot_mask = -1;
         if (!(iotlb.perm & IOMMU_RO)) {
-            *prot &= ~(PAGE_READ | PAGE_EXEC);
+            prot_mask &= ~(PAGE_READ | PAGE_EXEC);
         }
         if (!(iotlb.perm & IOMMU_WO)) {
-            *prot &= ~PAGE_WRITE;
+            prot_mask &= ~PAGE_WRITE;
         }
+        *prot &= prot_mask;
 
         if (!*prot) {
-            goto translate_fail;
+            /* translation failure */
+            *xlat = start;
+            return &d->map.sections[PHYS_SECTION_UNASSIGNED];
         }
 
         d = flatview_to_dispatch(address_space_to_flatview(iotlb.target_as));
     }
 
-    assert(!memory_region_is_iommu(section->mr));
-    *xlat = addr;
+    *xlat = region_ofs;
     return section;
-
-translate_fail:
-    /*
-     * We should be given a page-aligned address -- certainly
-     * tlb_set_page_with_attrs() does so.  The page offset of xlat
-     * is used to index sections[], and PHYS_SECTION_UNASSIGNED = 0.
-     * The page portion of xlat will be logged by memory_region_access_valid()
-     * when this memory access is rejected, so use the original untranslated
-     * physical address.
-     */
-    assert((orig_addr & ~TARGET_PAGE_MASK) == 0);
-    *xlat = orig_addr;
-    return &d->map.sections[PHYS_SECTION_UNASSIGNED];
 }
 
 #endif /* CONFIG_TCG */
-- 
2.53.0


