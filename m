Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E30C606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 07:10:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=T46uSaZ1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xftxl-0007Mr-9b; Tue, 22 Dec 2026 02:07:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@redhat.com>) id 1xftx9-00073r-Qd
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 02:06:36 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@redhat.com>) id 1xftx6-00010f-5K
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 02:06:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797923185;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=B3Mjd+ruunaeb2q8ZVLpou4ZhIpI0qaBP1TucB3CrzU=;
 b=T46uSaZ1aRN5LZ95ZcfjGXzm0rcfIMvA9nPG+wUjjnkPRKsdk16VVHIlVOhZE2FKgOF9ZC
 yPj69FU3rqWjvKojVRkKMTH5wCwvfUuqUOhwONW99SFReEKhNO6IN4vGrAJ+9rDuGOBpzT
 Cs58JjPYY1hUbQu0akBMSA6yVGh0wfA=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-203-a-zDDjwxPIKdZnA1DYpdng-1; Tue,
 22 Dec 2026 07:06:21 +0000
X-MC-Unique: a-zDDjwxPIKdZnA1DYpdng-1
X-Mimecast-MFC-AGG-ID: a-zDDjwxPIKdZnA1DYpdng_1797923181
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id DBDD01956045; Tue, 22 Dec 2026 07:06:20 +0000 (UTC)
Received: from blackfin.pond.sub.org (unknown [10.44.22.2])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 9E61A1801A73; Tue, 22 Dec 2026 07:06:20 +0000 (UTC)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 39EEE21E683A; Tue, 22 Dec 2026 08:06:18 +0100 (CET)
From: Markus Armbruster <armbru@redhat.com>
To: qemu-devel@nongnu.org
Cc: qemu-block@nongnu.org, eblake@redhat.com, kwolf@redhat.com,
 lukasstraub2@web.de
Subject: [PATCH RFC 00/23] Road to nbd-server-add, nbd-server-remove removal
Date: Tue, 22 Dec 2026 08:05:55 +0100
Message-ID: <20261222070618.636228-1-armbru@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.129.124; envelope-from=armbru@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.9,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We deprecated QMP commands nbd-server-add and nbd-server-remove in
v5.2.0, i.e. a long time ago.  However, we neglected to update
documentation, iotests, and HMP command handlers.  This series makes
up for that, then removes the commands and cleans up.  It is RFC
because the doc and iotest updates are incomplete.  It is how far I
can take this by myself.

PATCH 01+02 are losely related cleanups that could be merged
separately.

PATCH 03-18 do what should have been done when we deprecated the
commands.  There are gaps.  These are marked FIXME in PATCH 19.
Regardless, these patches could be merged.

PATCH 19-21 removes the deprecated commands, then cleans up.  We need
to fill the gaps before we can merge this.

PATCH 22-23 drops automatic deletion of exports created with HMP
nbd_server_add, then cleans up.  We need to remove QMP nbd-server-add
before we can merge this.

Markus Armbruster (23):
  block: Remove useless remnants of BlockBackend insert notifiers
  nbd: Delete misleading comment
  block/monitor: Wean HMP off qmp_nbd_server_add()
  block/monitor: Specialize nbd_server_add() some more
  block/monitor: Stop wrapping nbd_server_add() arguments in a struct
  block/monitor: Wean HMP off qmp_nbd_server_remove()
  qapi/block-export: Wean doc comments off nbd-server-add
  docs/interop/live-block-operations: Wean off nbd-server-add
  qemu-iotests/041: Wean off nbd-server-add
  qemu-iotests/182: Wean off nbd-server-add
  qemu-iotests/208: Wean off nbd-server-add
  qemu-iotests/223: Wean off nbd-server-add, nbd-server-remove
  qemu-iotests/240: Wean off nbd-server-add
  qemu-iotests/281: Wean off nbd-server-add
  qemu-iotests/299: Wean off nbd-server-add
  qemu-iotests/image-fleecing: Wean off nbd-server-add
  qemu-iotests/vvfat: Wean off nbd-server-add
  qemu-iotests/nbd-in-qcow2-chain: Wean off nbd-server-add
  nbd: Drop deprecated nbd-server-add, nbd-server-remove
  qapi/block-export: Eliminate BlockExportOptionsNbdBase
  qapi/block-export: Fix block-export-add defaults documentation
  nbd: Drop delete of export created with HMP when its node goes away
  block: BlockBackend remove notifiers are now unused, drop

 docs/about/deprecated.rst                     |   7 -
 docs/about/removed-features.rst               |   7 +
 docs/block-replication.txt                    |   5 +-
 docs/interop/live-block-operations.rst        |   9 +-
 docs/system/qemu-colo.rst                     |   4 +-
 qapi/block-export.json                        |  99 +----------
 include/block/nbd.h                           |   2 -
 include/system/block-backend-global-state.h   |   1 -
 block/block-backend.c                         |  13 --
 block/export/export.c                         |   1 -
 block/monitor/block-hmp-cmds.c                |  86 +++++++---
 blockdev-nbd.c                                |  84 ----------
 nbd/server.c                                  |  28 ----
 tests/qemu-iotests/041                        |   6 +-
 tests/qemu-iotests/140                        | 108 ------------
 tests/qemu-iotests/140.out                    |  24 ---
 tests/qemu-iotests/147                        |   1 +
 tests/qemu-iotests/182                        |   6 +-
 tests/qemu-iotests/182.out                    |   6 +-
 tests/qemu-iotests/194                        |   1 +
 tests/qemu-iotests/205                        | 158 ------------------
 tests/qemu-iotests/205.out                    |   5 -
 tests/qemu-iotests/208                        |   4 +-
 tests/qemu-iotests/223                        |  48 +++---
 tests/qemu-iotests/223.out                    | 100 +++++------
 tests/qemu-iotests/240                        |   3 +-
 tests/qemu-iotests/240.out                    |   2 +-
 tests/qemu-iotests/281                        |   6 +-
 tests/qemu-iotests/299                        |   8 +-
 tests/qemu-iotests/299.out                    |   2 +-
 tests/qemu-iotests/tests/image-fleecing       |   3 +-
 tests/qemu-iotests/tests/nbd-in-qcow2-chain   |  12 +-
 .../qemu-iotests/tests/nbd-in-qcow2-chain.out |  12 +-
 tests/qemu-iotests/tests/vvfat                |   5 +-
 34 files changed, 220 insertions(+), 646 deletions(-)
 delete mode 100755 tests/qemu-iotests/140
 delete mode 100644 tests/qemu-iotests/140.out
 delete mode 100755 tests/qemu-iotests/205
 delete mode 100644 tests/qemu-iotests/205.out

-- 
2.56.1


