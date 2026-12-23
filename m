Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A88D1606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:33:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=jLOJtkCE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgJem-0003kE-Va; Wed, 23 Dec 2026 05:33:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xgJeW-0003Wd-Nt
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:33:04 -0500
Received: from msg-2.mailo.com ([213.182.54.12] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xgJeV-0000r6-49
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:33:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798021977; bh=0vuzaAqIhJyjOcbHedDcPq+xFkb7uOZ94n5UGgRu6xg=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=jLOJtkCE8PumIapZ1pL3F53u7GSPoMuVwPIYFOD72FAaC4cctotqCYUWkkd6Ymqoa
 osPrd4R9r0iD68/VsQiqSmzSS2jYVgPLpm1hPG+tZMtmdb0K9ipPJE8KPGhJKbhEZK
 qocmzGjrfhxNb3kJokRSMuKEZqmbPt1yW07UwmaY=
Received: by be1-2.in.mailobj.net [192.168.91.12] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Wed, 23 Dec 2026 11:32:57 +0100 (CET)
X-EA-Auth: dfTG2jQYZgJQzTRWvL15SFDA48nu1mmzoxJeCNZUlBvmu9wzhnG+w13YGA2qyNQHrVk9f6qphDTbxrJUW25UG4MV2f3F1IF0
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v2 22/23] accel/tcg: Update TranslationBlock::cs_base
 description
Date: Wed, 23 Dec 2026 11:31:29 +0100
Message-ID: <20261223103130.81198-23-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261223103130.81198-1-philmd@mailo.com>
References: <20261223103130.81198-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

Describe the current TranslationBlock::cs_base users.

Commits that introduced target use of cs_base:
  arm:        a378206a205a target/arm: Move mode specific TB flags to tb->cs_base
  hppa:       c301f34e798e target/hppa: Implement IASQ
              ebd0e151149a target/hppa: Include priv level in user-only iaoq
  microblaze: d7ecb757d199 target/microblaze: Ensure imm constant is always available
  riscv:      55b490b58fbf target/riscv: Record misa_ext in TCGTBCPUState.cs_base
              1c88ab9e77bd target/riscv: Use the tb->cs_base as the extend tb flags
  s390x:      303c681a8f50 target/s390x: Implement EXECUTE via new TranslationBlock
  sh4:        4bfa602bc222 target/sh4: Handle user-space atomics
  sparc:      b453b70bd8e6 sparc fixes (first commit matching cs_base = env->npc)
  xtensa:     5d630cef4f91 target/xtensa: rework zero overhead loops implementation

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Anton Johansson <anjo@rev.ng>
---
 include/exec/translation-block.h | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/include/exec/translation-block.h b/include/exec/translation-block.h
index 491de24d71b9..8fca1bd92267 100644
--- a/include/exec/translation-block.h
+++ b/include/exec/translation-block.h
@@ -60,12 +60,19 @@ struct TranslationBlock {
     vaddr pc;
 
     /*
-     * Target-specific data associated with the TranslationBlock, e.g.:
-     * x86: the original user, the Code Segment virtual base,
-     * arm: an extension of tb->flags,
+     * cs_base: target-specific data associated with the TranslationBlock,
+     * as returned by cpu_get_tb_cpu_state() and part of the lookup key.
+     *
+     * Targets using it:
+     * x86: the Code Segment virtual base (0 in 64-bit mode),
+     * arm: an extension of tb->flags (CPUARMTBFlags::flags2),
+     * hppa: the CS_BASE_DIFF* bits and the IAOQ_B page offset,
+     * microblaze: the IMM prefix value,
+     * riscv: misa_ext (lookup key only, not read by the translator),
      * s390x: instruction data for EXECUTE,
+     * sh4: r0 (gUSA region end) when in a gUSA sequence (user-only),
      * sparc: the next pc of the instruction queue (for delay slots),
-     * riscv: misa_ext.
+     * xtensa: zero-overhead loop end distance and loop begin offset.
      */
     uint64_t cs_base;
 
-- 
2.55.0




