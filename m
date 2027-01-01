Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9899606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 20:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=fGPA0KKf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjj2Z-0004uu-Kd; Fri, 01 Jan 2027 15:15:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <05134533b92d96008be775143e41375dfcdfa724@kylie.crudebyte.com>)
 id 1xjj2S-0004uJ-He; Fri, 01 Jan 2027 15:15:48 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <05134533b92d96008be775143e41375dfcdfa724@kylie.crudebyte.com>)
 id 1xjj2Q-0003pb-Fn; Fri, 01 Jan 2027 15:15:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Cc:To:Subject:Date:From:Message-ID:Content-Type:
 Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Content-ID:
 Content-Description; bh=ojG3UYpyicPmEqHveovh6r47QSzdrSnRGF0vqdkG+4s=; b=fGPA0
 KKfTr/9D4c+d/kVoHQDMIfuU+fLsFpzvXsFgMLOuFp7x2ikVhNLTjAVrloXPtugQXtlMM7q39/p5q
 Va8pU4LTTX9c3i87e9XZEJHkfRJ+EwUBP6zNO3GAvjKH44bpIV6c1wyRNZGixv4anIuqLxWIt6GnD
 AruwDiHGxdhqJXgqwArcPRMCQ0tuN1cHIzTVwJPDNBIFcgxkcxNKBWQ2PIge8jYZ2PhLizr18Qm1A
 NhpBChV6d6ocZY8Wt8q+V0ai2GFkbIDEwuiySFNllp1QXARSBVlq4JiOZJsC1ktNkgIoJeNYs16sw
 0G/QMp11H0oLNwguHUmgqfKa6rnY+XRwu7Qp94Rk+wAVJ4Z3AfjpiuIS94A3pohXA79g4n7bGzchl
 GMj2GLPzambb4/C0jrPU1B2yDD25hBtCw5O5lV9zrFk+oGUQsuroVpo17nUIc4YjHj8fvWJBK2EPe
 SCqlNCSHNvTrQ9PKZn8YNvlcLwP44kiGZQseLaBlo1saEsupJjjaJJXOzpch9UPah8lOF0miEcUhN
 5Sa4mbt79+h4aEXA2BYUKr9GIDior7pLTLjEAqB82kMMXff9mii6+XPt/OtylU8UFH/h/BUQKB62y
 QhcBiPEpCJ8MhJrbzr5PZkC6pHwRG6FUbHaAcb6eJ14mvlkakwDJGGXpK6FGwQ=;
Message-ID: <cover.1798833218.git.qemu_oss@crudebyte.com>
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
Date: Fri, 1 Jan 2027 20:53:38 +0100
Subject: [PATCH v4 00/13] 9pfs: fix TOCTUA on concurrent FID-type assignments
To: qemu-devel@nongnu.org,
    qemu-stable@nongnu.org
Cc: Greg Kurz <groug@kaod.org>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Abdul Wahid Khan <wahidzk0091@gmail.com>
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=05134533b92d96008be775143e41375dfcdfa724@kylie.crudebyte.com;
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

  - Patch 1: fix TOCTUA issue by introducing an intermediate, early
    P9_FID_PENDING state

The rest of the patches are test case changes required for covering the
fixed issue:

  - Patch 2: splits the test virtio device's qvirtqueue_kick() into
    two functions (qvirtqueue_enqueue() and qvirtqueue_notify()).

  - Patch 3: adds new test virtio device function qvirtqueue_wait_next_used()
    which allows to wait for the next element made available the device,
    independent of order of appearance.

  - Patch 4: makes qvirtio_readX() publicly available, which unlike
    qtest_readX() allow correct endian-aware handling.

  - [MODIFIED] Patch 5: allows 9p test client to schedule several 9p
    requests simultaneously.

  - Patch 6: moves strct P9Hdr from .c to .h file.

  - Patch 7: allows 9p test client to retrieve the next 9p server response,
    independent of order of arrival.

  - [NEW] Patch 8: adds Topen request type support to 9p test client.

  - [MODIFIED/NEW] Patches 9..13: finally provide the 9p test cases guarding
    the issue fixed by patch 1.

Note: originally I started implementing the test as (non-deterministic)
race-test, but then realized, due to the way the fix applies behaviour, the
test actually degrades to a perfect deterministic 9p protocol check.

  v4:
    - Fix: failed v9fs_fid_type_claim() calls reverted the "pending" state,
      even though acquired by another, concurrent request. Fix this by
      introducing a boolean variable 'claimed' and only call
      v9fs_fid_type_unclaim() if that bool variable was set [Patch 1].
    - Extend .noSend to more request types [patch 5].
    - Tests: extend test coverage of this issue by adding numerous more test
      cases [NEW Patches 10..13].
    - Tests: rename test case to avoid ambiguity with the tests added in
      this v4 [old patch 8 -> now patch 9].

  previous v3:
  https://lore.kernel.org/qemu-devel/cover.1798454312.git.qemu_oss@crudebyte.com/

Christian Schoenebeck (13):
  hw/9pfs: make FID type assignment atomic across yields
  libqos/virtio: split qvirtqueue_kick into enqueue and notify
  libqos/virtio: add qvirtqueue_wait_next_used()
  libqos/virtio: add qvirtio_readq() and make all qvirtio_readX() public
  tests/9p-client: add ability to schedule requests without notifying
  tests/9p-client: move struct P9Hdr into the client header file
  tests/9p-client: add v9fs_resp_pop_next_hdr()
  tests/9p-client: add Topen / Ropen test client functions
  tests/9p: add FID type atomicity test cases (lopen, xattrcreate)
  tests/9p: add FID type atomicity test cases (3x lopen)
  tests/9p: add FID type atomicity test cases ([l]create, [l]open)
  tests/9p: add FID type atomicity test cases ([l]open, [l]create)
  tests/9p: add FID type atomicity test case (xattrwalk, lopen)

 hw/9pfs/9p.c                          |  73 ++++-
 hw/9pfs/9p.h                          |  21 ++
 tests/qtest/libqos/virtio-9p-client.c | 168 +++++++++--
 tests/qtest/libqos/virtio-9p-client.h |  70 +++++
 tests/qtest/libqos/virtio.c           |  91 +++++-
 tests/qtest/libqos/virtio.h           |  10 +
 tests/qtest/virtio-9p-test.c          | 417 ++++++++++++++++++++++++++
 7 files changed, 820 insertions(+), 30 deletions(-)

-- 
2.47.3


