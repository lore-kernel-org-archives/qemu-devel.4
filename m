Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6417606A333
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=RncnS9qg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgJPY-0000Gb-5L; Wed, 23 Dec 2026 05:17:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <3056b2f6089e97f799fe28fa34129b4b38eb50b7@kylie.crudebyte.com>)
 id 1xgJPU-0000G9-9j; Wed, 23 Dec 2026 05:17:28 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <3056b2f6089e97f799fe28fa34129b4b38eb50b7@kylie.crudebyte.com>)
 id 1xgJPQ-0006Yx-C4; Wed, 23 Dec 2026 05:17:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Cc:To:Subject:Date:From:Message-ID:Content-Type:
 Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Content-ID:
 Content-Description; bh=hZlHOpbInSk7ZY7MhLb7xttreXMIctgL0EIoj7P5UsE=; b=RncnS
 9qg+Y2koXOW2ORX0ILYvLZ5Yo7TRpZftXR+UuwObpa1CPV0sg8PFc7i3WFTl//e7BLV4EmG9rwEen
 4aa28bV/Z/SbaYQfthLNhbVj57qW1u41gEbmcA2Rv87xL3nphO+b5k1MIT+GTtxcWQLvVS5BFSeGi
 5WL8GG1D9XEKK+Uwag8WvK1RArsbWRvuGzElRYChFMXZlIs2NsA1MxQTkibopNm09IwfsddXt9VVM
 0h2YrVv0QZ/PfrPLT0jfnKcvfM7h+eDbjGeJzeRO0ibi5qUli0fX65gjdfKypRmxNw+U+cYMdaKwx
 Na1KFkqVhCRr2rlgtZvFsTwtOdlLp233Cw+RSKSfyl55g3RyW3KL0caPNHBZqBUoWw2gEipSbaAcW
 6PQtq/GxypqWdBVSWQNq8JZrROvqCE0r1h9IRPrySmtLHFERIQ5wxluoY6r7MtGTEujRu+fLKdG6X
 Z2r7OyAg8xG05Wp/d+/ef+aw2+FFgM/Crr5brUR4oBw6farFMuhn6L06ae1YvV6fU+Ke4PdTpseLv
 fq/k50BiiLlicEvKzyKNOLjk5cLpKgmVowr3hj9WLLoyH/K8/k2ucJzgyF9C0p6n6z1NkY+2cw8fR
 /tPUwXGm2lEzUc79rUuQHGOrwCdp80SVbUetJ42gc6E1/Tzk90eRuRVaziyIos=;
Message-ID: <cover.1798020584.git.qemu_oss@crudebyte.com>
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
Date: Wed, 23 Dec 2026 11:09:44 +0100
Subject: [PULL 0/8] 9p queue 2026-12-23
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Greg Kurz <groug@kaod.org>,
 Richard Henderson <richard.henderson@linaro.org>,
 Fabiano Rosas <farosas@suse.de>
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=3056b2f6089e97f799fe28fa34129b4b38eb50b7@kylie.crudebyte.com;
 helo=kylie.crudebyte.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The following changes since commit 096b0687e608d8b29fb16768af27c46bb4a44da1:

  Merge tag 'pull-riscv-to-apply-20261222' of https://github.com/alistair23/qemu into staging (2026-12-22 18:48:38 +1100)

are available in the Git repository at:

  https://github.com/cschoenebeck/qemu.git tags/pull-9p-20261223

for you to fetch changes up to 3056b2f6089e97f799fe28fa34129b4b38eb50b7:

  tests/9p: add FID type atomicity test cases (2026-12-22 20:48:54 +0100)

----------------------------------------------------------------
9pfs changes:

- Fix TOCTUA on concurrent FID-type assignments (Gitlab issue #4664).

- Tests: suppress core dumps for tests expected to abort().

----------------------------------------------------------------
Christian Schoenebeck (8):
      tests/unit/forktest: disable core dumps for expected aborts
      hw/9pfs: make FID type assignment atomic across yields
      libqos/virtio: split qvirtqueue_kick into enqueue and notify
      libqos/virtio: add qvirtqueue_wait_next_used()
      tests/9p-client: add ability to schedule requests without notifying
      tests/9p-client: move struct P9Hdr into the client header file
      tests/9p-client: add v9fs_resp_pop_next_hdr()
      tests/9p: add FID type atomicity test cases

 hw/9pfs/9p.c                          | 55 ++++++++++++++++++++--
 hw/9pfs/9p.h                          | 21 +++++++++
 meson.build                           |  2 +
 tests/qtest/libqos/virtio-9p-client.c | 89 ++++++++++++++++++++++++++++++-----
 tests/qtest/libqos/virtio-9p-client.h | 18 +++++++
 tests/qtest/libqos/virtio.c           | 73 +++++++++++++++++++++++++---
 tests/qtest/libqos/virtio.h           |  6 +++
 tests/qtest/virtio-9p-test.c          | 71 ++++++++++++++++++++++++++++
 tests/unit/forktest.h                 | 25 ++++++++++
 9 files changed, 338 insertions(+), 22 deletions(-)

