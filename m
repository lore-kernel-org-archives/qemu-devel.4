Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4009B606A683
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:33:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nxo1PmDB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvUC-0002RU-GW; Sat, 02 Jan 2027 04:33:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvU6-0002Qb-BS
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:10 -0500
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvU3-0008W1-7S
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:09 -0500
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-38af265f23cso20633844eec.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:33:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882385; x=1799487185;
 darn=nongnu.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=+ki4FtGZ/MYPVWcWLwKIVq0XenJhX8agTgvaL7YQKzI=;
 b=nxo1PmDBD6geABUTPMrZ4epjwuDFbmqkBy9zpvbpw0/NgFSFOSXEzE9IBkPalQETbB
 zb9TkimF9YoURzf95UqPwvgzd7EWulhRwTFiKbVhha335ZlnDdIhNIJLH0UqnlJDXQ1r
 GoHNJOh8i1psgzveipsQbTPqBTQ4ik+SIo+SbCByc/F5OAkcgVQ0lVwPdn7ig9dD2666
 9BEW1/zqkHIUw70E1+XCZrPnPQaHMpeWOv+o+M0U73a91orz/Rsa+fpU9GradVMAykPG
 PVur2liNstQcW8XnTC9zw76Owy51tZ1EJ9/JJEqImgT8IqCybJVQlRr3COqjZ3C1Y6IK
 QdVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882385; x=1799487185;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=+ki4FtGZ/MYPVWcWLwKIVq0XenJhX8agTgvaL7YQKzI=;
 b=aRhX1zeEl8NGrULnbLzvTiJJE7wkfEsK5silwI2/xjao5N+eRhimFuDwTdxDzZznXE
 F572Eg+Dg8SRxryFDXELItuYC2EVinDtQ0pJRExWJVF4cOViONyhBm/OPiJkebvOlWZq
 ksbN9Kh5H9wl7Zlj35Pf0cuCjYypVdQF9UMoBz5cYqyVlWlMxjJ/Yrypvl+OrIfKYuEF
 pZBVjEEccTMXsm10TiLmTGE5bV1ycmyWjBm7inE1zZ34v5oQ33DXXGbzKly3hxi2A0qM
 rzdw7jzr42BRJ8OlQN70cGhMQlNRslSDS2IEq3tHLH5hy3I7nMuKQ7fWUwXgp96szXDP
 clbQ==
X-Gm-Message-State: AB4q+uH/3X3mPUt55eT3taOhSQKLK8U3GIsnVGs0+nAPvQAGy6U8mBHC
 sCyTnInNxixbziotbVeefLu3UxVZ1+brrx42upl2QabfeaTNFvyj988R78EXCk9tOEiYrVFPAMK
 tFpVq/Ts=
X-Gm-Gg: AZFdTZda8FFq+yd4iiEisfy/iaL8zXQJYuII6ncCC6i5arOQsk4n955X5/6eKxC5zft
 XCMtNwq+LQowVqEwRjnAtRU9klgjWHlSeAhE+AxJVOnIZTVQsKCjXdg6WnGUrq+9qIwxCddsYMT
 9KUWNXcX2VGuh5eWasYqPATsRXCYkmJCHDIcVXsAWcrpzJDRKm//lVrvBuuJDFXyP5SCYX4szpQ
 iD8oy4H3a+72XeJcm1FmpiaPWOO0RoZGI0bJFXWg8G8B9XTZ/Ag8xG51ysQQLSEP4VOtu/87nY4
 EiHWb9+1sXgTO3A9DXJwVD3ilrYm5aPsvK6doRxw8XMfII1abH3vCuSfI+jje+M4v1qskYkJ6MQ
 N18n+LYeVtR2ODDWeUbZqZIfpg03Up+0wBbBp7l9C7mgWtl5wWD4+JlxfuGuWKJKY4/HDb2Jwec
 JZHWe1qOdD/dslxppxW3WA9Sx4iJ/djD6vuC8lKXvYL7F9spnfvJ9lebvwMnbLpIvV2oliFfwea
 Mbi2o2RUhUWYV2eUh93VBXpL9YOxatVRxEMpJcOKcpOrr0TpwTmTHttvaRgEfB3SyiNT54a5w2b
 L28KVcDapp6ZZFORLaKAcWWXS1VSShrjXzrfWcAdGbje0tCk2cK8d8s=
