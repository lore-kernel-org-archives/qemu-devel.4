Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E277606A69A
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 22:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=IYzMJDD9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiJWa-0004Da-99; Mon, 28 Dec 2026 17:49:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiJWZ-0004DM-2d
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 17:49:03 -0500
Received: from msg-4.mailo.com ([213.182.54.15] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiJWX-0007yo-A3
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 17:49:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798498138; bh=lKB8lhNSGDXBTSgF2Xw97ysns9WJ7T7sRz1FpD7q7KM=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
 MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=IYzMJDD9XyJM43AFvPFzhj2B7cyW/SBqK5oOQ9OhPzqvIKiyIU7W3nqXVhwV/IykR
 KYSapZqQNoASBItGLj0w2aDZ1mLBh3uo4Dq1toU7lNyXxmhJAThnbdRkruVMxBWe40
 INYCJ0GLleYoMQr9GEK3hwH3pefUFICwnnHIOPXQ=
Received: by be1-4.in.mailobj.net [192.168.91.14] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Mon, 28 Dec 2026 23:48:58 +0100 (CET)
X-EA-Auth: mBLmRUVt/+GVacDAuPgTrA+eD3QmZGB0/2YcecqeNbpvMZvR2DMHpZ8ZX7+dGVzakQHT7wQAZdGaVcUjlYErR2i+buqpBEcO
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Cc: "Edgar E . Iglesias" <edgar.iglesias@amd.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Luc Michel <luc.michel@amd.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v3 0/6] target/microblaze/translate: fix reversed load/store
 translation
Date: Mon, 28 Dec 2026 23:48:51 +0100
Message-ID: <20261228224857.9572-1-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.15; envelope-from=philmd@mailo.com;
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

Since v2:
- Rebased
- Addressed Luc review comments
- Put Luc fix first for easier backport
- Add test based on Edgar comments

Verbose respin of Luc's v1, but refactoring common code
with TRANS() macro during review process.

Good diff-stat.

v1: <20260710072348.3575-1-luc.michel@amd.com>
v2: <20260722160807.24031-1-philmd@oss.qualcomm.com>

Luc Michel (1):
  target/microblaze: Fix reversed load/store translation

Philippe Mathieu-Daudé (5):
  tests/tcg/microblaze: Check reversed halfword loads
  target/microblaze: Pass reversed accesses as MO_BSWAP
  target/microblaze: Use TRANS() macro for typeB load/store opcodes
  target/microblaze: Use TRANS() macro for typeA load/store opcodes
  target/microblaze: Factor reverse_ldst_addr() helper out

 MAINTAINERS                         |   1 +
 target/microblaze/translate.c       | 209 +++++++++-------------------
 meson_options.txt                   |   8 ++
 tests/tcg/meson.build               |   1 +
 tests/tcg/microblaze/meson.build    |  18 +++
 tests/tcg/microblaze/reverse-load.S |  32 +++++
 6 files changed, 129 insertions(+), 140 deletions(-)
 create mode 100644 tests/tcg/microblaze/meson.build
 create mode 100644 tests/tcg/microblaze/reverse-load.S

-- 
2.55.0




