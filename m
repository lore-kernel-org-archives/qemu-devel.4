Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5132260A2610
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 08:13:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ovhcloud.com header.i=@ovhcloud.com header.a=rsa-sha256 header.s=mailout header.b=EyyTfc85
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiomb-00022I-Gr; Wed, 30 Dec 2026 03:11:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xiomZ-000200-7K
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 03:11:39 -0500
Received: from 2.mo15.mail-out.ovh.net ([5.135.90.179])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xiomT-00042O-W1
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 03:11:38 -0500
Received: from DAGFR11EX3.OVH.local (unknown [10.110.54.119])
 by mo15.mail-out.ovh.net (Postfix) with ESMTPS id 4jzjT73jSGz45kn;
 Wed, 30 Dec 2026 08:11:23 +0000 (UTC)
Received: from ovhcloud.com (109.190.254.61) by DAGFR11EX3.OVH.local
 (172.16.2.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 09:11:22 +0100
From: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
To: <qemu-devel@nongnu.org>
CC: <qemu-block@nongnu.org>, Eric Blake <eblake@redhat.com>, Vladimir
 Sementsov-Ogievskiy <vsementsov@yandex-team.ru>, Kevin Wolf
 <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>, Guillaume
 Vincke <guillaume.vincke@ovhcloud.com>
Subject: [PATCH v6 2/6] nbd: Store the AioContext in the client connection
Date: Wed, 30 Dec 2026 09:10:55 +0100
Message-ID: <20261230081059.506764-3-guillaume.vincke@ovhcloud.com>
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
x-ovh-tracer-id: 13594959900411904444
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTFjry9qsTfGRdtwPx3SNyWkQbx9zKxaY72Iat1rsleGGJWH7PNOoVQFsHEdW6H5joUEPWfhDOJDjcjqfp2VL7S67b+oXJzqNCGEiRRx/Cfs/lCxayvq5Uq2FkmCF5lW6QLtRfVODSVxpctXkT8yryRGd1Ocl3pzqUFFYME+K/K5ecPZz9poT55dmrrqIPkVN3a2fcUojE7Cl3PUgI3463u94gS4b5jmr1fkHlENTNOmtB7InwjwTw7+BTVoAmrq0Flk6u9er9vPjVVtHVpsJ5wkB5343atohywuo6D40ddUsEKiXSBncJPzBL4eADojFI4oRam6dH87uB+CQx0OL1Smaej7DzuMrypOpVFpL8OnXYzivZpqOLMOWVxklrAr21KmdlLVCCIu4KK0sflTwpBhKa5h2yfDflwWuyLEqxyy7N1eqhbgFfkEMi7Bmk63TBur7aIklDriShZtqrYEaRSS8A1w8dvkl2GqUDNCrSw9cxL1Rb3VP8UMMq0XnTgtIFNz/I/YkbyNt6iLt/KpxqzVkriDFgqLiq9KKR2MYmWyC/nS8v/TI7nSsz8877I5Fx5bj1UGy34uGZq3F3ctrMAKS/lAI/C3SGEPGf62vlwQLrZZPU4X1CmzP2ClGS0ASPk8E/81slxtztUZajX6bRhOarFfjzvlSwGVI4PhyWqBBw
DKIM-Signature: a=rsa-sha256; bh=H4420ZAsLgD44PjrF6MXZ64xE33d/jyiwxxDXjgosz8=; 
 c=relaxed/relaxed; d=ovhcloud.com; h=From; s=mailout;
 t=1798618283; v=1; 
 b=EyyTfc85/U8ZUJAW4/ZAkVnJE6xWQsqSK4MaKd6dy+Suj/HGi12JAul1QuMgwFPb6izhwN+N
 AzUeFZOgKYzcMFpYMscFOHm8ufgcygxedDVNvqMfEo4rWfl+0sj1fM1si/etYUajqpdOTsh55EF
 btoaQ0+Jna1dbysq+PfJ3QTU=
Received-SPF: pass client-ip=5.135.90.179;
 envelope-from=guillaume.vincke@ovhcloud.com; helo=2.mo15.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

At the moment, the NBDClientConnection has no way to access the
AioContext it runs in.

Store the AioContext in the NBDClientConnection struct. It will be used
to run the event handler that detects when the peer disconnects the
parked channel.

No functional change.

Signed-off-by: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
---
 include/block/nbd.h     |  4 ++++
 block/nbd.c             |  7 +++++++
 nbd/client-connection.c | 21 +++++++++++++++++++++
 3 files changed, 32 insertions(+)

diff --git a/include/block/nbd.h b/include/block/nbd.h
index b7a1a8ebbe..69ae18f216 100644
--- a/include/block/nbd.h
+++ b/include/block/nbd.h
@@ -504,6 +504,10 @@ NBDClientConnection *nbd_client_connection_new(const SocketAddress *saddr,
                                                const char *tlshostname);
 void nbd_client_connection_release(NBDClientConnection *conn);
 
+void nbd_client_connection_attach_aio_context(NBDClientConnection *conn,
+                                              AioContext *ctx);
+void nbd_client_connection_detach_aio_context(NBDClientConnection *conn);
+
 QIOChannel *coroutine_fn
 nbd_co_establish_connection(NBDClientConnection *conn, NBDExportInfo *info,
                             bool blocking, Error **errp);
diff --git a/block/nbd.c b/block/nbd.c
index 01f27db726..0208c1f290 100644
--- a/block/nbd.c
+++ b/block/nbd.c
@@ -2005,6 +2005,9 @@ static int nbd_open(BlockDriverState *bs, QDict *options, int flags,
                                         s->x_dirty_bitmap, s->tlscreds,
                                         s->tlshostname);
 
+    nbd_client_connection_attach_aio_context(s->conn,
+                                             bdrv_get_aio_context(bs));
+
     if (s->open_timeout) {
         nbd_client_connection_enable_retry(s->conn);
         open_timer_init(s, qemu_clock_get_ns(QEMU_CLOCK_REALTIME) +
@@ -2206,6 +2209,8 @@ static void nbd_attach_aio_context(BlockDriverState *bs,
      * the reconnect_delay_timer cannot be active here.
      */
     assert(!s->reconnect_delay_timer);
+
+    nbd_client_connection_attach_aio_context(s->conn, new_context);
 }
 
 static void nbd_detach_aio_context(BlockDriverState *bs)
@@ -2214,6 +2219,8 @@ static void nbd_detach_aio_context(BlockDriverState *bs)
 
     assert(!s->open_timer);
     assert(!s->reconnect_delay_timer);
+
+    nbd_client_connection_detach_aio_context(s->conn);
 }
 
 static BlockDriver bdrv_nbd = {
diff --git a/nbd/client-connection.c b/nbd/client-connection.c
index af92f607b8..3ab746045a 100644
--- a/nbd/client-connection.c
+++ b/nbd/client-connection.c
@@ -71,6 +71,12 @@ struct NBDClientConnection {
      * nbd_co_establish_connection() after yield()
      */
     Coroutine *wait_co;
+
+    /*
+     * @ctx is the context in which the connection runs its event handlers,
+     * NULL while detached.
+     */
+    AioContext *ctx;
 };
 
 /*
@@ -296,6 +302,21 @@ void nbd_client_connection_release(NBDClientConnection *conn)
     }
 }
 
+void nbd_client_connection_attach_aio_context(NBDClientConnection *conn,
+                                              AioContext *ctx)
+{
+    WITH_QEMU_LOCK_GUARD(&conn->mutex) {
+        conn->ctx = ctx;
+    }
+}
+
+void nbd_client_connection_detach_aio_context(NBDClientConnection *conn)
+{
+    WITH_QEMU_LOCK_GUARD(&conn->mutex) {
+        conn->ctx = NULL;
+    }
+}
+
 /* Called with conn->mutex held. */
 static QIOChannel *
 nbd_client_connection_take_channel(NBDClientConnection *conn,
-- 
2.43.0