X-Received: by 2002:a05:701a:cb8d:10b0:1c4:2ae0:8ee8 with SMTP id
 a92af1059eb24-1c9b94df814mr33537460c88.26.1798882384851; 
 Sat, 02 Jan 2027 01:33:04 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.33.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:33:04 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 00/88] accel/tcg: Convert victim tlb to IntervalTree
Date: Sat,  2 Jan 2027 20:31:31 +1100
Message-ID: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Richard Henderson <richard.henderson@linaro.org>

This is the first part of a plan with multiple goals:
  
  - Fewer guest page table walks
  - Better support for large pages
  - Softmmu for user-only
  
Here, the first two: each active cached tlb page is linked into
an interval tree, not limited to the 8 entry victim tlb and allow
the target tlb_fill_align hook to return arbitrary regions.

Changes for v4 are too many to mention, but the major new feature
is proper support for large pages and arbitrary MPU regions.
Convert target/arm as an example of both.

I've run two of Pierrick's benchmarks from v3:

Benchmark 1: ./run.sh ~/qemu/bld-pub/qemu-system-aarch64
  Time (mean ± σ):     10.549 s ±  0.309 s    [User: 10.143 s, System: 0.169 s]
  Range (min … max):   10.065 s … 10.831 s    10 runs
 
Benchmark 2: ./run.sh ~/qemu/bld-r/qemu-system-aarch64
  Time (mean ± σ):     10.620 s ±  0.050 s    [User: 10.235 s, System: 0.165 s]
  Range (min … max):   10.518 s … 10.685 s    10 runs
 
Summary
  ./run.sh ~/qemu/bld-pub/qemu-system-aarch64 ran
    1.01 ± 0.03 times faster than ./run.sh ~/qemu/bld-r/qemu-system-aarch64

Benchmark 1: ./run.sh ~/qemu/bld-pub/qemu-system-x86_64
  Time (mean ± σ):      6.312 s ±  0.258 s    [User: 5.897 s, System: 0.128 s]
  Range (min … max):    5.972 s …  6.678 s    10 runs
 
Benchmark 2: ./run.sh ~/qemu/bld-r/qemu-system-x86_64
  Time (mean ± σ):      7.071 s ±  0.086 s    [User: 6.769 s, System: 0.121 s]
  Range (min … max):    6.954 s …  7.255 s    10 runs
 
Summary
  ./run.sh ~/qemu/bld-pub/qemu-system-x86_64 ran
    1.12 ± 0.05 times faster than ./run.sh ~/qemu/bld-r/qemu-system-x86_64

That's a 12% hit for x86_64 and a 1% hit for aarch64.
Both better and worse that Pierrick's 8% and 5% respectively.
I hope the 8% vs 12% thing is my hardware vs his.
I hope the 5% vs 1% thing is the use of large pages.  :-)


r~


Murat Seker (1):
  accel/tcg: Skip clean MMU modes when resetting TLB dirty flags

