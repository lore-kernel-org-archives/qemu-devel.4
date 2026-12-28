Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 075B2606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 11:03:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=NabgqpP5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi8UO-0008VR-Iw; Mon, 28 Dec 2026 06:02:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <0f5aed129ad089a71342fb8725f9b667cdfdc59d@kylie.crudebyte.com>)
 id 1xi8UM-0008Uw-Oj; Mon, 28 Dec 2026 06:02:02 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <0f5aed129ad089a71342fb8725f9b667cdfdc59d@kylie.crudebyte.com>)
 id 1xi8UK-0002v7-Va; Mon, 28 Dec 2026 06:02:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Cc:To:Subject:Date:From:Message-ID:Content-Type:
 Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Content-ID:
 Content-Description; bh=/1F/ablaY78v4u4nxbhVbm828rOlt0KzAu94v29HXrw=; b=Nabgq
 pP5bQoARPjt4Ut0KghxVhVzlrhMQA9vd0iLX2RVBqg3wK6K5tyfMLl69gf1Ag+gPepOYODd2Li8WH
 /CT9Z7yzJZdZT6hrmWeLhLp7IDO3PbbHwuLr4fEMCfcxm6KCVsTWAmHr3Nq7K5130y5PifnhhH4kg
 ePavp3aAeyqa8T5TCHkHYgKdpy+hR8arhQMJMNHOjKL2dCkdtHdXilld5UQX6CFF687mSRlHDhTM7
 17RKIUooT587KtfH/kj3AsJkF52wXf4nOj8C8kc3tVgBurrUcVzzdHPjSETWfPcAq0weaEe0ONaoj
 u1xavaEdOiZf60c5KeY0N/qYO/+N6vCiw5mFq+G9EjBI8F/OBNjW7ujltC5/QRhGBEgekC/sxd1RK
 NjDyWcWBThfyMjHFxTa5/vCWxknI2GfGEYQM8OSLo+HfMCDEbcfANoUTkfGU9Iq+u2SEGQs/HLh0f
 rwPYKNdJrmIXgg00DShsn0lhPeCBwMKaHXNPH/h/Yp2WIuuGCVxcg1mQdStvc1mAJXJdH3ZEdVj2H
 d4QuK1vmR0fhb8LVXV0cI7WRSEvjGtqDAwJWS153+WOC2teFMR/nx2WQoW3svRkWvoX+fYYkFyNF9
 2vRTXzuB9Sd1qDokelZ2DOP/hb7LN+qv4EhpyHZjDMOcJaxIuseLxuHFSt8Uvo=;
Message-ID: <cover.1798454312.git.qemu_oss@crudebyte.com>
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
Date: Mon, 28 Dec 2026 11:38:32 +0100
Subject: [PATCH v3 0/8] 9pfs: fix TOCTUA on concurrent FID-type assignments
To: qemu-devel@nongnu.org,
    qemu-stable@nongnu.org
Cc: Greg Kurz <groug@kaod.org>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=0f5aed129ad089a71342fb8725f9b667cdfdc59d@kylie.crudebyte.com;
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

This series fixes the following issue:
https://gitlab.com/qemu-project/qemu/-/issues/4664
(see patch 1 for a more compact issue description)

The actual fix is only one patch:

  - Patch 1: fix TOCTOU issue by introducing an intermediate, early
    P9_FID_PENDING state

The rest of the patches are test case changes required for covering the
fixed issue:

  - Patch 2: splits the test virtio device's qvirtqueue_kick() into
    two functions (qvirtqueue_enqueue() and qvirtqueue_notify()).

  - Patch 3: adds new test virtio device function qvirtqueue_wait_next_used()
    which allows to wait for the next element made available the device,
    independent of order of appearance.

  - [NEW] Patch 4: makes qvirtio_readX() publicly available, which unlike
    qtest_readX() allow correct endian-aware handling.

  - Patch 5: allows 9p test client to schedule several 9p requests
    simultaniously.

  - Patch 6: moves strct P9Hdr from .c to .h file.

  - [MODIFIED] Patch 7: allows 9p test client to retrieve the next 9p server
    response, independent of order of arrival.

  - Patch 8: finally provides the 9p test case guarding the issue fixed by
    patch 1.

Note: originally I started implementing the test as (non-deterministic)
race-test, but then realized, due to the way the fix applies behaviour, the
test actually degrades to a perfect deterministic 9p protocol check.

  v3:
    - Fix incorrect endian handling in v9fs_resp_pop_next_hdr() by replacing
      qtest_readX() calls by qvirtio_readX() calls [old Patch 6 -> new Patch 7]
    - Make qvirtio_readX() publicly available for that fix [NEW Patch 4].

  previous v2:
  https://lore.kernel.org/qemu-devel/cover.1796153898.git.qemu_oss@crudebyte.com/

Christian Schoenebeck (8):
  hw/9pfs: make FID type assignment atomic across yields
  libqos/virtio: split qvirtqueue_kick into enqueue and notify
  libqos/virtio: add qvirtqueue_wait_next_used()
  libqos/virtio: add qvirtio_readq() and make all qvirtio_readX() public
  tests/9p-client: add ability to schedule requests without notifying
  tests/9p-client: move struct P9Hdr into the client header file
  tests/9p-client: add v9fs_resp_pop_next_hdr()
  tests/9p: add FID type atomicity test cases

 hw/9pfs/9p.c                          | 55 +++++++++++++++-
 hw/9pfs/9p.h                          | 21 ++++++
 tests/qtest/libqos/virtio-9p-client.c | 92 +++++++++++++++++++++++----
 tests/qtest/libqos/virtio-9p-client.h | 18 ++++++
 tests/qtest/libqos/virtio.c           | 91 +++++++++++++++++++++++---
 tests/qtest/libqos/virtio.h           | 10 +++
 tests/qtest/virtio-9p-test.c          | 71 +++++++++++++++++++++
 7 files changed, 334 insertions(+), 24 deletions(-)

-- 
2.47.3


