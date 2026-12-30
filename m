Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C6B606A68D
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 08:13:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ovhcloud.com header.i=@ovhcloud.com header.a=rsa-sha256 header.s=mailout header.b=KpJxK9Si
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiomZ-000201-9O; Wed, 30 Dec 2026 03:11:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xiomX-0001yq-M6
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 03:11:37 -0500
Received: from 1.mo508.mail-out.ovh.net ([5.135.90.176])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xiomT-00045n-GG
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 03:11:37 -0500
Received: from DAGFR11EX3.OVH.local (unknown [10.110.43.203])
 by mo508.mail-out.ovh.net (Postfix) with ESMTPS id 4jzjT7722fz7xXZ;
 Wed, 30 Dec 2026 08:11:23 +0000 (UTC)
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
Subject: [PATCH v6 3/6] nbd/client-connection: Hand over a non-blocking channel
Date: Wed, 30 Dec 2026 09:10:56 +0100
Message-ID: <20261230081059.506764-4-guillaume.vincke@ovhcloud.com>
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
x-ovh-tracer-id: 13595241377271398844
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTFMPXU0f7l3IA/z16RFlg727Eiu2oQqNZF+3Eftp2oakItN0vgXdENlh/oZmQzXbgWzLncP7DjwRKuwUF2XDzgbVBgFJn8fM4LUeyakz5Buwug+2yPIPYVn83T194FTTI/ciPZSeBC5hH64383bmTvlYlBt2U/5sK7QnGPqW9iOKdtV6OAowfdxqBroV/bs7GInORRI2jZmMdp1tp4bX9+jTBJg0IptuBL8B4HdrQN/hrNX8SvjJtgED437JuYVZI6/b+9dZukkGbVD/Ai/Zzhs5dTbkI+lzzHcRvK6yOsnOh1TKw50ZktWJEqyLx1bIifJ4fOdIbIqBceDuCeI0aV7NWi3Gnn/ckjseIZcReBOqms8iW+cudyvoRg0/Run/X5q/bZuhvk7Ur0HbzA36TrHF/b6mC1tjSMjO+pcStVYhbeO9aC+7pyRnZZv10cY6t1wuQtl8EsIrI7vC80oIje6YRyY0nhFiwUIlT0zSUmXeoWdHVXD2Os5/PMq0Blz2T8+CNtxdFCCdcbK5BBvrFAf8U5J/biv3VLtwW6u3HLE4LKXKiazQfAmrKOWziSlh1XkJmyrBKmUD7OUzvvcUli8S4EUzBjARzVQ71JELcmaM2n2C1UAURqAhXDzFU8cUzbxMj4813/cTkF8AwczVsEktAlcEkmFwSY9d0YH6ES7BA
DKIM-Signature: a=rsa-sha256; bh=VcufcM0Qqo3SmuAh9adSRqTkDcU5PmmMmm4PprqVAls=; 
 c=relaxed/relaxed; d=ovhcloud.com; h=From; s=mailout;
 t=1798618284; v=1; 
 b=KpJxK9SiapStKSKvuZngvZeNu5ywCbXMEF0ORmCmO5SvsPl9oFWVjgKP5q8PCwxSyD7w7UOT
 I4SJ5gf6okWWuIGrm14ju8hajqAvcvNKtT3vjKmTpL4gqCsYmILTgGp5l09buTcheOTscgQByhG
 bk817p4CFCODd1BBF7C3fXbU=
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Set the channel to non-blocking mode in the connect thread, right after
the connection is established, and document that
nbd_co_establish_connection() returns a non-blocking channel.

No functional change as the only caller already sets the channel
non-blocking after picking it up.

This prepares for a later patch, which reads from the parked channel in
the event loop.

Signed-off-by: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
---
 nbd/client-connection.c | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/nbd/client-connection.c b/nbd/client-connection.c
index 3ab746045a..0e46852a4e 100644
--- a/nbd/client-connection.c
+++ b/nbd/client-connection.c
@@ -149,6 +149,28 @@ static void nbd_client_connection_do_free(NBDClientConnection *conn)
     g_free(conn);
 }
 
+/* Called with conn->mutex held. */
+static QIOChannel *nbd_client_connection_channel(NBDClientConnection *conn)
+{
+    return conn->ioc ?: QIO_CHANNEL(conn->sioc);
+}
+
+/* Called with conn->mutex held. */
+static void nbd_client_connection_drop_channel(NBDClientConnection *conn)
+{
+    QIOChannel *ioc;
+
+    assert(conn->sioc);
+    ioc = nbd_client_connection_channel(conn);
+
+    qio_channel_close(ioc, NULL);
+    object_unref(OBJECT(conn->ioc));
+    object_unref(OBJECT(conn->sioc));
+
+    conn->ioc = NULL;
+    conn->sioc = NULL;
+}
+
 /*
  * Connect to @addr and do NBD negotiation if @info is not null. If @tlscreds
  * are given @outioc is returned. @outioc is provided only on success.  The call
@@ -237,6 +259,13 @@ static void *connect_thread_func(void *opaque)
         error_free(conn->err);
         conn->err = local_err;
 
+        if (ret == 0 &&
+            !qio_channel_set_blocking(nbd_client_connection_channel(conn),
+                                      false, &conn->err)) {
+            nbd_client_connection_drop_channel(conn);
+            ret = -1;
+        }
+
         if (ret < 0) {
             object_unref(OBJECT(conn->sioc));
             conn->sioc = NULL;
@@ -353,6 +382,8 @@ nbd_client_connection_take_channel(NBDClientConnection *conn,
  * nbd_co_establish_connection(). "IN" fields of info as well as related only to
  * nbd_receive_export_list() would be zero (see description of NBDExportInfo in
  * include/block/nbd.h).
+ *
+ * On success, returns a channel in non-blocking mode.
  */
 QIOChannel *coroutine_fn
 nbd_co_establish_connection(NBDClientConnection *conn, NBDExportInfo *info,
-- 
2.43.0


