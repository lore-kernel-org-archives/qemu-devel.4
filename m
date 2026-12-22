Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A57606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:02:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BHuUp6vL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxcr-0001vX-Dx; Tue, 22 Dec 2026 06:01:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxcq-0001v0-Mx
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:01:48 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxcm-00045F-Go
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:01:47 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-38d03109f4cso241975eec.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:01:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937302; x=1798542102; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=dcHES0YGSRaObx2XXQlKKnUkMkSTTX6JkvJSzABq/aU=;
 b=BHuUp6vL+ieD7/0BWlTfbSYF3OJbdiyWPHUVfTQl1c0zqyPnZmSgLMKfXsF0bNRDi9
 IOfDpnH3yDKWS1F7HkuKJ6ZldKeBCOyOke0n9H0nYSrJgPUNaIS2CCjQj7ZKNZfOTnmq
 OE3OkwhPjMHpJqnUk7dlIA1w3FteaLFsBBD/qfkVVzA61LXsXphB7kNJgwAQqUWguTB3
 tWrY2pM8GK1EnRqJYbF5GZkd8LIfaBaBhl3lKoHll6q2nLYwoLIwFq+fyeG1QMyJVIZS
 nMJNVbNjvthhUOyAuROqTKgQgbLumd7Vhhh4bXlxr/mo+9VVhBwD5ubqEaYLqP3O7PlF
 Wn6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937302; x=1798542102;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=dcHES0YGSRaObx2XXQlKKnUkMkSTTX6JkvJSzABq/aU=;
 b=0hIB387oYGYM5cPAXGH/BWVK1HLFEAMFBtG+AB2vzo2bPoqwN9dwTZie5v5cuJqX0O
 Qs0/e+KBGLwuVjxHMGF2Hz/A9ojaOC750ZzZ16W04Rnymi+9Mx7tUkH95PyyOEx2XnG8
 AWCmJwZ3oyUYqKxHlE6MGG0CaYq4X1b8TGNl7UpvaLa3O469XExKcwVNIeFpmVxP9ouP
 Lw+cTNj56LER4bLQj4PHQ8mWiOh2HZyCNu1L1mBHEHxB7q2wQyM1iJLODtGP3AYgLUUR
 d4EiHying0aeOqdPHubIPhmbzqzSFu51CHJEm4cY6f7D/ILTuA+SevubIxJzmGLbpzOf
 ivPQ==
X-Gm-Message-State: AB4q+uFfrRP61bFhegRGZwrovodj96H8cme+tUvjenax0MXPeq6NqWLZ
 gjGgg89Ui2FLaFkTE0LhRZihKmKhJ+s03zvegG+cxsog/BzzQl6c4L1pTThFvBYL8K2b/ywVZNw
 DnO3nysc=
X-Gm-Gg: AZFdTZemFySFlmY17bClE2HXhIlT1EVhZ4JnlmKMmnYvXDZvY0dTF0PtPffTecNrwqm
 5gf3oVRjNn4IUiOO37FT5MAmxk7gNd4Ou+G7TaMVqEWbLSB/+MKQu3MAXzHLaeKq1e2x1TRTukd
 yxUTPmsrke13Ek4psVUQMQmPrRPqo9064uNotoP1zkC0DjR4+10710hkw30Q5FbRa09VtbrtRss
 hijlekbs1ogYWD52/4DdaGXZo2lUlta/tRYjb+7j2+MMkfPA5n+N+HSgQGMRaaWaw5SKlCKquiR
 yFLJNijCRezH6bgZXn10IwAFPRLy9y3T4cRDvx1O+jLjqSKXvE+fZY6HEbH7xk/uC5LmrtyzjqK
 acDPJHz7m47cAqojkXrxr9LcrLA7FEqbjvPqm8hA73FzaU2CKGpow0RtSDg2VfgPI6pkanfxsIp
 UzEXRZIDjY+s5K6Gqj1OdX3Lz2nuBwbw/hNDoODnI+Vlc89MMpdPYNFDPJUugyna3xomTsmaGER
 s0APdaNrofpiTyRx8+y2ZFCUMSA1oOQNpJFQ+R+m4KvY6nJtzfR2U30kqUOAcdPlOuskMTPsqnD
 H/Db9IgLGiSmSMWvSxkmo2dEAqMrjhodmZ8Ppy2ldbSOE/y2lALDHXHD
