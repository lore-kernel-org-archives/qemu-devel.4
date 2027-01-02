Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD9B606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WaCFu6kk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvV5-0003W4-OP; Sat, 02 Jan 2027 04:34:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvV2-0003Kk-9w
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:34:08 -0500
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUz-0007HL-UG
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:34:07 -0500
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-33fb4680717so552637eec.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:34:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882444; x=1799487244;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=x/L6fM/eUghR7uOC9eCXpJ4k9zxI15N3HTrdTB830UI=;
 b=WaCFu6kk6i3uvp0LmYJfv+KNwouPsXEIawy8vxoGI+tddfx53Jabkmcx/IoRQuoR6j
 WRqtnen6IUNInNRLJ57luna9XMiSCL+D30aahcRdjmXsn3KCjGWdgiePNaE3iKPSpB4/
 I0764EM/sDaNa3HNPNvft6lgvdADzykuMmlFsQXvCbo+qgvm7RWESXEgb3rBL2VSCi17
 aNGlbRiswq+lRWn14WbR54MCXx2e+vMHOcKJlrAZOn/MnqanodJxJ3KwyzVP60AAObX8
 EXlwj248vd3x/F/wbgZhIXmfdUfyFaQMqVcT/NOQrEMr+H2hUOz7UEH8Ta0LVWKiIdIW
 QVAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882444; x=1799487244;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=x/L6fM/eUghR7uOC9eCXpJ4k9zxI15N3HTrdTB830UI=;
 b=lWbaPzyKr6Bxb6lPtjLlHclvZxrUNw6iB9cH9qQU/2l9OVzeucxIe+DPw9zBKFy6Co
 GSXeGQ5JhH8NRVdH3A2ZYmt3DRK744poubQW6JUmQsM0cEgsFfol/jzCG6D808AHMHfm
 cft6oJUozn/ub9ZNVFHbYWqPX1QafZE2GK4DaTlitpAkKgeluZFO2TsiqCbaFkL/MJi5
 ssdhqMQ0alvJdcFczX/vRcsMRRK+yvFVqtvS1eUUfhlSYSCuFCwBh/RYH702aM1y7hbr
 TTshN4JudgQ0qhSLIb3ptAtlJJ/EMJDjKxM2FL9LrhrRv47kAEugXl2hCyrsJAaIaRZP
 ucqA==
X-Gm-Message-State: AB4q+uE9qW7hD+Ye9AGAzxqWXhxAi2OAjY+XUlRWNPHnqxqhMbNvyQE7
 bbGrA/Sj5MRfZj3z88+nPbEB3XIw4nhjGyD57fWQ0ogH3Np+RM98pg5j4j7I4gfu0NP+FB4ZJIq
 c23RbgSI=
X-Gm-Gg: AZFdTZecTV4RjxsypL7Wh4POmtgTKRZHNWZoft2QhZ33ESHKTAln+dxFsle7bhAGEC/
 Jf6MEqOAjLCr1yoT5yvbFT1QGxImytl8RBU4WTbTo1UU98esgLdCboJXvUH4x8fnmZLzCrvmND1
 bX9lVarMkdN/iaFJZKA4Jzvbw92dcNeq9MkoGeLmKEc63z6BunPC9vwjXspmCKMd6DXnZRiyCS3
 QOq7vALTBomMwC5P3hJpfqu+1jArf2XkOEjQRNiQg80h05fzckCLAMS7BIyiu836wTDfjE3DgI2
 p1G0jgHIS/i6jNI+XvtlUQAXU42axvZ6l9dwzofJx/w0sy2e7U4TNt+pt6wxMaG7br76UJBhUpq
 yBMKER8LCVnGfjq9dTUPKgzVgantOYH9akSrEoKl7+dvE0dXaHVzsHPFNg4HE7HGOuqYDUntM9X
 aSo1zlyW0sVQqnWIgH9cakirUxul66kV9T9lNpNQ21Z2zxQean1NLu7U9Wl3waACVQdTsE/F7XA
 Bbn8bFYpozrdyspseN7lvwGjufJOHv/3Nz6sseQ+V+B//VZdD+C7g+dcMejULYamIgm/huWTj3m
 cI6JwMnDCXlrOxvr4VzXdsXMSgNR6IS+ii5loDt+oPmInbMm4yDQQBx8jn6ozJJNdfpVtAqSW3W
 S
X-Received: by 2002:a05:7300:2149:b0:38a:d71f:103f with SMTP id
 5a478bee46e88-38b181ea93dmr57094974eec.4.1798882444098; 
 Sat, 02 Jan 2027 01:34:04 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.34.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:34:03 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 27/88] accel/tcg: Move CPUTLBEntry fill to tlb_lookup
Date: Sat,  2 Jan 2027 20:31:58 +1100
Message-ID: <20270102093259.2313570-28-richard.henderson@linaro.com>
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

Prepare for the replacement of the victim tlb by rebuilding
CPUTLBEntry from CPUTLBEntryFull during tlb_lookup instead
of creating and caching them in tlb_set_page_full.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/hw/core/cpu.h |  15 +++-
 accel/tcg/cputlb.c    | 171 ++++++++++++++++++++++++------------------
 2 files changed, 108 insertions(+), 78 deletions(-)

