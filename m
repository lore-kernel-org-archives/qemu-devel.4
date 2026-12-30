Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB226606A683
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 08:12:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ovhcloud.com header.i=@ovhcloud.com header.a=rsa-sha256 header.s=mailout header.b=oHl6EI36
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xioma-00021Q-C0; Wed, 30 Dec 2026 03:11:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xiomY-0001zQ-3b
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 03:11:38 -0500
Received: from 1.mo508.mail-out.ovh.net ([5.135.90.176])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xiomT-0003tv-Oj
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 03:11:37 -0500
Received: from DAGFR11EX3.OVH.local (unknown [10.110.58.128])
 by mo508.mail-out.ovh.net (Postfix) with ESMTPS id 4jzjT64Zkqz7xVN;
 Wed, 30 Dec 2026 08:11:22 +0000 (UTC)
Received: from ovhcloud.com (109.190.254.61) by DAGFR11EX3.OVH.local
 (172.16.2.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 09:11:21 +0100
From: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
To: <qemu-devel@nongnu.org>
CC: <qemu-block@nongnu.org>, Eric Blake <eblake@redhat.com>, Vladimir
 Sementsov-Ogievskiy <vsementsov@yandex-team.ru>, Kevin Wolf
 <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>, Guillaume
 Vincke <guillaume.vincke@ovhcloud.com>
Subject: [PATCH v6 0/6] nbd/client-connection: Fix client returning a closed
 channel
Date: Wed, 30 Dec 2026 09:10:53 +0100
Message-ID: <20261230081059.506764-1-guillaume.vincke@ovhcloud.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CAS4.OVH.local (172.16.1.4) To DAGFR11EX3.OVH.local
 (172.16.2.113)
X-OVH-CORPLIMIT-SKIP: true
x-ovh-tracer-id: 13594678427353170364
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGCp/FlwUyEh6FD45stpVl2QS54QxinvpJ1v95swRivKG+2bSxv8jtMc5v76HdJG4aaYlTclUl+nYACTcWAKyRmeHRtyjzKC2R4r4GRVg4x6612GKui5+4tGJLVjiJigWfBxGilZOPqRTjMmGBg0EFx7QVhyGBe/ofsGo1LOflBqCor4Tj/XV2sA+Tu19K1dtkGZKX+gILBM4VToMKraCDZjhL/kXKTh2uoUMTvs/JYibajWUoGcqlvo5kC+inh9Gi9ZnPMI/AE+Qd5fx5G2JqEIChgLoXzHiVSs0hh/I+PLeylOC7e9nSrle7D7Ril56IOUyx0LNcw8nGZXODkF0UzA7m01mIU9RKW+S9LlnA+sKexUISaw8SHhU8LinVpROaTMakal6ajoD9Pf/ilfzgWT2QhiDxYISoQMcNFvU8e8Pn7yNHU3F7p1JyrPDfk62g/eUmQRG513JYYA/g2K8QedQuM/QVUPMLRTOQjaxx/Ucl40/O7pUCuSpQUQkHHXbI9YcjFaHnFKFuiidCjRD1LFxDC7dQnM7M+llao29JVUILzZmNhEuG4H4MM2L1LeQUralvGG6yIMPguMJmBjfbtA800o8J0zrSRJwYHKoaroLih0/3Y5/hnTIL2i0wPR2ww+/+wDCn36Fu2bv1jSkDugF0l6wCAEFlJYSofyXxmLw
DKIM-Signature: a=rsa-sha256; bh=TRpqfNhMzkg94sMAobwWLwURFa8+H7+MIkIdJljI59w=; 
 c=relaxed/relaxed; d=ovhcloud.com; h=From; s=mailout;
 t=1798618282; v=1; 
 b=oHl6EI36bRbDzxP0fr9HXzssVxsHy7CmSZbxq+heQbrsz7IdMqFp35utjo9k4IBvUCICw8Bw
 RfsIiDxTV66HaL/1a7JHiCOwA9LynGLO3BKAsRBCvPLMj/MMh+DumIKkqxHcVdJ6GXqQT5lnw0b
 h00fbO1GHIp+q0CVgyhOp0/8=
Received-SPF: pass client-ip=5.135.90.176;
 envelope-from=guillaume.vincke@ovhcloud.com; helo=1.mo508.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
Reply-To: guillaume.vincke@ovhcloud.com
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

NBD client relies on lazy reconnection on error. There is a case where
nbd_co_establish_connection() will hand back a channel disconnected by
its peer. This leads to the request running on the dead channel. When
reconnect-delay is set to 0 (the default), this bug prevents the
nbd-connect thread from running on the first operation. This patch set
addresses this specific case.

Found while searching for a way to force client reconnection to simplify
the resize of idle nodes which will be the subject of another patch set.

v1: https://patchew.org/QEMU/20260925155346.357703-1-guillaume.vincke@ovhcloud.com/
v2: https://patchew.org/QEMU/20261016084136.233836-1-guillaume.vincke@ovhcloud.com/
v3: https://patchew.org/QEMU/20261105164124.249395-1-guillaume.vincke@ovhcloud.com/
v4: https://patchew.org/QEMU/20261130124444.256725-1-guillaume.vincke@ovhcloud.com/
v5: https://patchew.org/QEMU/20261207154749.2403703-1-guillaume.vincke@ovhcloud.com/

v1 -> v2:
- patch 1: Pick up Eric Blake's formatting changes.
- patch 2: Start the connect thread after the NBD server so the test no
longer depends on the 1s connect retry, which made v1 fail in CI. Raise
the connect wait to 1s.

v2 -> v3:
- patch 2: Restrict the test to qcow2. The luks CI failure was the
missing key-secret and the parallels failure was the dirty-image repair
message. Neither was timing.

v3 -> v4:
- patch 1: Add Eric Blake's Reviewed-by.
- patch 2 (new): Detect closed TLS channels. A server may send
  close_notify before closing, which the raw socket peek reads as data.
- patch 3: Wait for the connect thread to park with
  x-debug-query-nbd-client instead of sleeping. Add a TLS test with
  a minimal NBD server that sends close_notify.

v4 -> v5:
- Change approach to detect a closed socket, as suggested by Daniel
  P. Berrangé.
- Merge the plain and TLS fixes into patch 2.
- Drop all Reviewed-by and Tested-by tags, as the code and tests
  changed.
- patch 1 (new): Factor out the channel hand-over, so the next patch
  removes the watch in one place.
- patch 2: Watch the channel with qio_channel_add_watch instead of
  peeking. Watch both G_IO_HUP and G_IO_IN to support UNIX sockets and
  TCP. G_IO_HUP alone does not catch a TCP peer FIN.
- patch 3: Add nbd-stale-connection to the auto group. Use a
  pre-computed fixed key instead of generating one every run. Add a TCP
  case to the nbd-stale-connection test.

v5 -> v6:
- patch 1: Add Eric Blake's Reviewed-by.
- patch 2 (new): Store the AioContext the client connection runs in.
- patch 3 (new): Address Eric's review on socket mode by always handing
  over channels in non-blocking mode.
- patch 4 (new): Address Eric's use after free review comment by
  detaching the connection from its AioContext and waiting until no
  context can still run its event handlers when releasing.
- patch 5: Watch the channel with qio_channel_set_aio_fd_handler() in the
  AioContext of the node instead of qio_channel_add_watch(). Drop the
  g_source_is_destroyed() to address Daniel's review comment.
- patch 6: Add Eric Blake's Tested-by and Reviewed-by.

Guillaume Vincke (6):
  nbd/client-connection: Factor out channel hand-over
  nbd: Store the AioContext in the client connection
  nbd/client-connection: Hand over a non-blocking channel
  nbd/client-connection: Wait for AioContext detaches on release
  nbd/client-connection: Fix client returning a closed channel
  iotests: Add coverage for NBD connect thread start delay

 include/block/nbd.h                           |   4 +
 block/nbd.c                                   |   7 +
 nbd/client-connection.c                       | 190 +++++++++++++---
 tests/qemu-iotests/tests/nbd-stale-connection | 101 +++++++++
 .../tests/nbd-stale-connection.out            |  36 +++
 .../tests/nbd-stale-tls-connection            | 208 ++++++++++++++++++
 .../tests/nbd-stale-tls-connection.out        |  14 ++
 7 files changed, 532 insertions(+), 28 deletions(-)
 create mode 100755 tests/qemu-iotests/tests/nbd-stale-connection
 create mode 100644 tests/qemu-iotests/tests/nbd-stale-connection.out
 create mode 100755 tests/qemu-iotests/tests/nbd-stale-tls-connection
 create mode 100644 tests/qemu-iotests/tests/nbd-stale-tls-connection.out


base-commit: a8576ec53c3204c6335270e7b71270da272bf56a
-- 
2.43.0


