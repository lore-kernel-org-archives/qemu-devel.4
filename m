Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F20AC606A322
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LtkaJdbt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgefk-00075Y-Pi; Thu, 24 Dec 2026 03:59:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iush.wrk@gmail.com>)
 id 1xgefj-00075O-TG
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 03:59:39 -0500
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <iush.wrk@gmail.com>)
 id 1xgefi-0003bh-1c
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 03:59:39 -0500
Received: by mail-pl1-x630.google.com with SMTP id
 d9443c01a7336-2f715bcb8fcso17354355ad.0
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 00:59:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798102776; x=1798707576; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=+KZo0p513xOu3edKgnRwNfnf8g3GKZVkrjFzhz97BaE=;
 b=LtkaJdbtWzi8KqQNHuXn/bd8XasF/QVGnifO9G02Udvt/RMbwsj3qWEc5jyD04/ITn
 J4DQ2Yhca4gzoTmADaUmhw7YOFCrvfrgwXJHl5P7wkBSHJY5D8muiSRO2+WJPg2bDK0a
 /qpIprAsKrYQBDms7WvWCmLfnO/HZqnK9yBlY1vVjIBEXPfbZbtny8345G1sVwxqk1PK
 vZjJTgpDJECgLk0dh2/vDc/d83ghhL09zOsUY/I2lQobn8U2Smt8I7C3S41dS6chsUlO
 FknH2EHzXtm4n8pYJ2l3ideCPYaNeiT+l3mCEve7u0PZWC2vZwI/cN9s7muuOcMwnXcu
 EUBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798102776; x=1798707576;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+KZo0p513xOu3edKgnRwNfnf8g3GKZVkrjFzhz97BaE=;
 b=ldi1zbpUgyyw/78F8iAA/SwXU48dW6gpjc/97rSgruMzeHX8IKXfoEczLo945UHtvi
 qKbSKaz15RkcwCueTtI2x7n8j4FSSVeWh3X6/Y9jJ5maPEcO+NswcZ2hs/omCpas1O3d
 Zu7QfApBADJVdv5rOwPYQhlw7LSJ44L8jdF70b1uxGspuQgQejXJwaBGk7n+4s8r1VNJ
 Sknzl+hVk8/IofafmEf2uzUWqEwIzzzSmgaXgSKKCrbz9egt57imNon5WUwqdYZMFRDd
 DidbYUhBrt4Ltv/KhcGZCzKWHqhiyKR2Xn6Gf7axvjD9a/IOm+HZp16zQQd8LJGfYRI/
 OTdA==
X-Gm-Message-State: AB4q+uGD61DCyI0mB6VpdA5ggZfj/VJ42zNEnEP5+X1ZEwD9YD9JB89g
 qplDCu2bBkG/ghahVU4T0M6WPXW6DQda3S6pnbJHRNrQOvuF0qbsvb2sivX3wQ==
X-Gm-Gg: AZFdTZfD4KrPdL/iFkzRIyLocQH8PRpm8TrTCEILUdXsuv79SSN7EmAjS/a0Pv8zzFH
 BsO/XpQnZ87bKL8HLHcOf5CpLepqOHXpS/FsHuIgky5J3KIY/U3lNw1REM5lKiteostQa3x7yrv
 7xzYcyUM0aAD9oEC8iTulbeJxo+MYOOxb55Hm1aQtnWx/Wrz5zQL7uKZtG2mulaSuMCCwNxKJEA
 kcJFpTbxuJOZepBs1OjGC60HHk2EMGULiuxkn+/U9CARyDb2HzknSBVORmO447sAaGzYpZnLpOX
 PCdnzgz/CNGZx3TTAfLSGtdTwA4lq4rshOlb2Jz4dzV0AsO83AjNMHTSeDgDUvYqsISEzzj/BCV
 hOy4udG5C/lKV+3SdipoVhBJrjCBuAtqHtoUlQ7Ino1ws7jFX8SQJIIT5bSBcRWIIwsusoB3zwf
 vx5PtVAJh6DcOh6BfFtBAGIzp4HjG+BFoxpeBQFrKOl5M8Og0uQieUxH7RdTbYfZbJFWBFiRH8D
 T+sKx18Bj6iD/MI7J43p2PBhyenkU1RUSeAB9boLJx81LWDd637rdfuAA1lkIlCTRYssMiw6FON
 FZr/jj0YB58rIsAmZ+YGpmxpTRP6nDUSoWXP0ldJjxnDkrQu1LV7v9FDaM1y/j53qjDkUIlRNFk
 rW+D/UbCfT+cYHvcdeb/L2lA+/8h9Qb0RsU/U/WsWv0NR6+8seMu9W7KtfaOGAaFx9iHQ9iajiJ
 tgo9ju1T4sCUB+qjM=
X-Received: by 2002:a17:90b:5590:b0:3bb:7b71:4f9 with SMTP id
 98e67ed59e1d1-3bbbaeb5c2fmr7736955a91.2.1798102776448; 
 Thu, 24 Dec 2026 00:59:36 -0800 (PST)
Received: from t14.dsi.edu.net ([106.51.251.74])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6a30cf5sm28385437a91.2.2026.12.24.00.59.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 00:59:36 -0800 (PST)
From: ahhyoushh <iush.wrk@gmail.com>
To: qemu-devel@nongnu.org
Cc: richard.henderson@linaro.org, mark.cave-ayland@ilande.co.uk,
 atar4qemu@gmail.com, pbonzini@redhat.com, marcandre.lureau@redhat.com,
 berrange@redhat.com, pierrick.bouvier@oss.qualcomm.com,
 alex.bennee@linaro.org, ahhyoushh <iush.wrk@gmail.com>
Subject: [PATCH v2 0/2] target/sparc: Fix directed rounding in FNADD and FNHADD
Date: Thu, 24 Dec 2026 14:29:05 +0530
Message-ID: <20261224085907.3257824-1-iush.wrk@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::630;
 envelope-from=iush.wrk@gmail.com; helo=mail-pl1-x630.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


This series fixes incorrect directed rounding in the SPARC VIS3
FNADD and FNHADD instructions in single and double precision.

Changes since v1:
- Reuse the FMA helpers for FNADD and remove the unused FNADD helpers.
- Add a comment explaining the two negation flags and exact cancellation.
- The test diff is unchanged.

v1: https://lists.gnu.org/archive/html/qemu-devel/2026-12/msg04774.html

The regression test fails on unmodified QEMU and passes with
the fix. All 129 tests in the unit, SoftFloat and SPARC64
Linux-user suites passed.


ahhyoushh (2):
  target/sparc: Fix directed rounding in FNADD and FNHADD
  tests/tcg/sparc64: Add FNADD and FNHADD regression tests

 MAINTAINERS                   |   1 +
 meson_options.txt             |   4 +
 scripts/meson-buildoptions.sh |   2 +
 target/sparc/fop_helper.c     |  30 ------
 target/sparc/helper.h         |   2 -
 target/sparc/translate.c      |  35 ++++++-
 tests/tcg/meson.build         |   1 +
 tests/tcg/sparc64/fnadd.c     | 167 ++++++++++++++++++++++++++++++++++
 tests/tcg/sparc64/meson.build |  21 +++++
 9 files changed, 226 insertions(+), 37 deletions(-)
 create mode 100644 tests/tcg/sparc64/fnadd.c
 create mode 100644 tests/tcg/sparc64/meson.build


base-commit: 096b0687e608d8b29fb16768af27c46bb4a44da1
-- 
2.56.1


