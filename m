Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F01A606A33B
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 15:01:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aXjaqNR5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgNpX-0005pP-OM; Wed, 23 Dec 2026 10:00:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xgNpU-0005ow-2Y
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:00:36 -0500
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xgNpQ-0004JK-3V
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:00:35 -0500
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-c4d28f75d62so297164866b.0
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 07:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798038030; x=1798642830; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=WNeJYf8xEAquiuXVTBYDoSt8L6lYw5RCRqt9IdTp8Zc=;
 b=aXjaqNR5gSTSO7RPOFsRtIoJ6QEeZntfPTCH/yIMLiRh+J+LTlaPidY+sEbbmEvzs0
 eVbNceVuFz8yuUv7cBRLJ/+GCrDJgrGHHnbUqcQ2imHj00BZTKcElanTBfiPNzS766A7
 V4otc0GIFadC8VNQb8lLu6yfGTcmF2De89OKi9/+5ofATfLp5Wxa66yne4/aWk794D7U
 bK9XIJAt8tuYTDkUnKTLSegO6yKN0L6t+fs1/7Qp4dqBA1dpIOHaO0WsTkNA4aBLdj9I
 g/qOy4H+tPCxpKpuCTB5QeC0gJBTjPo32W6f3WsuZXwwTcNl2r6O3EUHJtvEBZ5vA5CT
 Vzuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798038030; x=1798642830;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=WNeJYf8xEAquiuXVTBYDoSt8L6lYw5RCRqt9IdTp8Zc=;
 b=wuC+NjeW0aFz7hk3WfWBYQNb/NfKY6PHKx7HGkegGKJgbsndeXr2jYIaZU/dNmQEpK
 GyeLyxu4Ro/s08AvlKSE1aGhjnuqpX0JzwrHIrEJ6Aq7D7SIad7vG54HLU5zjSlPsxp5
 H+98mJGFC836l8Z4C7axAg8l4duSMqDaC2XsDy+iJBbC8em76YI/8wYBy+OzkzNiMq5G
 Knmoj12DVZQ3kSpTuFiSY44qTnYVeafHblZif6gTPk3scpF82Wt+B6E5on76wZuyBADL
 IsFM2eB/rYzWNJno8K92H0bM/JrOhdtjaUw07NgRTWGKabPKF8jbx/iK+5MLUuTBiv8n
 vjvw==
X-Gm-Message-State: AB4q+uHpF6odAhtY+lmvtozeWpl1MddNYnJ198lqHk04bw29rofauC1x
 jqcQDDET2IxqbngxZlkwcKVrADwXMEcL9wGDhJSYQeB0Pt+tqoh+A4xR7mLiJBBHXCU=
X-Gm-Gg: AZFdTZeeKJi/ndh43U+VNqLu2o3+9Q+Jt94K2C5lX1d0Ow7Th7vJj4R2mzIhUKxHFTM
 SirhH+dF3sBIibnnjrhjNFOnDs3d6De6VzJ0JKC1mCFQc4Ty6sgysvr0fpaZxxmDQQ9JafAe536
 XwyY+Frsd+qWW6Zo++qoGU0ToBcHLS7Qe3Gpu7hCiZBbN/1m6wgjPVZHPB/fyuTVZ1thz//pDL/
 Caz49pFMAmS2VOAH7sZEGNXS5fMyD64D7q0uZ7LM8gAM7H6dlgkFf5hWz9Sp684zVIS3Vb+rZb2
 KDx4aytmQecdSPCxduOf9/eejWDyIEzq9U8LrkT3VFJcOFiHOx5hqEsoWDkMjAPkwyeatfy0QjV
 pXVpYcyO3nAcy7AALLy3pMX3iz6G/fgtax4FlJc2QnpIgGErYLdZdW+MbJEOGvPDDdAFa/vQYYb
 Dw5D8xcU9S5/cHWnp9sVEsU03XCo80O6l4ENx9N4LR1QzehorJ1x/FRZ9gn2NzN59/ViyIPGOfj
 /zDgcXxR+T3uI4Nw8l/3iFebWbuBUoAPw3OHuYYwwaCPTaSVqnpR0V7wCqaIY1aN2uQ3KiaIJk7
 C5CkXB+xS6lfVu7qVNzau3l4IZtgMwNvjZKeQNyIT3QAdkVoGzD3R/yJMMFo1piOQFw48uK/pXb
 IKYQP245mclhcTZZTSjoQKgTtkSgpb1bxM20rZ9D3YLc+j82JWewl5VJR9EEb
