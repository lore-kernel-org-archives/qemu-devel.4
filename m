Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 317A7606A693
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 08:13:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ovhcloud.com header.i=@ovhcloud.com header.a=rsa-sha256 header.s=mailout header.b=MZ3aPdtf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiomb-00022A-3v; Wed, 30 Dec 2026 03:11:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xiomZ-00020B-Ee; Wed, 30 Dec 2026 03:11:39 -0500
Received: from 2.mo15.mail-out.ovh.net ([5.135.90.179])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xiomU-0004DF-3I; Wed, 30 Dec 2026 03:11:39 -0500
Received: from DAGFR11EX3.OVH.local (unknown [10.110.43.203])
 by mo15.mail-out.ovh.net (Postfix) with ESMTPS id 4jzjT842wzz45nC;
 Wed, 30 Dec 2026 08:11:24 +0000 (UTC)
Received: from ovhcloud.com (109.190.254.61) by DAGFR11EX3.OVH.local
 (172.16.2.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 09:11:23 +0100
From: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
To: <qemu-devel@nongnu.org>
CC: <qemu-block@nongnu.org>, Eric Blake <eblake@redhat.com>, Vladimir
 Sementsov-Ogievskiy <vsementsov@yandex-team.ru>, Kevin Wolf
 <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>, Guillaume
 Vincke <guillaume.vincke@ovhcloud.com>
Subject: [PATCH v6 4/6] nbd/client-connection: Wait for AioContext detaches on
 release
Date: Wed, 30 Dec 2026 09:10:57 +0100
Message-ID: <20261230081059.506764-5-guillaume.vincke@ovhcloud.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230081059.506764-1-guillaume.vincke@ovhcloud.com>
References: <20261230081059.506764-1-guillaume.vincke@ovhcloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CAS4.OVH.local (172.16.1.4) To DAGFR11EX3.OVH.local
 (172.16.2.113)
X-OVH-CORPLIMIT-SKIP: true
x-ovh-tracer-id: 13595241376338493884
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTFjry9qsTfGRdtwPx3SNyWkQbx9zKxaY72Iat1rsleGGJWH7PNOoVQFsHEdW6H5joUEPWfhDOJDjcjqfp2VL7S67b+oXJzqNCGEiRRx/Cfs/lCxayvq5Uq2FkmCF5lW6QLtRfVODSVxpctXkT8yryRGd1Ocl3pzqUFFYME+K/K5ecPZz9poT55dmrrqIPkVN3a2fcUojE7Cl3PUgI3463u94gS4b5jmr1fkHlENTNOmtB7InwjwTw7+BTVoAmrq0Flk6u9er9vPjVVtHVpsJ5wkB5343atohywuo6D40ddUsEKiXSBncJPzBL4eADojFI4oRam6dH87uB+CQx0OL1Smt5mPDssrDvoy/e2iZ7XlgqWnPbQIzGmwroWdkIGrGdZ/+Gzfzlhq6gletYhvUp6yntNxy++hZtDXR/scisObpVgh5GJQwrrw2gMdNceg+vQ1CR/3qKdXmlVNWVZRh1LqrYt5S2vo1AzA/blL/zN0BefYfj/71WKoRRKfKeqo7eVMsUQHgCk5HYIMPZgtgoDgwtc5bzw/6z7sEcrgcAwbSmTWi57YgogvIzIX2fEC+gTj5a3nkEkxe7xbKJpmMH+N1e4+AHvpCHTLx3st8xK1MmSK0cm6Bdc1eHSIPZbUZPesIHDyjfQwg5Oo93p6Q5HQMFZ+fKL3R32Sfn4CEdmOog
DKIM-Signature: a=rsa-sha256; bh=CxGt1qcSbpHHhF6epWfKpetfTImRhzEIMY1E+wh4NqE=; 
 c=relaxed/relaxed; d=ovhcloud.com; h=From; s=mailout;
 t=1798618284; v=1; 
 b=MZ3aPdtfU9kZ+d3vgLY4UrLb0DtH0MF1ar8mVZ8hWxX8XFjGs4w+5vE3sh7njoSJLzUzd/Te
 ojG1hdhqeFegod6zLSGXYfpyH3kwGBizgyF7pU6BwW9hNjLnKLC6HxfsGn+Yu4/9zVBq6pJI2x3
 nyK7MUsH63ly1KsR2QJKPJ0w=
Received-SPF: pass client-ip=5.135.90.179;
 envelope-from=guillaume.vincke@ovhcloud.com; helo=2.mo15.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A detach from an AioContext is only complete once the old context has
run what was pending in it. Count the detaches in flight, decrement the
count from a BH scheduled in the old context, and make
nbd_client_connection_release() detach its AioContext, then wait for
the count to drop to zero.

This prepares for the next patch, which adds an event handler that may
still be pending when the connection is released.

Signed-off-by: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
---
 nbd/client-connection.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/nbd/client-connection.c b/nbd/client-connection.c
index 0e46852a4e..9be03bee0f 100644
--- a/nbd/client-connection.c
+++ b/nbd/client-connection.c
@@ -62,6 +62,12 @@ struct NBDClientConnection {
      */
     Error *err;
 
+    /*
+     * Count of context detaches whose old context has not yet run what was
+     * pending in it. Accessed with atomic ops.
+     */
+    unsigned int detaches_in_flight;
+
     /* All further fields are accessed only under mutex */
     bool running; /* thread is running now */
     bool detached; /* thread is detached and should cleanup the state */
@@ -313,6 +319,10 @@ void nbd_client_connection_release(NBDClientConnection *conn)
         return;
     }
 
+    /* Stop callbacks and wait for those still pending in any context */
+    nbd_client_connection_detach_aio_context(conn);
+    AIO_WAIT_WHILE_UNLOCKED(NULL, qatomic_read(&conn->detaches_in_flight) > 0);
+
     WITH_QEMU_LOCK_GUARD(&conn->mutex) {
         assert(!conn->detached);
         if (conn->running) {
@@ -339,9 +349,22 @@ void nbd_client_connection_attach_aio_context(NBDClientConnection *conn,
     }
 }
 
+static void dec_and_kick_bh(void *opaque)
+{
+    unsigned int *v = opaque;
+
+    qatomic_dec(v);
+    aio_wait_kick();
+}
+
 void nbd_client_connection_detach_aio_context(NBDClientConnection *conn)
 {
     WITH_QEMU_LOCK_GUARD(&conn->mutex) {
+        /* Complete the detach in the old context, after pending callbacks */
+        qatomic_inc(&conn->detaches_in_flight);
+        aio_bh_schedule_oneshot(conn->ctx, dec_and_kick_bh,
+                                &conn->detaches_in_flight);
+
         conn->ctx = NULL;
     }
 }
-- 
2.43.0


