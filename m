Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D85B7606A682
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 08:12:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ovhcloud.com header.i=@ovhcloud.com header.a=rsa-sha256 header.s=mailout header.b=pu8QjNhX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiomY-0001zx-Nf; Wed, 30 Dec 2026 03:11:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xiomW-0001yX-Hg
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 03:11:36 -0500
Received: from 1.mo15.mail-out.ovh.net ([5.135.90.178])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xiomT-0004Hu-IH
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 03:11:36 -0500
Received: from DAGFR11EX3.OVH.local (unknown [10.109.254.242])
 by mo15.mail-out.ovh.net (Postfix) with ESMTPS id 4jzjT90PNZz45nG;
 Wed, 30 Dec 2026 08:11:25 +0000 (UTC)
Received: from ovhcloud.com (109.190.254.61) by DAGFR11EX3.OVH.local
 (172.16.2.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 09:11:24 +0100
From: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
To: <qemu-devel@nongnu.org>
CC: <qemu-block@nongnu.org>, Eric Blake <eblake@redhat.com>, Vladimir
 Sementsov-Ogievskiy <vsementsov@yandex-team.ru>, Kevin Wolf
 <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>, Guillaume
 Vincke <guillaume.vincke@ovhcloud.com>
Subject: [PATCH v6 5/6] nbd/client-connection: Fix client returning a closed
 channel
Date: Wed, 30 Dec 2026 09:10:58 +0100
Message-ID: <20261230081059.506764-6-guillaume.vincke@ovhcloud.com>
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
x-ovh-tracer-id: 13595522850334458300
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTFjry9qsTfGRdtwPx3SNyWkQbx9zKxaY72Iat1rsleGGJWH7PNOoVQFsHEdW6H5joUEPWfhDOJDjcjqfp2VL7S67b+oXJzqNCGEiRRx/Cfs/lCxayvq5Uq2FkmCF5lW6QLtRfVODSVxpctXkT8yryRGd1Ocl3pzqUFFYME+K/K5ecPZz9poT55dmrrqIPkVN3a2fcUojE7Cl3PUgI3463u94gS4b5jmr1fkHlENTNOmtB7InwjwTw7+BTVoAmrq0Flk6u9er9vPjVVtHVpsJ5wkB5343atohywuo6D40ddUsEKiXSBncJPzBL4eADojFI4oRam6dH87uB+CQx0OL1SmiNyUNcRv9dFl0eJN0aWaNUzJ2sFQ9oRb31qh14ZryfopV0dQMKtBAIFSv5AmHqmjLIRnsjkxtPSjDY1OV1h5eNu3n3faNGf3EwEJxQ/feARS4GBHLKBXg0xivbIrE2PavxFU/AkktVIO4PyPFW3irpr52S7LvSmpPwqoGyhcfZ7IHCGGYkn3ExJdFe3gmazzh7xj/EJuw1ZHCri6uB4WLj2afDVhRE/C03jDZKYBu/6mIq9qQe+hl01360/aHBM8a8MmTqHBPGrTgnvXucry6VBZx3ujqmZaE4e1ixiEQABdZlKy1+k7A/VwkoYfbXMf9iIKc4iiYOvQhxxebfCRlw
DKIM-Signature: a=rsa-sha256; bh=wO5ZwMWMEPOwWUPuyz8ho4f/dw6xibnIKa258mjSZAU=; 
 c=relaxed/relaxed; d=ovhcloud.com; h=From; s=mailout;
 t=1798618285; v=1; 
 b=pu8QjNhXlZTezQ6HXGq+szQOURbNHBmaQA3FGM1vfeTFY0Gv+F/B1yGKmw6pTgk5eiqBBpYZ
 +HufqpZOe1wz215PWZOswydz2xkGciyMHyjnDtSLSy/lwQ5jNR3cqy2kawL289U+/KgKxFzC4XE
 zZgs860XNdgRe86QUmQIUFDw=
Received-SPF: pass client-ip=5.135.90.178;
 envelope-from=guillaume.vincke@ovhcloud.com; helo=1.mo15.mail-out.ovh.net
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

When a server closes the connection after a successful handshake but
before running any operations, the channel returned by
nbd_co_establish_connection() is the closed one and the connect thread
is not started.

When configured with reconnect-delay=0 (the default), this situation
generates at least two I/O errors. The first one happens when trying to
issue an operation to the closed socket. The connect thread will be
started on the next request, which may happen long after, and will
create the second error as nbd_co_establish_connection() returns a NULL
channel.

Use qio_channel_set_aio_fd_handler() to watch the parked channel in the
AioContext of the node. An NBD server only sends data in reply to a
request, so the channel becoming readable means the peer is gone, and
the channel is dropped. If the read would block, as after a TLS record
with no data, the channel is kept.

A cancelled waiter may resume after the close handler dropped the
channel. Report the connection as closed in that case.

Signed-off-by: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
---
 nbd/client-connection.c | 68 +++++++++++++++++++++++++++++++++++++++--
 1 file changed, 66 insertions(+), 2 deletions(-)

diff --git a/nbd/client-connection.c b/nbd/client-connection.c
index 9be03bee0f..a3f7254568 100644
--- a/nbd/client-connection.c
+++ b/nbd/client-connection.c
@@ -71,6 +71,7 @@ struct NBDClientConnection {
     /* All further fields are accessed only under mutex */
     bool running; /* thread is running now */
     bool detached; /* thread is detached and should cleanup the state */
+    bool watching_close; /* close handler is installed on @sioc in @ctx */
 
     /*
      * wait_co: if non-NULL, which coroutine to wake in
@@ -142,6 +143,7 @@ NBDClientConnection *nbd_client_connection_new(const SocketAddress *saddr,
 
 static void nbd_client_connection_do_free(NBDClientConnection *conn)
 {
+    assert(!conn->watching_close);
     if (conn->sioc) {
         qio_channel_close(QIO_CHANNEL(conn->sioc), NULL);
         object_unref(OBJECT(conn->sioc));
@@ -161,6 +163,18 @@ static QIOChannel *nbd_client_connection_channel(NBDClientConnection *conn)
     return conn->ioc ?: QIO_CHANNEL(conn->sioc);
 }
 
+/* Called with conn->mutex held. */
+static void nbd_client_connection_unwatch_close(NBDClientConnection *conn)
+{
+    if (!conn->watching_close) {
+        return;
+    }
+
+    qio_channel_set_aio_fd_handler(nbd_client_connection_channel(conn),
+                                   conn->ctx, NULL, NULL, NULL, NULL);
+    conn->watching_close = false;
+}
+
 /* Called with conn->mutex held. */
 static void nbd_client_connection_drop_channel(NBDClientConnection *conn)
 {
@@ -169,6 +183,8 @@ static void nbd_client_connection_drop_channel(NBDClientConnection *conn)
     assert(conn->sioc);
     ioc = nbd_client_connection_channel(conn);
 
+    nbd_client_connection_unwatch_close(conn);
+
     qio_channel_close(ioc, NULL);
     object_unref(OBJECT(conn->ioc));
     object_unref(OBJECT(conn->sioc));
@@ -177,6 +193,41 @@ static void nbd_client_connection_drop_channel(NBDClientConnection *conn)
     conn->sioc = NULL;
 }
 
+static void nbd_client_connection_watch_close_cb(void *opaque)
+{
+    NBDClientConnection *conn = opaque;
+    QIOChannel *ioc;
+    char c;
+
+    WITH_QEMU_LOCK_GUARD(&conn->mutex) {
+        if (!conn->watching_close) {
+            return;
+        }
+
+        ioc = nbd_client_connection_channel(conn);
+        if (qio_channel_read(ioc, &c, 1, NULL) != QIO_CHANNEL_ERR_BLOCK) {
+            nbd_client_connection_drop_channel(conn);
+        }
+    }
+}
+
+/* Called with conn->mutex held. */
+static void nbd_client_connection_watch_close(NBDClientConnection *conn)
+{
+    /* Watch only a negotiated channel parked in a context. */
+    if (!conn->do_negotiation || conn->running || conn->detached ||
+        !conn->sioc || !conn->ctx) {
+        return;
+    }
+
+    assert(!conn->watching_close);
+    qio_channel_set_aio_fd_handler(nbd_client_connection_channel(conn),
+                                   conn->ctx,
+                                   nbd_client_connection_watch_close_cb,
+                                   NULL, NULL, conn);
+    conn->watching_close = true;
+}
+
 /*
  * Connect to @addr and do NBD negotiation if @info is not null. If @tlscreds
  * are given @outioc is returned. @outioc is provided only on success.  The call
@@ -299,6 +350,8 @@ static void *connect_thread_func(void *opaque)
     if (conn->wait_co) {
         aio_co_wake(conn->wait_co);
         conn->wait_co = NULL;
+    } else {
+        nbd_client_connection_watch_close(conn);
     }
     do_free = conn->detached;
 
@@ -346,6 +399,7 @@ void nbd_client_connection_attach_aio_context(NBDClientConnection *conn,
 {
     WITH_QEMU_LOCK_GUARD(&conn->mutex) {
         conn->ctx = ctx;
+        nbd_client_connection_watch_close(conn);
     }
 }
 
@@ -360,6 +414,8 @@ static void dec_and_kick_bh(void *opaque)
 void nbd_client_connection_detach_aio_context(NBDClientConnection *conn)
 {
     WITH_QEMU_LOCK_GUARD(&conn->mutex) {
+        nbd_client_connection_unwatch_close(conn);
+
         /* Complete the detach in the old context, after pending callbacks */
         qatomic_inc(&conn->detaches_in_flight);
         aio_bh_schedule_oneshot(conn->ctx, dec_and_kick_bh,
@@ -374,6 +430,8 @@ static QIOChannel *
 nbd_client_connection_take_channel(NBDClientConnection *conn,
                                    NBDExportInfo *info)
 {
+    nbd_client_connection_unwatch_close(conn);
+
     if (conn->do_negotiation) {
         memcpy(info, &conn->updated_info, sizeof(*info));
         if (conn->ioc) {
@@ -479,14 +537,20 @@ nbd_co_establish_connection(NBDClientConnection *conn, NBDExportInfo *info,
 
             return NULL;
         } else {
-            /* Thread finished. There must be either error or sioc */
-            assert(!conn->err != !conn->sioc);
+            /* Thread finished. Error, channel, or channel dropped on close */
+            assert(!(conn->err && conn->sioc));
 
             if (conn->err) {
                 error_propagate(errp, error_copy(conn->err));
                 return NULL;
             }
 
+            if (!conn->sioc) {
+                /* The close handler dropped the channel after a cancel */
+                error_setg(errp, "Connection closed by the server");
+                return NULL;
+            }
+
             return nbd_client_connection_take_channel(conn, info);
         }
     }
-- 
2.43.0


