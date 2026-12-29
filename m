Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A88CD606A330
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:54:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=taREXxge
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVld-00014e-7m; Tue, 29 Dec 2026 06:53:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVlb-00014E-CG
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:53:23 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVlZ-0001uU-FS
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:53:23 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-38abd922fc3so9640438eec.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:53:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798545200; x=1799150000; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=cBShheLt+AUeMI7aGw7xBQQsUEqPaKHLMCBV03VkRMs=;
 b=taREXxgePQ3sL7F4BwejtKHM0318uUO2JRcdOGaLmkPT6TTk70WrHJJQ5JeOlGR77I
 MMA31D1py9hK1xnyMQKv5W6Wl62AylZu+tpVYseePzDwxlRvyb9UDxUl4W71+ZPjLtFG
 gGvpnznUSGwQv6R2TpvxUpjF2AbcUeQsVOvQe3JXqqnB+0qHs4fTYJbc4jTPP6e5HlTn
 ssW+E0tRP0wfJUqYmxOsHjX5rFCzBBnOGWs0Aqgz6cC52qSOEg7IA0aTtDYMFc/Kguk5
 zdZbP7xKNQlBGc89y6ddVoKl9rgRqOJ3LnFsyo2+gDPxJOiU5VcUgvIT5GyZhG7a2MGO
 /IHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798545200; x=1799150000;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cBShheLt+AUeMI7aGw7xBQQsUEqPaKHLMCBV03VkRMs=;
 b=UNzgDKOyEIsjdkf0XaBCW2LvKouP3vCM52VybVuI1DRpBW07p1SgQUzxE8zx+SAcPc
 icPxIKQrMV+Nj3/8tHQfeR21xxYd5mwcdeVb+sH4mtJNeAX2XQc8dP5mrRQX/sD+/7ob
 aaiUkUHYH4ljDVan28xa1m4cEIfZWSw6Wqlln52k2zFOx2ob9K/8X/CHV8q9nm/j0DkD
 KfPXrGTkwboJYCCqoZA8mv1ctZ0C0HMjDK2AHHgwH2zFZGdWERHTJYWP/pnPHnSe076I
 tayWXhH57v6EFTqJULR1T2O4yWP2tgZZcYDSg0ocsWMDlyzq1xfjvxf45IU1PT590MJ+
 wXYA==
X-Gm-Message-State: AB4q+uFWa8Dqwkfn6OGR0OGvweMPaloKyGvEbDy+Bq7FTcOCXRSWj1Zo
 yjwBQefiBMGR6V+fGxGHV9BsSxnOV9gmYiNrov9QsUFWOHc1FBmL4HUosvy921RtXXioxDskBl/
 yKK87XlE=
X-Gm-Gg: AZFdTZfD8UwaiKt7LNnaXkEHQpY3J5iBtjggnBsOHy1ZG7BYVr9fGzcmiG9KGB2tjD0
 IW+penNbdClOKqtp/bYpdcX5EHE2y4xkY+9TALAGHkDLSyZJKKsX5wIVBA0CC75RiDv9XQ/Z7Ym
 q//Jn9kRPniOCOq/rIXwpE7CY3zMpe8ZFJ1iSlmOVS7ieJl5AihwbMvc4EUrE5VwrWymiR2Gfly
 uw2UIfEcTNqO4CkWla+g2g7R/8UphVEszvzMwlweoZUJxRlp7xSLUwfv/9OHo2y0ntHwEB243oz
 3k7R9rSxWgyrsOyp/jH4Yj3rxE3UdQWYmf8rLk44XlSDRo3D+S5AovY/3QQ/9mjcoaIG8St2DNQ
 2uIFlVShOgcoELvYKlcr1c8bqnsHr4EE0mfrW8d+2/VrvGbdIhMcwetCjU3npI8d7okzu5o8hcI
 32de2elf8qGodBcmY6qQgt8VZ6zumQZa4WQCJReUQYCmDwDS//XCMGp1zn4vWTigDoDiuOQ5+mD
 DI+wCKD41D/tF4ebSkFMWehxTJDhn9AVfZGKN3CeSXX58DgF3KeLhlJWCHF8Q/FMSDcRgKqJB2x
 m2YrshKGjc0D544imoyw9xI5S09WL6j+YZLIDn2Zh22Uf7NAcxVi
X-Received: by 2002:a05:7300:6c20:b0:38d:19f9:e12b with SMTP id
 5a478bee46e88-38d19f9e2bbmr25336553eec.21.1798545199302; 
 Tue, 29 Dec 2026 03:53:19 -0800 (PST)
Received: from stoup ([43.252.115.83]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d38c24c0asm35541513eec.18.2026.12.29.03.53.17
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 03:53:18 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 00/36] tcg patch queue 20261229
Date: Tue, 29 Dec 2026 22:52:36 +1100
Message-ID: <20261229115314.2458236-1-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132e;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit d8d713c81edf8f2392b8010c1802ef478d6ac118:

  Merge tag 'virtio-snd-reject-pr1' of https://gitlab.com/epilys/qemu into staging (2026-12-29 07:36:19 +1100)

are available in the Git repository at:

  https://gitlab.com/rth7680/qemu.git tags/pull-tcg-20261229

for you to fetch changes up to f4632c891957d07666845c88094e105ad35c92f7:

  accel/tcg: Use AES rounds in tb_hash_func() when the host has them (2026-12-29 19:07:24 +1100)

