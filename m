Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB976606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 20:56:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LhKTfi4J
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjjev-0007l0-1A; Fri, 01 Jan 2027 15:55:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjjen-0007iZ-Ea
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:55:25 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjjek-0000dY-Cq
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:55:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798836920;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=euWxZfPE525AeJjzF/hMQ0iJ//cg/nSxPCPhQOXb4tE=;
 b=LhKTfi4JfVaHORAtSB1cb6xUhxC6qOYmFDoa1OhP2rIW/L9TcmP/5AuCWhHY9PcpxxTRzo
 bvqJNX3yyAQ/eyexpu9UweaQiNo74GwX+AIPn4yuf3yJjRrOJ1p8Vmzrr8iCSdgSzvXQVJ
 9oY01mQP5teleQpJNh8J4Xhz9UP7w+0=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-653-ItQF2AJjPg6w50LnFMrQTg-1; Fri,
 1 Jan 2027 20:55:18 +0000
X-MC-Unique: ItQF2AJjPg6w50LnFMrQTg-1
X-Mimecast-MFC-AGG-ID: ItQF2AJjPg6w50LnFMrQTg_1798836917
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 4545B195608C
 for <qemu-devel@nongnu.org>; Fri,  1 Jan 2027 20:55:17 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 90870195608B
 for <qemu-devel@nongnu.org>; Fri,  1 Jan 2027 20:55:16 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: qemu-devel@nongnu.org