diff --git a/include/hw/core/cpu.h b/include/hw/core/cpu.h
index 2ec5a46a74..7da43d8fcb 100644
--- a/include/hw/core/cpu.h
+++ b/include/hw/core/cpu.h
@@ -223,6 +223,9 @@ typedef uint32_t MMUIdxMap;
  * also why we don't want to combine the two structs.
  */
 struct CPUTLBEntryFull {
+    /* @section contains physical section. */
+    MemoryRegionSection *section;
+
     /*
      * @xlat_offset: TARGET_PAGE_BITS aligned offset which must be added to
      * the virtual address to obtain:
@@ -232,8 +235,11 @@ struct CPUTLBEntryFull {
      */
     hwaddr xlat_offset;
 
-    /* @section contains physical section. */
-    MemoryRegionSection *section;
+    /*
+     * @host_offset: TARGET_PAGE_BITS aligned offset which must be added to
+     * the virtual address to obtain the host address of the target RAM.
+     */
+    uintptr_t host_offset;
 
     /*
      * @phys_addr contains the physical address in the address space
@@ -244,9 +250,12 @@ struct CPUTLBEntryFull {
     /* @attrs contains the memory transaction attributes for the page. */
     MemTxAttrs attrs;
 
-    /* @prot contains the complete protections for the page. */
+    /* @prot contains the original protections for the page. */
     uint8_t prot;
 
+    /* @xlat_prot contains the post-iommu protections for the page. */
+    uint8_t xlat_prot;
+
     /* @lg_page_size contains the log2 of the page size. */
     uint8_t lg_page_size;
 
diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 8d7cea7571..5ac4ae5370 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -880,14 +880,14 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
     CPUTLB *tlb = &cpu->neg.tlb;
     CPUTLBDesc *desc = &tlb->d[mmu_idx];
     MemoryRegionSection *section;
-    unsigned int index, read_flags, write_flags;
+    MemoryRegion *mr;
+    unsigned int index;
     uintptr_t addend;
-    CPUTLBEntry *te, tn;
+    CPUTLBEntry *te;
     hwaddr iotlb, xlat, paddr_page;
     CPUTLBEntryFull *node;
     vaddr addr_page, page_size;
-    int asidx, wp_flags, prot;
-    bool is_ram, is_romd;
+    int asidx, prot;
 
     assert_cpu_is_self_or_stopped(cpu);
 
@@ -908,56 +908,20 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
 
     /* We're asking for one TARGET_PAGE, which should always be available. */
     assert(section != NULL);
+    mr = section->mr;
 
-    read_flags = full->tlb_fill_flags;
-    if (full->lg_page_size < TARGET_PAGE_BITS) {
-        /* Repeat the MMU check and TLB fill on every access.  */
-        read_flags |= TLB_INVALID_MASK;
-    }
-
-    is_ram = memory_region_is_ram(section->mr);
-    is_romd = memory_region_is_romd(section->mr);
-
-    if (is_ram || is_romd) {
-        /* RAM and ROMD both have associated host memory. */
-        addend = (uintptr_t)memory_region_get_ram_ptr(section->mr) + xlat;
-    } else {
-        /* I/O does not; force the host address to NULL. */
-        addend = 0;
-    }
-
-    write_flags = read_flags;
-    if (is_ram) {
-        iotlb = memory_region_get_ram_addr(section->mr) + xlat;
-        assert(!(iotlb & ~TARGET_PAGE_MASK));
-        /*
-         * Computing is_clean is expensive; avoid all that unless
-         * the page is actually writable.
-         */
-        if (prot & PAGE_WRITE) {
-            if (section->readonly) {
-                write_flags |= TLB_DISCARD_WRITE;
-            } else if (physical_memory_is_clean(iotlb)) {
-                write_flags |= TLB_NOTDIRTY;
-            }
-        }
-    } else {
-        /* I/O or ROMD */
+    if (memory_region_is_ram(mr)) {
+        addend = (uintptr_t)memory_region_get_ram_ptr(mr) + xlat;
+        iotlb = memory_region_get_ram_addr(mr) + xlat;
+    } else if (memory_region_is_romd(mr)) {
+        addend = (uintptr_t)memory_region_get_ram_ptr(mr) + xlat;
+        iotlb = xlat;
+    } else {
+        /* I/O has no host memory; force the address to NULL. */
+        addend = 0;
         iotlb = xlat;
-        /*
-         * Writes to romd devices must go through MMIO to enable write.
-         * Reads to romd devices go through the ram_ptr found above,
-         * but of course reads to I/O must go through MMIO.
-         */
-        write_flags |= TLB_MMIO;
-        if (!is_romd) {
-            read_flags = write_flags;
-        }
     }
 
-    wp_flags = cpu_watchpoint_address_matches(cpu, addr_page,
-                                              TARGET_PAGE_SIZE);
-
     index = tlb_index(cpu, mmu_idx, addr_page);
     te = tlb_entry(cpu, mmu_idx, addr_page);
 
@@ -1015,7 +979,6 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
     memcpy(node, full, offsetof(CPUTLBEntryFull, itree));
     full = node;
 
-    /* refill the tlb */
     /*
      * When memory region is ram, iotlb contains a TARGET_PAGE_BITS
      * aligned ram_addr_t of the page base of the target RAM.
@@ -1029,34 +992,18 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
      * subtract here is that of the page base, and not the same as the
      * vaddr we add back in io_prepare()/get_page_addr_code().
      */
-    full->xlat_offset = iotlb - addr_page;
     full->section = section;
+    full->xlat_offset = iotlb - addr_page;
+    full->host_offset = addend - addr_page;
     full->phys_addr = paddr_page;
-
-    /* Now calculate the new entry */
-    tn.addend = addend - addr_page;
-
-    tlb_set_compare(&tn, addr_page, read_flags,
-                    MMU_INST_FETCH, prot & PAGE_EXEC);
-
-    if (wp_flags & BP_MEM_READ) {
-        read_flags |= TLB_WATCHPOINT;
-    }
-    tlb_set_compare(&tn, addr_page, read_flags,
-                    MMU_DATA_LOAD, prot & PAGE_READ);
-
-    if (prot & PAGE_WRITE_INV) {
-        write_flags |= TLB_INVALID_MASK;
-    }
-    if (wp_flags & BP_MEM_WRITE) {
-        write_flags |= TLB_WATCHPOINT;
-    }
-    tlb_set_compare(&tn, addr_page, write_flags,
-                    MMU_DATA_STORE, prot & PAGE_WRITE);
+    full->xlat_prot = prot;
 
     desc->fulltlb[index] = *full;
-    copy_tlb_helper_locked(te, &tn);
-    tlb_n_used_entries_inc(cpu, mmu_idx);
+
+    /*
+     * Finished installing the full tlb entry.  The fast tlb entry will be
+     * computed in tlb_lookup from the values recorded here.
+     */
     qemu_spin_unlock(&tlb->c.lock);
 }
 
@@ -1215,6 +1162,80 @@ static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
 
     entry = tlbfast_entry(fast, addr);
     full = &desc->fulltlb[tlbfast_index(fast, addr)];
+
+    /* Construct the fast tlb entry from the full entry. */
+    {
+        int read_flags, write_flags, wp_flags;
+        MemoryRegionSection *section = full->section;
+        MemoryRegion *mr = section->mr;
+        vaddr addr_page = addr & TARGET_PAGE_MASK;
+        int prot = full->xlat_prot;
+
+        read_flags = full->tlb_fill_flags;
+        if (full->lg_page_size < TARGET_PAGE_BITS) {
+            /* Repeat the MMU check and TLB fill on every access.  */
+            read_flags |= TLB_INVALID_MASK;
+        }
+
+        write_flags = read_flags;
+        if (memory_region_is_ram(mr)) {
+            /*
+             * Computing is_clean is expensive; avoid all that unless
+             * the page is actually writable.
+             */
+            if (prot & PAGE_WRITE) {
+                if (section->readonly) {
+                    write_flags |= TLB_DISCARD_WRITE;
+                } else {
+                    hwaddr iotlb = full->xlat_offset + addr_page;
+                    if (physical_memory_is_clean(iotlb)) {
+                        write_flags |= TLB_NOTDIRTY;
+                    }
+                }
+            }
+        } else {
+            /*
+             * Writes to romd devices must go through MMIO to enable write.
+             * Reads to romd devices go through the ram_ptr found above,
+             * but of course reads to I/O must go through MMIO.
+             */
+            write_flags |= TLB_MMIO;
+            if (!memory_region_is_romd(mr)) {
+                read_flags = write_flags;
+            }
+        }
+
+        wp_flags = cpu_watchpoint_address_matches(cpu, addr_page,
+                                                  TARGET_PAGE_SIZE);
+
+        qemu_spin_lock(&cpu->neg.tlb.c.lock);
+
+        entry->addend = full->host_offset;
+
+        tlb_set_compare(entry, addr_page, read_flags,
+                        MMU_INST_FETCH, prot & PAGE_EXEC);
+
+        if (wp_flags & BP_MEM_READ) {
+            read_flags |= TLB_WATCHPOINT;
+        }
+        tlb_set_compare(entry, addr_page, read_flags,
+                        MMU_DATA_LOAD, prot & PAGE_READ);
+
+        if (unlikely(prot & PAGE_WRITE_INV)) {
+            /* Force next access and lookup through tlb_fill_align. */
+            write_flags |= TLB_INVALID_MASK;
+            full->xlat_prot &= ~PAGE_WRITE;
+        }
+        if (wp_flags & BP_MEM_WRITE) {
+            write_flags |= TLB_WATCHPOINT;
+        }
+        tlb_set_compare(entry, addr_page, write_flags,
+                        MMU_DATA_STORE, prot & PAGE_WRITE);
+
+        tlb_n_used_entries_inc(cpu, i->mmu_idx);
+        qemu_spin_unlock(&cpu->neg.tlb.c.lock);
+    }
+
     cmp = tlb_read_idx(entry, access_type);
 
  found:
-- 
2.53.0


