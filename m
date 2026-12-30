Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B050F606A682
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 08:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ovhcloud.com header.i=@ovhcloud.com header.a=rsa-sha256 header.s=mailout header.b=mphRSf5E
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiomc-000232-Vb; Wed, 30 Dec 2026 03:11:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xioma-00021g-IH
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 03:11:40 -0500
Received: from 2.mo15.mail-out.ovh.net ([5.135.90.179])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xiomU-00040E-HR
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 03:11:40 -0500
Received: from DAGFR11EX3.OVH.local (unknown [10.110.54.119])
 by mo15.mail-out.ovh.net (Postfix) with ESMTPS id 4jzjT70qb1z3xdL;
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
Subject: [PATCH v6 1/6] nbd/client-connection: Factor out channel hand-over
Date: Wed, 30 Dec 2026 09:10:54 +0100
Message-ID: <20261230081059.506764-2-guillaume.vincke@ovhcloud.com>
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
x-ovh-tracer-id: 13594959902924489148
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTFjry9qsTfGRdtwPx3SNyWkQbx9zKxaY72Iat1rsleGGJWH7PNOoVQFsHEdW6H5joUEPWfhDOJDjcjqfp2VL7S67b+oXJzqNCGEiRRx/Cfs/lCxayvq5Uq2FkmCF5lW6QLtRfVODSVxpctXkT8yryRGd1Ocl3pzqUFFYME+K/K5ecPZz9poT55dmrrqIPkVN3a2fcUojE7Cl3PUgI3463u94gS4b5jmr1fkHlENTNOmtB7InwjwTw7+BTVoAmrq0Flk6u9er9vPjVVtHVpsJ5wkB5343atohywuo6D40ddUsEKiXSBncJPzBL4eADojFI4oRam6dH87uB+CQx0OL1Smaej7DzuMrypOpVFpL8OnXYzivZpqOLMOWVxklrAr21KmdlLVCCIu4KK0sflTwpBhKa5h2yfDflwWuyLEqxyy7N1eqhbgFfkEMi7Bmk63TBur7aIklDriShZtqrYEaRSS8A1w8dvkl2GqUDNCrSw9cxL1Rb3VP8UMMq0XnTgtIFNz/I/YkbyNt6iLt/KpxqzVkriDFgqLiq9KKR2MYmWyC/nS8v/TI7nSsz8877I5Fx5bj1UGy34uGZq3F3ctrMAKS/lAI/C3SGEPGf62vlwQLrZZPU4X1CmzP2ClGS0ASPk8E/81slxtztUZajX6bRhOarFfjzvlSwGVI4PhyWqBBw
DKIM-Signature: a=rsa-sha256; bh=I8PeXKm2RLKV0NwH7HdL1Tf2PTE4N8PzWjloSpmy2nY=; 
 c=relaxed/relaxed; d=ovhcloud.com; h=From; s=mailout;
 t=1798618283; v=1; 
 b=mphRSf5EuilNzDygCb+xZvjOKGibG4iTam1Nb84x4+hO6P/1cYdVZ2KEJ/PDc9pWVs3skaXY
 ICZHXoV7XdXlvxG6lpFkfd0MulW9G8CqfDvZ0jqpFN0lhiy7XtEbEBF4H9oWLErSyPLtjE/roDj
 QSJGmSkTKb0jUappQOltGLxs=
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

Move the duplicated channel hand-over code of
nbd_co_establish_connection() to nbd_client_connection_take_channel().
This will ease readability in a later patch of the series.

No functional change.

Signed-off-by: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
Reviewed-by: Eric Blake <eblake@redhat.com>
---
 nbd/client-connection.c | 51 +++++++++++++++++++----------------------
 1 file changed, 23 insertions(+), 28 deletions(-)

diff --git a/nbd/client-connection.c b/nbd/client-connection.c
index 231164766e..af92f607b8 100644
--- a/nbd/client-connection.c
+++ b/nbd/client-connection.c
@@ -296,6 +296,27 @@ void nbd_client_connection_release(NBDClientConnection *conn)
     }
 }
 
+/* Called with conn->mutex held. */
+static QIOChannel *
+nbd_client_connection_take_channel(NBDClientConnection *conn,
+                                   NBDExportInfo *info)
+{
+    if (conn->do_negotiation) {
+        memcpy(info, &conn->updated_info, sizeof(*info));
+        if (conn->ioc) {
+            /* TLS channel now has own reference to parent */
+            object_unref(OBJECT(conn->sioc));
+            conn->sioc = NULL;
+
+            return g_steal_pointer(&conn->ioc);
+        }
+    }
+
+    assert(!conn->ioc);
+
+    return QIO_CHANNEL(g_steal_pointer(&conn->sioc));
+}
+
 /*
  * Get a new connection in context of @conn:
  *   if the thread is running, wait for completion
@@ -332,20 +353,7 @@ nbd_co_establish_connection(NBDClientConnection *conn, NBDExportInfo *info,
         if (!conn->running) {
             if (conn->sioc) {
                 /* Previous attempt finally succeeded in background */
-                if (conn->do_negotiation) {
-                    memcpy(info, &conn->updated_info, sizeof(*info));
-                    if (conn->ioc) {
-                        /* TLS channel now has own reference to parent */
-                        object_unref(OBJECT(conn->sioc));
-                        conn->sioc = NULL;
-
-                        return g_steal_pointer(&conn->ioc);
-                    }
-                }
-
-                assert(!conn->ioc);
-
-                return QIO_CHANNEL(g_steal_pointer(&conn->sioc));
+                return nbd_client_connection_take_channel(conn, info);
             }
 
             conn->running = true;
@@ -404,20 +412,7 @@ nbd_co_establish_connection(NBDClientConnection *conn, NBDExportInfo *info,
                 return NULL;
             }
 
-            if (conn->do_negotiation) {
-                memcpy(info, &conn->updated_info, sizeof(*info));
-                if (conn->ioc) {
-                    /* TLS channel now has own reference to parent */
-                    object_unref(OBJECT(conn->sioc));
-                    conn->sioc = NULL;
-
-                    return g_steal_pointer(&conn->ioc);
-                }
-            }
-
-            assert(!conn->ioc);
-
-            return QIO_CHANNEL(g_steal_pointer(&conn->sioc));
+            return nbd_client_connection_take_channel(conn, info);
         }
     }
 
-- 
2.43.0


