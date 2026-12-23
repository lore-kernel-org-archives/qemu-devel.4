Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A24D7606A336
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 15:04:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=shadow.mov header.i=@shadow.mov header.a=rsa-sha256 header.s=default header.b=NfKzxgvK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgNsn-0001bH-91; Wed, 23 Dec 2026 10:04:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <me@shadow.mov>) id 1xgNi5-0004gI-GK
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 09:52:57 -0500
Received: from [115.124.28.86] (helo=out28-86.mail.aliyun.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <me@shadow.mov>) id 1xgNi0-0003OB-GC
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 09:52:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shadow.mov; s=default;
 t=1798037440; h=From:To:Subject:Date:Message-ID:MIME-Version;
 bh=MKOddVGDp3MGWEf+nDwTeKfTtmj8gjH3r7Hi6Ke3FQE=;
 b=NfKzxgvKsRBUrOrzPDJuOWhyyrf4I3DPOMcDyl2+EJU/U/LULHG/dUW5zfuV84uD4zhJRuUaDY1NEdOMduD2t+BsHgrNvr7aQtu1QXAKmk4e4PJgRRDHUN6ayK3a3w049DDMxrDcqfSQ8s2BVlhDv2Tl4AJjLxtjDZSC0sa5nVh9tELXmFC9GzaNrKzmeNznW0Vj984r4K433CxRNjyaPynbxN5IPW14askv3HD2LboRlaZrzZbPfxtyyqTi9XTQQKrFUylgj9ouAvopKtE2OmJTwIHDHz3Bkznz3oYL1QizFcHBVl79mpOcG2dlXXoHZBBm/fwsUcAGC9XLoGpKtQ==
X-Alimail-AntiSpam: AC=CONTINUE; BC=0.1031402|-1; CH=green; DM=|CONTINUE|false|;
 DS=CONTINUE|ham_system_inform|0.00624773-0.000553117-0.993199;
 FP=4145915962272068746|0|0|0|0|-1|-1|-1; HT=maildocker-contentspam033037033194;
 MF=me@shadow.mov; NM=1; PH=DS; RN=2; RT=2; SR=0;
 TI=SMTPD_---.kUYlsFg_1798037114; 
Received: from shadow.mov(mailfrom:me@shadow.mov
 fp:SMTPD_---.kUYlsFg_1798037114 cluster:ay29) by smtp.aliyun-inc.com;
 Wed, 23 Dec 2026 22:45:28 +0800
From: ShadowMov <me@shadow.mov>
To: qemu-devel@nongnu.org
Cc: pbonzini@redhat.com
Subject: [PATCH 0/2] target/i386/tcg: fix guest hang when entering SMM from
 real mode
Date: Wed, 23 Dec 2026 22:45:09 +0800
Message-ID: <20261223143435.18141-1-me@shadow.mov>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 115.124.28.86 (deferred)
Received-SPF: pass client-ip=115.124.28.86; envelope-from=me@shadow.mov;
 helo=out28-86.mail.aliyun.com
X-Spam_score_int: -12
X-Spam_score: -1.3
X-Spam_bar: -
X-Spam_report: (-1.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, UNPARSEABLE_RELAY=0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 23 Dec 2026 10:03:43 -0500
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Flush the TLB on entering and exiting SMM.
While entering and exiting SMM in real mode, the MMU index
may remain unchanged. The CPU may fetch instructions from
VGA RAM rather than SMRAM. With SeaBIOS and virtio-blk,
Windows 98 can hang at the boot logo.

See also: https://gitlab.com/qemu-project/qemu/-/issues/4708

ShadowMov (2):
  target/i386/tcg: flush the TLB on SMM entry and exit
  tests/tcg/i386/system: add regression test for TLB flushing on SMM
    entry

 target/i386/tcg/system/smm_helper.c |  8 +++++
 tests/tcg/i386/system/meson.build   | 10 ++++++
 tests/tcg/i386/system/smm-tlb.S     | 50 +++++++++++++++++++++++++++++
 tests/tcg/x86_64/system/meson.build |  1 +
 4 files changed, 69 insertions(+)
 create mode 100644 tests/tcg/i386/system/smm-tlb.S


base-commit: 096b0687e608d8b29fb16768af27c46bb4a44da1
-- 
2.54.0 (Apple Git-157)