Richard Henderson (87):
  accel/tcg: Skip clean MMU modes when setting TLB dirty flags
  accel/tcg: Skip clean MMU modes when flushing tlb entries
  util/interval-tree: Introduce interval_tree_free_nodes
  accel/tcg: Fix flags usage in mmu_lookup1, atomic_mmu_lookup
  accel/tcg: Move slow_flags to CPUTLBEntry
  accel/tcg: Introduce EMPTY_FASTTLB
  accel/tcg: Split out tlbfast_{index,entry}
  accel/tcg: Introduce tlb_lookup
  accel/tcg: Partially unify MMULookupPageData and TLBLookupOutput
  system/memory: Export flatview_lookup to memory-internal.h
  accel/tcg: Rewrite address_space_translate_for_tcg
  accel/tcg: Pass TLBLookupOutput to do_ld*_mmio_beN
  accel/tcg: Pass TLBLookupOutput to do_st*_mmio_leN
  accel/tcg: Adjust io_prepare api
  accel/tcg: Add mr and xlat to TLBLookupOutput
  accel/tcg: Add IntervalTreeRoot to CPUTLBDesc
  accel/tcg: Populate IntervalTree in tlb_set_page_full
  accel/tcg: Rework tlbdesc_flush_vtlb_page_mask_locked
  accel/tcg: Implement tlb_flush_page* with tlb_flush_range*
  accel/tcg: Pass start/last/mask to tlb_flush_range_locked
  accel/tcg: Split out tlbfast_mmu_flush_locked
  accel/tcg: Merge tlb_flush_range_locked into the only caller
  accel/tcg: Use identity mask flushing with target_long_bits
  accel/tcg: Use the interval tree for tlb flushing
  accel/tcg: Drop CPUTLBDesc.large_page_{addr,mask}
  accel/tcg: Move CPUTLBEntry fill to tlb_lookup
  accel/tcg: Link CPUTLBEntryFull to CPUTLBEntry
  accel/tcg: Simplify tlb_mmu_resize_locked
  accel/tcg: Drop return value from mmu_lookup1
  accel/tcg: Use interval tree in tlb_lookup
  accel/tcg: Remove the victim tlb
  accel/tcg: Remove tlb_n_used_entries_inc
  include/exec/tlb-common: Move CPUTLBEntryFull from hw/core/cpu.h
  accel/tcg: Introduce phys_addr_from_full
  target/arm: Use phys_addr_from_full
  target/mips: Use phys_addr_from_full
  target/sparc: Use phys_addr_from_full
  accel/tcg: Add mr + xlat_offset to CPUTLBEntry
  accel/tcg: Move watchpoint/notdirty handling to probe_access_internal
  accel/tcg: Pass xlat_offset to notdirty_write
  accel/tcg: Add tracepoint for tlb_set_page_full
  accel/tcg: Add tracepoint for tlb entry install
  accel/tcg: Add tracepoints for tlb_reset_dirty
  accel/tcg: Add tracepoint for tlb_set_dirty
  system: Merge tlb_reset_dirty_range_all into caller
  accel/tcg: Drop addr argument to tlb_set_page_full
  accel/tcg: Allow arbtrary bounds in CPUTLBEntryFull
  target/alpha: Convert to TCGCPUOps.tlb_fill_align
  target/avr: Convert to TCGCPUOps.tlb_fill_align
  target/hexagon: Convert to TCGCPUOps.tlb_fill_align
  target/i386: Convert to TCGCPUOps.tlb_fill_align
  target/loongarch: Convert to TCGCPUOps.tlb_fill_align
  target/m68k: Convert to TCGCPUOps.tlb_fill_align
  target/m68k: Do not call tlb_set_page in helper_ptest
  target/microblaze: Convert to TCGCPUOps.tlb_fill_align
  target/mips: Convert to TCGCPUOps.tlb_fill_align
  target/openrisc: Convert to TCGCPUOps.tlb_fill_align
  target/ppc: Convert to TCGCPUOps.tlb_fill_align
  target/riscv: Convert to TCGCPUOps.tlb_fill_align
  target/rx: Convert to TCGCPUOps.tlb_fill_align
  target/s390x: Convert to TCGCPUOps.tlb_fill_align
  target/sh4: Convert to TCGCPUOps.tlb_fill_align
  target/sparc: Convert to TCGCPUOps.tlb_fill_align
  target/tricore: Drop stub get_physical_address
  target/tricore: Convert to TCGCPUOps.tlb_fill_align
  target/xtensa: Convert to TCGCPUOps.tlb_fill_align
  accel/tcg: Drop TCGCPUOps.tlb_fill
  accel/tcg: Unexport tlb_set_page*
  accel/tcg: Merge tlb_fill_align into callers
  accel/tcg: Merge tlb_set_page_full into tlb_lookup
  accel/tcg: Ensure the tlb lookup result matches the address
  accel/tcg: Grab the tlb_lock once in tlb_lookup
  tests/tcg/aarch64/system: Use volatile in gpc-test.c
  target/arm: Fix GPT_NonSecureOnly test
  target/arm: Flush tlb in gpccr_write
  target/arm: Tidy gpcbw_write
  target/arm: Return lg2 page size from arm_granule_protection_check
  target/arm: Limit get_phys_addr result to GPC region
  target/arm: Provide full space from get_phys_addr_disabled
  target/arm: Provide exact page bounds from get_phys_addr_lpae
  target/arm: Provide exact page bounds from get_phys_addr_v5
  target/arm: Provide exact page bounds from get_phys_addr_v6
  target/arm: Provide exact page bounds from get_phys_addr_twostage
  target/arm: Provide exact region bounds from get_phys_addr_pmsav5
  target/arm: Provide exact region bounds from
    get_phys_addr_pmsav7_default
  target/arm: Provide exact region bounds from get_phys_addr_pmsav7
  target/arm: Provide exact region bounds from pmsav8_mpu_lookup

 include/accel/tcg/cpu-ops.h          |   24 +-
 include/accel/tcg/iommu.h            |   12 +-
 include/exec/cputlb.h                |   60 -
 include/exec/tlb-common.h            |  111 +-
 include/hw/core/cpu.h                |   85 +-
 include/qemu/interval-tree.h         |   11 +
 system/memory-internal.h             |   23 +
 target/alpha/cpu.h                   |    6 +-
 target/arm/cpu.h                     |   12 +-
 target/avr/cpu.h                     |    6 +-
 target/i386/tcg/helper-tcg.h         |    6 +-
 target/loongarch/tcg/tcg_loongarch.h |    7 +-
 target/m68k/cpu.h                    |    6 +-
 target/microblaze/cpu.h              |    7 +-
 target/mips/tcg/tcg-internal.h       |    6 +-
 target/or1k/cpu.h                    |    7 +-
 target/ppc/internal.h                |    7 +-
 target/riscv/cpu.h                   |    7 +-
 target/s390x/s390x-internal.h        |    7 +-
 target/sh4/cpu.h                     |    7 +-
 target/sparc/cpu.h                   |    7 +-
 target/tricore/cpu.h                 |    7 +-
 target/xtensa/cpu.h                  |    7 +-
 accel/tcg/cputlb.c                   | 1801 +++++++++++---------------
 common-user/selfmap.c                |   13 +-
 system/memory.c                      |   25 +-
 system/physmem.c                     |  135 +-
 target/alpha/cpu.c                   |    2 +-
 target/alpha/helper.c                |  154 ++-
 target/arm/helper.c                  |    6 +-
 target/arm/ptw.c                     |  709 +++++-----
 target/arm/tcg/cpregs-at.c           |    7 +-
 target/arm/tcg/m_helper.c            |   12 +-
 target/arm/tcg/mte_helper.c          |    2 +-
 target/avr/cpu.c                     |    2 +-
 target/avr/helper.c                  |   46 +-
 target/hexagon/cpu.c                 |   54 +-
 target/hppa/mem_helper.c             |   19 +-
 target/i386/tcg/system/excp_helper.c |   31 +-
 target/i386/tcg/tcg-cpu.c            |    2 +-
 target/loongarch/tcg/tcg_cpu.c       |    2 +-
 target/loongarch/tcg/tlb_helper.c    |   20 +-
 target/m68k/cpu.c                    |    2 +-
 target/m68k/helper.c                 |   48 +-
 target/microblaze/cpu.c              |    2 +-
 target/microblaze/helper.c           |   36 +-
 target/mips/cpu.c                    |    2 +-
 target/mips/tcg/ldst_helper.c        |    2 +-
 target/mips/tcg/system/tlb_helper.c  |   32 +-
 target/or1k/cpu.c                    |    2 +-
 target/or1k/mmu.c                    |   50 +-
 target/ppc/cpu_init.c                |    2 +-
 target/ppc/mmu_helper.c              |   25 +-
 target/riscv/tcg/cpu_helper.c        |   26 +-
 target/riscv/tcg/tcg-cpu.c           |    2 +-
 target/rx/cpu.c                      |   24 +-
 target/s390x/cpu.c                   |    4 +-
 target/s390x/tcg/excp_helper.c       |   27 +-
 target/sh4/cpu.c                     |    2 +-
 target/sh4/helper.c                  |   28 +-
 target/sparc/cpu.c                   |    2 +-
 target/sparc/mmu_helper.c            |   56 +-
 target/tricore/cpu.c                 |    2 +-
 target/tricore/helper.c              |   86 +-
 target/xtensa/cpu.c                  |    2 +-
 target/xtensa/helper.c               |   32 +-
 tests/tcg/aarch64/system/gpc-test.c  |    6 +-
 util/interval-tree.c                 |   20 +
 accel/tcg/trace-events               |    5 +
 tests/tcg/aarch64/system/meson.build |    2 +-
 70 files changed, 2040 insertions(+), 1969 deletions(-)

-- 
2.53.0