Subject: [PULL 00/29] Mostly i386 patches for 2027-01-01
Date: Fri,  1 Jan 2027 21:54:44 +0100
Message-ID: <20270101205514.2322866-1-pbonzini@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.129.124; envelope-from=pbonzini@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -5
X-Spam_score: -0.6
X-Spam_bar: /
X-Spam_report: (-0.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit a8576ec53c3204c6335270e7b71270da272bf56a:

  Merge tag 'hw-misc-20261229' of https://github.com/philmd/qemu into staging (2026-12-30 06:48:10 +1100)

are available in the Git repository at:

  https://gitlab.com/bonzini/qemu.git tags/for-upstream

for you to fetch changes up to 44082b10051836fba68a3c2cb6f14ce258ccfce7:

  i386/sev: Implement usable_phys_bits() for SEV guests (2027-01-01 21:39:47 +0100)

----------------------------------------------------------------
* docs/devel: fix the escaping in the llm-usage docs
* .skills: fix broken links from .claude/.gemini dirs
* tcg: add implementation of XXEVAL/VPTERNLOG in common code
* target/i386: Add vmx-ept-sss feature for supervisor shadow-stack control
* target/i386/cpu: Add back x-hv-synic-kvm-only property
* target/i386: Do not switch to MMX mode for CVTPI2PS/CVTPI2PD with memory operand
* target/i386: do not zero-extend BSR/BSF dest when source is zero
* target/i386: Set aliased x87 exponent bits to all 1s for MMX register writes
* target/i386/tcg: allow VEX to use b or w operand sizes for TARGET_I386
* target/i386/tcg: avoid gen_compute_eflags for CLC/CMC/STC
* target/i386/tcg: ensure cc_op_dirty is clear after assume_cc_op()
* target/i386/tcg: move operand extensions to decoding
* tests/tcg: i386: replace x86.csv with insn.json from x86-64.net
* win32: use __USE_MINGW_SETJMP_NON_SEH instead of overriding setjmp/longjmp
* hw/audio/sb16: validate restored mixer register index
* linux-user/i386: Clear the direction flag for signal handlers
* scripts: Convert make-config-poison, hxtool, qemu-version to Python
* target/i386: Allow execution of INVD and WBINVD only when CPL==0
* target/i386/tcg: flush the TLB on SMM entry and exit
* target/i386/tcg: fix EIP truncation for wrapping near branches
* drop ui/icons/Makefile
* hw/i386/microvm: Keep PCIe MMIO64 below TDX/SEV attribute bits

----------------------------------------------------------------
Alex Bennée (1):
      docs/devel: fix the escaping in the llm-usage docs

Andrey Polivoda (1):
      target/i386: Allow execution of INVD and WBINVD only when CPL==0

Daniel P. Berrangé (1):
      .skills: fix broken links from .claude/.gemini dirs

Dennis Reußwig (1):
      target/i386: Add vmx-ept-sss feature for supervisor shadow-stack control

Elizabeth Ashurov (4):
      scripts: Convert make-config-poison to Python
      scripts: Convert hxtool to Python
      scripts: Convert qemu-version to Python
      meson: Make the sh lookup conditional on user-mode builds

Paolo Bonzini (7):
      target/i386/tcg: avoid gen_compute_eflags for CLC/CMC/STC
      target/i386/tcg: allow VEX to use b or w operand sizes for TARGET_I386
      target/i386/tcg: move operand extensions to decoding
      tests/tcg: i386: replace x86.csv with insn.json from x86-64.net
      target/i386/tcg: ensure cc_op_dirty is clear after assume_cc_op()
      target/i386/cpu: Add back x-hv-synic-kvm-only property
      drop ui/icons/Makefile

Paul Galbraith (1):
      tests/tcg/i386: Add regression test for wrapping 16-bit near branches

Pierrick Bouvier (1):
      win32: use __USE_MINGW_SETJMP_NON_SEH instead of overriding setjmp/longjmp

Quintin Kong (1):
      linux-user/i386: Clear the direction flag for signal handlers

Richard Henderson (2):
      target/i386/tcg: Add DisasContext.pc_save_valid
      target/i386/tcg: fix EIP truncation for wrapping near branches

ShadowMov (1):
      target/i386/tcg: flush the TLB on SMM entry and exit

Simon Scherer (3):
      target/i386: do not zero-extend BSR/BSF dest when source is zero
      target/i386: Set aliased x87 exponent bits to all 1s for MMX register writes
      target/i386: Do not switch to MMX mode for CVTPI2PS/CVTPI2PD with memory operand

Yu Ding (4):
      hw/i386/microvm: Use guest_phys_bits for PCIe MMIO64 when non-zero
      i386/cgs: Add usable_phys_bits() and use it in microvm
      i386/tdx: Implement usable_phys_bits() for TDX guests
      i386/sev: Implement usable_phys_bits() for SEV guests

Zheng Shuhao (1):
      hw/audio/sb16: validate restored mixer register index

 docs/devel/docs.rst                        |    4 +-
 docs/devel/llm-usage.rst                   |    8 +-
 meson.build                                |   31 +-
 include/qemu/osdep.h                       |   16 +-
 include/system/os-win32.h                  |   30 -
 target/i386/confidential-guest.h           |   23 +
 target/i386/cpu.h                          |    2 +
 hw/audio/sb16.c                            |    4 +
 hw/i386/microvm.c                          |   19 +-
 linux-user/i386/signal.c                   |    4 +-
 target/i386/cpu.c                          |    8 +-
 target/i386/kvm/kvm.c                      |   15 +-
 target/i386/kvm/tdx.c                      |   12 +
 target/i386/sev.c                          |   24 +
 target/i386/tcg/system/smm_helper.c        |    8 +
 target/i386/tcg/translate.c                |   48 +-
 tests/tcg/i386/signal-df.c                 |   48 +
 target/i386/tcg/decode-new.c.inc           |   74 +-
 target/i386/tcg/emit.c.inc                 |   60 +-
 .claude/skills                             |    2 +-
 .gemini/skills                             |    2 +-
 scripts/hx-to-header.py                    |   51 +
 scripts/hxtool                             |   57 -
 scripts/make-config-poison.py              |   33 +
 scripts/make-config-poison.sh              |   19 -
 scripts/qemu-version.py                    |   36 +
 scripts/qemu-version.sh                    |   25 -
 tests/tcg/i386/README                      |    4 +-
 tests/tcg/i386/insn.json                   |    1 +
 tests/tcg/i386/meson.build                 |    1 +
 tests/tcg/i386/system/meson.build          |    3 +-
 tests/tcg/i386/system/test-branch-wrap16.S |  101 +
 tests/tcg/i386/test-avx.py                 |  152 +-
 tests/tcg/i386/test-mmx.py                 |  115 +-
 tests/tcg/i386/x86.csv                     | 4658 ----------------------------
 tests/tcg/x86_64/meson.build               |   12 +-
 ui/icons/Makefile                          |   13 -
 ui/icons/meson.build                       |    7 +-
 ui/icons/regenerate.sh                     |   20 +
 39 files changed, 623 insertions(+), 5127 deletions(-)
 create mode 100644 tests/tcg/i386/signal-df.c
 create mode 100644 scripts/hx-to-header.py
 delete mode 100755 scripts/hxtool
 create mode 100644 scripts/make-config-poison.py
 delete mode 100755 scripts/make-config-poison.sh
 create mode 100644 scripts/qemu-version.py
 delete mode 100755 scripts/qemu-version.sh
 create mode 100644 tests/tcg/i386/insn.json
 create mode 100644 tests/tcg/i386/system/test-branch-wrap16.S
 delete mode 100644 tests/tcg/i386/x86.csv
 delete mode 100644 ui/icons/Makefile
 create mode 100644 ui/icons/regenerate.sh
-- 
2.98.0


