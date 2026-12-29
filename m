Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4632D606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 20:38:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VhbOhIwR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xidxP-0003BN-OZ; Tue, 29 Dec 2026 15:38:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xidxG-00038d-27
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 15:37:59 -0500
Received: from sea.source.kernel.org ([172.234.252.31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xidxE-0006Zy-Cq
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 15:37:57 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CCBF5406A7;
 Tue, 29 Dec 2026 20:37:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE3DA1F000D9;
 Tue, 29 Dec 2026 20:37:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798576674;
 bh=rSLT0jcjt4ADpRcrNFuOFteFnjS+S7+clpqbZ+F1JVQ=;
 h=From:To:Cc:Subject:Date;
 b=VhbOhIwRcG0bLjiQNUaBSjc4ZxinZIEDFq+XKLXhIsTnFGJavtnLpbTQal3zLhA6H
 YYbc87d6ewlVwmzgYre4Rs31XjWqsCBJlTyONBS+9UKkz4bWcHZ2qQ7yf0ewTPLvk5
 TrofzXe4EK1wZLYPlDlADdIyPIazbn5iqNRL4M43n/N/gfG4DYPtTSEwNxQHQLCoP+
 bCEDTcrLRG+nH2kGKpDDiWFf8LGx55uvzDJpYVEj+LR2OTLF7ikSQhxHUza/9lD6rP
 m0OFmpmpiXnSJxDQ9185cQHbmPs2FXaopOpKP/NZ0ZXEWw1KNjoikL2kR+Q6k7JXIG
 JUgD3rgjt96kA==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: Fabiano Rosas <farosas@suse.de>, Alexander Bulekov <alxndr@bu.edu>,
 Stefan Hajnoczi <stefanha@redhat.com>, Fam Zheng <fam@euphon.net>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Darren Kenny <darren.kenny@oracle.com>,
 Laurent Vivier <lvivier@redhat.com>, Helge Deller <deller@gmx.de>
Subject: [PULL 0/7] LSI53c895 HP-UX fixes
Date: Tue, 29 Dec 2026 21:37:43 +0100
Message-ID: <20261229203750.48144-1-deller@kernel.org>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.234.252.31; envelope-from=deller@kernel.org;
 helo=sea.source.kernel.org
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.914,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-25.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Helge Deller <deller@gmx.de>

The following changes since commit 9e77297ebc3c0c8aeb1d29b3d8b57d846d6734e7:

  Merge tag 'pull-tcg-20261229' of https://gitlab.com/rth7680/qemu into staging (2026-12-29 22:54:47 +1100)

are available in the Git repository at:

  https://github.com/hdeller/qemu-hppa.git tags/lsi53c895-hpux-fixes-pull-request

for you to fetch changes up to fdb9d001deefc1529f7441680f94da1ac59ed3b9:

  tests/qtest/lsi53c895a: Test SFBR, STIME1 and ISTAT0.SRST (2026-12-29 21:30:44 +0100)

----------------------------------------------------------------
lsi53c895 HP-UX fixes

Two fixes for the lsi53c895 driver which were found while testing
HP-UX and MPE on the parisc target.

----------------------------------------------------------------

Craig Lalley (7):
  hw/scsi/lsi53c895a: Factor out lsi_reset_operating_registers()
  hw/scsi/lsi53c895a: Do not reset SCSI bus on ISTAT0.SRST
  hw/scsi/lsi53c895a: Keep DFIFO in sync with DBC
  hw/scsi/lsi53c895a: Return SFBR on reads of register 0x08
  hw/scsi/lsi53c895a: Implement the general-purpose timer
  hw/scsi/lsi53c895a: Do not execute Select while STO is latched
  tests/qtest/lsi53c895a: Test SFBR, STIME1 and ISTAT0.SRST

 hw/scsi/lsi53c895a.c               | 184 ++++++++++++++++++++++++++---
 hw/scsi/trace-events               |   4 +
 tests/qtest/fuzz-lsi53c895a-test.c | 133 +++++++++++++++++++++
 3 files changed, 307 insertions(+), 14 deletions(-)

-- 
2.98.0