X-Received: by 2002:a17:906:7953:b0:c59:90be:1896 with SMTP id
 a640c23a62f3a-c59ea82f14dmr399160466b.40.1798038029608; 
 Wed, 23 Dec 2026 07:00:29 -0800 (PST)
Received: from tulp.my.domain
 (2001-1c02-1a15-3000-2727-f7d1-9628-aa81.cable.dynamic.v6.ziggo.nl.
 [2001:1c02:1a15:3000:2727:f7d1:9628:aa81])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5f2c9dsm328658266b.32.2026.12.23.07.00.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:00:29 -0800 (PST)
From: Roman Bogorodskiy <bogorodskiy@gmail.com>
To: qemu-devel@nongnu.org
Cc: Roman Bogorodskiy <bogorodskiy@gmail.com>, Kevin Wolf <kwolf@redhat.com>,
 Hanna Reitz <hreitz@redhat.com>, qemu-block@nongnu.org,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH v4 00/10] fix tests on FreeBSD
Date: Wed, 23 Dec 2026 15:57:31 +0100
Message-ID: <20261223145742.35177-1-bogorodskiy@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::631;
 envelope-from=bogorodskiy@gmail.com; helo=mail-ej1-x631.google.com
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

This series fixes test failures on FreeBSD. Most of the affected tests
happen to be iotests.

This brings full test run from:

Ok:                1253
Fail:              72
Skipped:           669
Timeout:           2

to:

Ok:                1343
Fail:              0
Skipped:           653

thus, a successful run.

Changes since v1:

 - 01/10: use gsed only when necessary, not everywhere
 - 03/10: use more general "status=noxfer" check for dd
 - 04/10: adjust code comment

Changes since v2:

 - 04/10: add explicit <0 check for setsockopt()
 - 07/10: rather than converting FreeBSD strerror() to
   Linux ones, cut these OS specific messages completely

Changes since v3:

 - Rebase
 - Add commit message trailers
 - CC maintainers in the cover letter

Roman Bogorodskiy (10):
  iotests: use gsed when necessary
  iotests: fix default QEMU_PROG on FreeBSD amd64
  iotests: fix the dd() wrapper
  tests/qtest: unset socket timeout
  iotests: skip preallocation tests if not supported
  iotests: mark 149 as Linux-only
  iotests: fix test 162
  iotests: fix possible race in 145
  iotests: properly skip tests that require OFD locking support
  iotests: fix test 211

 tests/qemu-iotests/115                        |  2 +-
 tests/qemu-iotests/145                        |  5 ++++-
 tests/qemu-iotests/149                        |  3 ++-
 tests/qemu-iotests/162                        | 15 ++++++++++---
 tests/qemu-iotests/162.out                    |  6 +++---
 tests/qemu-iotests/211                        | 19 ++++++++++++++++-
 tests/qemu-iotests/211.out                    |  1 -
 tests/qemu-iotests/296                        |  1 +
 tests/qemu-iotests/298                        | 10 +++++++++
 tests/qemu-iotests/common.filter              |  6 +++---
 tests/qemu-iotests/common.rc                  | 21 +++++++------------
 tests/qemu-iotests/iotests.py                 | 16 ++++++++++++++
 tests/qemu-iotests/testenv.py                 |  2 ++
 .../qemu-iotests/tests/migration-permissions  |  3 +++
 tests/qemu-iotests/tests/mirror-top-perms     |  3 +++
 tests/qtest/libqtest.c                        | 13 ++++++++++++
 16 files changed, 99 insertions(+), 27 deletions(-)

-- 
2.56.0