----------------------------------------------------------------
accel/tcg: fix counter underflow in victim TLB accounting
accel/tcg: Yield round-robin execution when another vCPU wakes
accel/tcg: Widen TranslationBlock::flags to 64 bits
accel/tcg: Use AES rounds in tb_hash_func() when the host has them
tcg: Report error instead of asserting on undersized tb-size
tcg: Introduce vector-scalar min/max operations in gvec

----------------------------------------------------------------
Alex Ivanov (1):
      accel/tcg: fix counter underflow in victim TLB accounting

Philippe Mathieu-Daudé (31):
      accel/tcg: Yield round-robin execution when another vCPU wakes
      target/arm: Widen CPUARMTBFlags::flags to 64 bits
      target/arm: Update TB flags split comment for 64-bit tb->flags
      target/alpha: Use 64-bit TB flags
      target/avr: Use 64-bit TB flags
      target/hexagon: Use 64-bit TB flags
      target/hppa: Use 64-bit TB flags
      target/i386: Use 64-bit TB flags
      target/loongarch: Use 64-bit TB flags
      target/m68k: Use 64-bit TB flags
      target/microblaze: Use 64-bit TB flags
      target/mips: Use 64-bit TB flags
      target/or1k: Use 64-bit TB flags
      target/ppc: Use 64-bit TB flags
      target/riscv: Use 64-bit TB flags
      target/riscv: Partially revert use of tb->cs_base
      target/rx: Use 64-bit TB flags
      target/s390x: Use 64-bit TB flags
      target/sh4: Use 64-bit TB flags
      target/sparc: Use 64-bit TB flags
      target/tricore: Use 64-bit TB flags
      target/xtensa: Use 64-bit TB flags
      accel/tcg: Update TranslationBlock::cs_base description
      target/ppc: Widen CPUPPCState::hflags to 64 bits
      accel/tcg: Update stale TranslationBlock::jmp_lock comment
      accel/tcg: Widen TranslationBlock::flags to 64 bits
      accel/tcg: Rename tb_hash_func() cf_mask parameter to cflags
      accel/tcg: Move the xxhash TB hash to tb-hash-func.h
      tests/bench: Add tb-hash-bench
      accel/tcg: Hash upper TB flags separately in tb_hash_func()
      accel/tcg: Use AES rounds in tb_hash_func() when the host has them

Taksh Patel (1):
      tcg: report error instead of asserting on undersized tb-size

WX Chen (3):
      tcg: move gvec min/max opcode lists to file scope
      tcg: introduce signed and unsigned vector-scalar min operations in gvec
      tcg: introduce signed and unsigned vector-scalar max operations in gvec

 accel/tcg/tb-hash-func.h         |  53 +++++++++++
 accel/tcg/tb-hash.h              |   9 +-
 accel/tcg/tcg-runtime.h          |  20 ++++
 include/accel/tcg/tb-cpu-state.h |   2 +-
 include/exec/translation-block.h |  23 +++--
 include/tcg/tcg-op-gvec-common.h |   9 ++
 target/arm/cpu.h                 |  17 ++--
 target/ppc/cpu.h                 |   2 +-
 target/riscv/cpu.h               |   8 +-
 target/sparc/cpu.h               |   4 +-
 accel/tcg/cpu-exec.c             |   2 +-
 accel/tcg/cputlb.c               |   4 +-
 accel/tcg/tcg-accel-ops.c        |   3 +
 accel/tcg/tcg-runtime-gvec.c     |  34 +++++++
 cpu-common.c                     |   3 +
 target/alpha/cpu.c               |   2 +-
 target/alpha/translate.c         |   2 +-
 target/arm/tcg/hflags.c          |   4 +-
 target/avr/cpu.c                 |   2 +-
 target/avr/translate.c           |   2 +-
 target/hexagon/cpu.c             |  16 ++--
 target/hexagon/translate.c       |  16 ++--
 target/hppa/cpu.c                |   2 +-
 target/hppa/translate.c          |   2 +-
 target/i386/tcg/tcg-cpu.c        |   3 +-
 target/i386/tcg/translate.c      |   4 +-
 target/loongarch/tcg/tcg_cpu.c   |   2 +-
 target/m68k/cpu.c                |   2 +-
 target/microblaze/translate.c    |   6 +-
 target/mips/cpu.c                |   2 +-
 target/mips/tcg/translate.c      |   2 +-
 target/or1k/translate.c          |   2 +-
 target/ppc/cpu_init.c            |   2 +-
 target/ppc/helper_regs.c         |  19 ++--
 target/ppc/translate.c           |   2 +-
 target/riscv/tcg/tcg-cpu.c       |  58 ++++++------
 target/riscv/tcg/translate.c     |  49 +++++-----
 target/rx/cpu.c                  |   6 +-
 target/rx/translate.c            |  16 ++--
 target/s390x/cpu.c               |   2 +-
 target/sh4/cpu.c                 |   2 +-
 target/sh4/translate.c           |   4 +-
 target/sparc/cpu.c               |   4 +-
 target/tricore/cpu.c             |   2 +-
 target/tricore/translate.c       |   4 +-
 target/xtensa/cpu.c              |   2 +-
 target/xtensa/translate.c        |   2 +-
 tcg/region.c                     |   8 +-
 tcg/tcg-op-gvec.c                | 192 +++++++++++++++++++++++++++++++++++----
 tests/bench/tb-hash-bench.c      | 182 +++++++++++++++++++++++++++++++++++++
 MAINTAINERS                      |   1 +
 tests/bench/meson.build          |   5 +
 52 files changed, 652 insertions(+), 174 deletions(-)
 create mode 100644 accel/tcg/tb-hash-func.h
 create mode 100644 tests/bench/tb-hash-bench.c

