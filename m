Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65847606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:32:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=TQqDYRLk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgJdM-0000fo-K5; Wed, 23 Dec 2026 05:31:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xgJdC-0000fT-60
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:31:38 -0500
Received: from msg-2.mailo.com ([213.182.54.12] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xgJd6-00074r-Rt
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:31:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798021891; bh=J9npHgX0SbIuluPtdDPcjfVR2dD9BacPbYsLNvgvi/I=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
 MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=TQqDYRLkk5W9PI4teKZmcdyJUy3s0+8kG5jW0ReNaxmiG2SiRNPbnCFGXjO2aw9Ru
 koeL4DhMVMR5wVWpbTTltfIUbVS95xyhDdNRQ5FNrKAas2UWOBKjgYNz4Y2PvXZVfq
 v2NOW35RH3JulE9VWRvL+UkEqXkOEa2RMy+bl0aQ=
Received: by be1-8.in.mailobj.net [192.168.91.18] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Wed, 23 Dec 2026 11:31:31 +0100 (CET)
X-EA-Auth: bOVxKBR6iv9DRDc7DtIFjDhBZfEKIh/YiGkCsP9Ts4kBQjoeiScZkvilWDHZBlxjbsCftm6EHg6km+rkD0qTFeFg6w0dhEqR
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v2 00/23] accel/tcg: Widen TranslationBlock::flags to 64 bits
Date: Wed, 23 Dec 2026 11:31:07 +0100
Message-ID: <20261223103130.81198-1-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.12; envelope-from=philmd@mailo.com;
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

Since v1:
- rebased
- Widen CPUPPCState::hflags (new)

Wanting to support another MIPS ISA I realized all the target
flags are occupied. When that happen we use @cs_base as extra
jocker, but then I remembered we aren't restricted to 32-bits
anymore and can convert TranslationBlock::flags to uint64.
Hence this series. Doing so I noticed RISCV MISA handling
could be a bit simplified using full cs_base jocker card.
Notes taken while auditing uses also committed.

Based-on: <20261223102740.80448-1-philmd@mailo.com>

Philippe Mathieu-Daudé (23):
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

 include/exec/translation-block.h | 15 ++++++---
 target/arm/cpu.h                 | 17 +++++-----
 target/ppc/cpu.h                 |  2 +-
 target/riscv/cpu.h               |  8 ++---
 target/sparc/cpu.h               |  4 +--
 target/alpha/cpu.c               |  2 +-
 target/alpha/translate.c         |  2 +-
 target/arm/tcg/hflags.c          |  4 +--
 target/avr/cpu.c                 |  2 +-
 target/avr/translate.c           |  2 +-
 target/hexagon/cpu.c             | 16 ++++-----
 target/hexagon/translate.c       | 16 ++++-----
 target/hppa/cpu.c                |  2 +-
 target/hppa/translate.c          |  2 +-
 target/i386/tcg/tcg-cpu.c        |  3 +-
 target/i386/tcg/translate.c      |  4 +--
 target/loongarch/tcg/tcg_cpu.c   |  2 +-
 target/m68k/cpu.c                |  2 +-
 target/microblaze/translate.c    |  6 ++--
 target/mips/cpu.c                |  2 +-
 target/mips/tcg/translate.c      |  2 +-
 target/or1k/translate.c          |  2 +-
 target/ppc/cpu_init.c            |  2 +-
 target/ppc/helper_regs.c         | 19 ++++++-----
 target/ppc/translate.c           |  2 +-
 target/riscv/tcg/tcg-cpu.c       | 58 +++++++++++++++-----------------
 target/riscv/tcg/translate.c     | 49 +++++++++++++--------------
 target/rx/cpu.c                  |  6 ++--
 target/rx/translate.c            | 16 ++++-----
 target/s390x/cpu.c               |  2 +-
 target/sh4/cpu.c                 |  2 +-
 target/sh4/translate.c           |  4 +--
 target/sparc/cpu.c               |  4 +--
 target/tricore/cpu.c             |  2 +-
 target/tricore/translate.c       |  4 +--
 target/xtensa/cpu.c              |  2 +-
 target/xtensa/translate.c        |  2 +-
 37 files changed, 148 insertions(+), 143 deletions(-)

-- 
2.55.0