X-Received: by 2002:a05:7301:6589:b0:38a:cc6b:bba4 with SMTP id
 5a478bee46e88-38b277e5eeemr2438934eec.26.1797937302230; 
 Tue, 22 Dec 2026 03:01:42 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.01.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:01:41 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 00/52] accel/tcg: Use IntervalTree for breakpoints and
 watchpoints
Date: Tue, 22 Dec 2026 22:00:43 +1100
Message-ID: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1332;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1332.google.com
X-Spam_score_int: 4
X-Spam_score: 0.4
X-Spam_bar: /
X-Spam_report: (0.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 SUSPICIOUS_RECIPS=2.51 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

v3 was back in July, just before 11.1, and then I forgot about it.
Oops.

Changes for v4:
  - Rebased for 12.0 mainline
  - Fixed several issues, mostly with user-only referencing
    system-only data.  Fixed by hiding a few more functions
    behind ifdefs.
  - Fixed some xtensa regressions.


r~


Philippe Mathieu-Daudé (1):
  cpu: Define BreakpointFlags type

Richard Henderson (51):
  exec/breakpoint: Move BP declarations from hw/core/cpu.h
  exec/breakpoint: Merge watchpoint.h
  qemu/typedefs: Declare CPUBreakpoint and CPUWatchpoint globally
  hw/core/cpu: Remove exec/breakpoint.h include
  accel/tcg: Restrict cpu_handle_debug_exception to system mode
  exec/breakpoint: Add CPUBreakpoint.id
  exec/watchpoint: Add CPUWatchpoint.id
  accel/tcg: Pass CPUBreakpoint to debug_check_breakpoint
  target/arm: Split is_wp out of bp_wp_matches
  target/arm: Use bp argument in arm_debug_check_breakpoint
  target/arm: Use wp argument in arm_debug_check_watchpoint
  target/riscv: Use bp argument in riscv_cpu_debug_check_breakpoint
  target/riscv: Use bp argument in riscv_cpu_debug_check_watchpoint
  target/xtensa: Use bp argument in xtensa_debug_check_breakpoint
  cpu: Use interval-tree for CPUBreakpoint
  target/arm: Make check_watchpoint_in_range static
  gdbstub: Report actual watchpoint trigger address
  cpu: Use interval-tree for CPUWatchpoint
  exec/breakpoint: Return the new bp from cpu_breakpoint_insert
  system: Remove cpu_watchpoint_insert error return path
  exec/breakpoint: Return the new wp from cpu_watchpoint_insert
  system: Validate flags in cpu_watchpoint_insert
  cpu-common: Validate flags in cpu_breakpoint_insert
  exec/breakpoint: Add CPUWatchpoint.hitlast
  exec/breakpoint: Merge CPUBreakpoint and CPUWatchpoint
  accel/tcg: Pass watchpoint hit to debug_excp_handler
  accel/tcg: Pass breakpoint hit to debug_excp_handler
  target/arm: Use CPUBreakpoint arg in arm_debug_excp_handler
  target/i386: Improve debug_check_{break,watch}point
  target/i386: Use CPUBreakpoint arg in breakpoint_handler
  target/ppc: Use CPUBreakpoint arg in breakpoint_handler
  target/ppc: Simplify ppc_cpu_debug_check_breakpoint
  target/ppc: Simplify ppc_cpu_debug_check_watchpoint
  target/s390x: Use CPUBreakpoint arg in breakpoint_handler
  target/riscv: Move debug_mode check to trigger_common_match
  target/riscv: Simplify riscv_cpu_debug_excp_handler
  target/riscv: Set badaddr in riscv_cpu_debug_excp_handler
  target/riscv: Merge riscv_cpu_debug_check_{break,watch}point
  target/xtensa: Restrict xtensa_breakpoint_handler to system mode
  target/xtensa: Rename xtensa_breakpoint_handler
  target/xtensa: Implement debug_check_watchpoint
  target/xtensa: Simplify xtensa_cpu_debug_excp_handler
  accel/tcg: Merge CPUState.{break,watch}point_hit
  target/arm: Simplify v6 watchpoints
  accel/tcg: Remove TCGCPUOps.adjust_watchpoint_address
  accel/tcg: Move ALL_MMUIDX_BITS to hw/core/cpu.h
  accel/tcg: Drop stale assert for vaddr
  accel/tcg: Use start/last in tlb_flush_range_locked
  accel/tcg: Change tlb_flush_range_* to use start/last
  system: Use tlb_flush_range_by_mmuidx in cpu_watchpoint_insert
  accel/tcg: Change cpu_watchpoint_insert to use start/last

 include/accel/tcg/cpu-ops.h         |  17 +-
 include/exec/breakpoint.h           |  36 ++--
 include/exec/cputlb.h               |  22 +--
 include/exec/watchpoint.h           |  18 --
 include/hw/core/cpu.h               |  23 +--
 include/qemu/typedefs.h             |   1 +
 target/arm/cpu.h                    |   4 +-
 target/arm/internals.h              |  18 +-
 target/i386/cpu.h                   |   4 +-
 target/i386/tcg/helper-tcg.h        |   5 +-
 target/ppc/cpu.h                    |   4 +-
 target/ppc/internal.h               |   6 +-
 target/riscv/cpu.h                  |   4 +-
 target/riscv/tcg/debug.h            |   5 +-
 target/s390x/tcg/tcg_s390x.h        |   2 +-
 target/xtensa/cpu.h                 |   9 +-
 accel/tcg/cpu-exec.c                |  84 +++++----
 accel/tcg/cputlb.c                  | 116 ++++++------
 accel/tcg/tcg-accel-ops.c           |  37 ++--
 accel/tcg/user-exec-stub.c          |  19 +-
 accel/tcg/watchpoint.c              | 170 +++++++++---------
 accel/whpx/whpx-common.c            |   9 +-
 cpu-common.c                        |  68 +++----
 gdbstub/system.c                    |  48 ++---
 gdbstub/user.c                      |   9 +-
 hw/core/cpu-common.c                |   2 -
 linux-user/main.c                   |  14 +-
 system/watchpoint.c                 |  81 ++++-----
 target/arm/cpu.c                    |   1 -
 target/arm/debug_helper.c           |  14 +-
 target/arm/hvf/hvf.c                |   6 +-
 target/arm/hyp_gdbstub.c            |   7 +-
 target/arm/kvm.c                    |   5 +-
 target/arm/tcg/cpu-v7m.c            |   1 -
 target/arm/tcg/debug.c              | 263 +++++++++++++---------------
 target/arm/tcg/mte_helper.c         |   3 +-
 target/arm/tcg/tlb-insns.c          |  23 +--
 target/hppa/mem_helper.c            |   3 +-
 target/i386/cpu.c                   |   2 +-
 target/i386/kvm/kvm.c               |  11 +-
 target/i386/machine.c               |   2 +-
 target/i386/tcg/bpt_helper.c        |   3 +-
 target/i386/tcg/system/bpt_helper.c | 102 +++++------
 target/i386/tcg/tcg-cpu.c           |  12 +-
 target/i386/whpx/whpx-all.c         |  15 +-
 target/loongarch/tcg/tlb_helper.c   |   5 +-
 target/ppc/cpu.c                    |   9 +-
 target/ppc/cpu_init.c               |   2 +-
 target/ppc/kvm.c                    |  14 +-
 target/ppc/mmu_helper.c             |   4 +-
 target/ppc/tcg-excp_helper.c        |  85 ++++-----
 target/riscv/tcg/cpu_helper.c       |   6 +-
 target/riscv/tcg/debug.c            | 169 +++---------------
 target/riscv/tcg/tcg-cpu.c          |   4 +-
 target/s390x/helper.c               |   1 -
 target/s390x/kvm/kvm.c              |   7 +-
 target/s390x/tcg/debug.c            |  29 +--
 target/xtensa/cpu.c                 |   3 +-
 target/xtensa/dbg_helper.c          |  44 ++---
 target/xtensa/helper.c              |  46 ++---
 60 files changed, 775 insertions(+), 961 deletions(-)
 delete mode 100644 include/exec/watchpoint.h

-- 
2.53.0


