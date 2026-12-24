Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB6F606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:25:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=kZbGEHhM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xglcm-0003zx-G2; Thu, 24 Dec 2026 11:25:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xglck-0003zm-Pv
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 11:25:02 -0500
Received: from msg-3.mailo.com ([213.182.54.8] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xglci-00041V-1p
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 11:25:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798129495; bh=BleP3JBKhE1xomBOTLnqmtaxNL5k3tghYXQCB5XuMvk=;
 h=X-EA-Auth:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
 Content-Type:Content-Transfer-Encoding;
 b=kZbGEHhM0038V0+ltmYiYUrn1xlmnKt3eiqkzaQb7yB7HLI82jrW9vcTMhyqD/bol
 fKBmnSA6n95tjZwdfVJPXpNasPl6nN/2uFUkA0fRvHP5cZNxEEzHXX4Lu+wJQJbDMv
 fWwTuDitlmv/gGoeMv6TKPFC7DmADOEYCm21b300=
Received: by be1-3.in.mailobj.net [192.168.91.13] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Thu, 24 Dec 2026 17:24:55 +0100 (CET)
X-EA-Auth: Pqh9oHyE1ApQ511kU2Tp/kwbt5v9/1+Nz8HfVglpb5NDSRIZc2EpSb+Zq8r0MrSUQmJxY4CU120PyFo6yPcRskThHtniH515
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Subject: [PULL 00/14] Misc target/ patches for 2026-12-24
Date: Thu, 24 Dec 2026 17:24:39 +0100
Message-ID: <20261224162454.29493-1-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.8; envelope-from=philmd@mailo.com;
 helo=mailo.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

The following changes since commit 096b0687e608d8b29fb16768af27c46bb4a44da1:

  Merge tag 'pull-riscv-to-apply-20261222' of https://github.com/alistair23/qemu into staging (2026-12-22 18:48:38 +1100)

are available in the Git repository at:

  https://github.com/philmd/qemu.git tags/target-misc-20261224

for you to fetch changes up to 86ca68c5edc46f2279f90f0315d7bfe3737b51b0:

  docs/about/emulation: pin the Lorelei release used by the dlcall example (2026-12-24 17:23:07 +0100)

----------------------------------------------------------------
Misc target patches queue

- Constification (vCPU state, Xtensa ISA tables)
- Use CLAMP() macro
- Return per-thread ID on macOS

----------------------------------------------------------------

Max Filippov (1):
  target/xtensa: constify internal pointers in xtensa-isa

Philippe Mathieu-Daudé (12):
  target/arm: Constify CPUARMState for various cpu_*() getters
  target/loongarch: Constify CPULoongArchState for various cpu_*()
    getters
  target/loongarch: Constify CPULoongArchState for various tlb_*()
    getters
  target/riscv: Constify CPURISCVState for various cpu_*() getters
  cpus: Constify @cpu in SysemuCPUOps::has_work() handler
  accel/tcg: Constify @cpu in cpu_mmu_index() and TCGCPUOps handlers
  target/xtensa: Constify ISA tables
  util/oslib-posix: Have qemu_get_thread_id return the thread id on
    macOS
  fpu: Use CLAMP() in exp_scalbn()
  linux-user/i386: Use CLAMP() in get_elf_platform()
  linux-user/aarch64: Use CLAMP() in gcs_new_stack()
  tests/functional: Remove shebang from qemu_test/ports.py

Ziyang Zhang (1):
  docs/about/emulation: pin the Lorelei release used by the dlcall
    example

 docs/about/emulation.rst                      |    3 +-
 include/accel/tcg/cpu-mmu-index.h             |    2 +-
 include/accel/tcg/cpu-ops.h                   |    2 +-
 include/hw/core/sysemu-cpu-ops.h              |    2 +-
 include/hw/xtensa/xtensa-isa.h                |    4 +-
 linux-user/aarch64/target_prctl.h             |    2 +-
 target/alpha/cpu.h                            |    2 +-
 target/arm/cpu.h                              |   55 +-
 target/arm/internals.h                        |   69 +-
 target/i386/tcg/tcg-cpu.h                     |    2 +-
 target/loongarch/cpu-mmu.h                    |   16 +-
 target/loongarch/cpu.h                        |   12 +-
 target/loongarch/internals.h                  |    2 +-
 target/loongarch/tcg/tcg_loongarch.h          |    2 +-
 target/ppc/cpu.h                              |    2 +-
 target/riscv/cpu.h                            |   49 +-
 target/riscv/internals.h                      |    2 +-
 target/s390x/cpu.h                            |    2 +-
 target/xtensa/xtensa-isa-internal.h           |   36 +-
 fpu/softfloat.c                               |    2 +-
 linux-user/i386/elfload.c                     |    2 +-
 target/alpha/cpu.c                            |    4 +-
 target/arm/arch_dump.c                        |    4 +-
 target/arm/cpu.c                              |    6 +-
 target/arm/helper.c                           |   41 +-
 target/arm/tcg/debug.c                        |   18 +-
 target/arm/tcg/hflags.c                       |   38 +-
 target/arm/tcg/m_helper.c                     |    8 +-
 target/arm/tcg/op_helper.c                    |    2 +-
 target/avr/cpu.c                              |    5 +-
 target/hexagon/cpu.c                          |   10 +-
 target/hppa/cpu.c                             |    6 +-
 target/i386/cpu.c                             |    2 +-
 target/i386/tcg/tcg-cpu.c                     |    6 +-
 target/loongarch/cpu.c                        |    6 +-
 target/loongarch/cpu_helper.c                 |   12 +-
 target/loongarch/tcg/tcg_cpu.c                |    6 +-
 target/loongarch/tcg/tlb_helper.c             |   16 +-
 target/m68k/cpu.c                             |    4 +-
 target/microblaze/cpu.c                       |    8 +-
 target/mips/cpu.c                             |    6 +-
 target/or1k/cpu.c                             |    6 +-
 target/ppc/cpu_init.c                         |    4 +-
 target/riscv/cpu.c                            |   15 +-
 target/riscv/tcg/cpu_helper.c                 |   18 +-
 target/riscv/tcg/csr.c                        |    3 +-
 target/riscv/tcg/tcg-cpu.c                    |    2 +-
 target/rx/cpu.c                               |    4 +-
 target/s390x/cpu-system.c                     |    4 +-
 target/s390x/cpu.c                            |    2 +-
 target/sh4/cpu.c                              |    6 +-
 target/sparc/cpu.c                            |    6 +-
 target/tricore/cpu.c                          |    4 +-
 target/xtensa/cpu.c                           |    6 +-
 target/xtensa/xtensa-isa.c                    |   50 +-
 util/oslib-posix.c                            |    5 +
 .../xtensa/core-dc232b/xtensa-modules.c.inc   | 2034 ++++----
 .../xtensa/core-dc233c/xtensa-modules.c.inc   | 2066 ++++----
 target/xtensa/core-de212/xtensa-modules.c.inc | 1942 +++----
 .../core-de233_fpu/xtensa-modules.c.inc       | 2892 +++++-----
 .../xtensa/core-dsp3400/xtensa-modules.c.inc  | 4638 ++++++++---------
 target/xtensa/core-fsf/xtensa-modules.c.inc   | 1422 ++---
 target/xtensa/core-lx106/xtensa-modules.c.inc |  932 ++--
 .../xtensa-modules.c.inc                      | 1536 +++---
 .../core-test_kc705_be/xtensa-modules.c.inc   | 4616 ++++++++--------
 .../core-test_mmuhifi_c3/xtensa-modules.c.inc | 3578 ++++++-------
 target/xtensa/import_core.sh                  |    2 +
 tests/functional/qemu_test/ports.py           |    2 -
 68 files changed, 13142 insertions(+), 13131 deletions(-)

-- 
2.55.0




