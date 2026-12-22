Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A32606A33A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=hS/FcsI2;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=bvHxPwnZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=Qa9ACor7VVKjkvTD+7OSE/dpTxPtBRkAXnffSTrVEJI=; b=hS/FcsI2EpKNMlfU9qFz
	np5Wb6ikdLNc3ARWfMiU4qXuPizwFk/8AtdZ8zDesxwYZI+40XS2qT+St45sng2LNOfbrirJcYJRD
	Ej85AaSs2+4RAkimzi/LE6TJeCuFbeTs+BHu73tYN4WGSoC+t7lsb/p9L8HXuJ7Xb2BDvvd+JqhZG
	hsPTp7hrYtIPprRy182rxncOKUiEUNjeGU0yarksjJ3p5/xtg1MsZYLLH60q3XwiLTJGPS5NqIf5X
	RoKh2JqgtGVtVyQCAJjqyTh0UBPF7X6dBMJp6OW9eo953beLqnKtFyVzUpGeQInPfQN0IAnuVVcpR
	jqh26FM3ZhLJcQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg3Bl-0007YD-FK; Tue, 22 Dec 2026 11:58:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-2026122216475553840329ea000207e2-eIKOdl@rts-flowmailer.siemens.com>)
 id 1xg3Be-0007WE-JW
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 11:58:07 -0500
Received: from mta-64-225.siemens.flowmailer.net ([185.136.64.225])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-2026122216475553840329ea000207e2-eIKOdl@rts-flowmailer.siemens.com>)
 id 1xg3BY-00056g-6K
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 11:58:06 -0500
Received: by mta-64-225.siemens.flowmailer.net with ESMTPSA id
 2026122216475553840329ea000207e2 for <qemu-devel@nongnu.org>;
 Tue, 22 Dec 2026 17:47:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=Qa9ACor7VVKjkvTD+7OSE/dpTxPtBRkAXnffSTrVEJI=;
 b=bvHxPwnZ9mVZNyBI8rCQG1+W4wa7gH1/0hzIQYM9JWXlmQCZy6IAauR9YF34ldnoqJ7hO5
 GR/SnKoJzisNYLo0it8Ef3qFxrwCBszosVW8hOQ31eoiV3d0gVcd9RWmSM179IVEPoow2csT
 qTd2w9NCWYk8NEUqPU6T1xvFfSx3DPfnR3IgbNVtFrnQVP+yBo6gXYmcwmUTbMjGHcNC34ZR
 h19H4GdJ37fnIGvByqCRdI0gZ3/l8WHOnGXa1gOSJkzwTSNKSQVcy6FCWaRfcZvm4vSO4bDm
 fSTgpJQ9/400cZ/fb2uVQJCAXxL9ReUB1kf9w9pSeV8nfpzFUXFmJ05A==;
Date: Tue, 22 Dec 2026 17:47:43 +0100
Subject: [PATCH v4 14/18] net/slirp: add netdev-user-hostfwd-remove QMP command
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261222-adrianf-netdev-user-hostfwd-v4-14-77945ac042d8@siemens.com>
References: <20261222-adrianf-netdev-user-hostfwd-v4-0-77945ac042d8@siemens.com>
In-Reply-To: <20261222-adrianf-netdev-user-hostfwd-v4-0-77945ac042d8@siemens.com>
To: qemu-devel@nongnu.org
Cc: Samuel Thibault <samuel.thibault@ens-lyon.org>, 
 Jason Wang <jasowangio@gmail.com>, Eric Blake <eblake@redhat.com>, 
 Markus Armbruster <armbru@redhat.com>, 
 "Dr. David Alan Gilbert" <dave@treblig.org>, 
 Thomas Huth <th.huth+qemu@posteo.eu>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Adrian Freihofer <adrian.freihofer@siemens.com>
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
Received-SPF: pass client-ip=185.136.64.225;
 envelope-from=fm-1329275-2026122216475553840329ea000207e2-eIKOdl@rts-flowmailer.siemens.com;
 helo=mta-64-225.siemens.flowmailer.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.498,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Reply-to:  Adrian Freihofer <adrian.freihofer@siemens.com>
From:  Adrian Freihofer via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add netdev-user-hostfwd-remove as a stable, structured QMP equivalent
of the "hostfwd_remove" HMP command. It requires the netdev id, takes
the protocol and host address of the rule, as also returned by
query-netdev-user-hostfwd, and reports failures as QMP errors.

Unlike "hostfwd_remove", it can also remove rules that are bound to a Unix
domain socket.

Move slirp_remove_hostfwd_rule() and its helper out of the CONFIG_HMP
block, since the QMP command uses them as well.

AI-used-for: docs
Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>
Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 net/slirp.c   | 131 +++++++++++++++++++++++++++++++---------------------------
 qapi/net.json |  34 +++++++++++++++
 2 files changed, 105 insertions(+), 60 deletions(-)

diff --git a/net/slirp.c b/net/slirp.c
index f39bbd5283..bef8df9d2d 100644
--- a/net/slirp.c
+++ b/net/slirp.c
@@ -1105,6 +1105,66 @@ static int slirp_add_hostfwd_rule(SlirpState *s, NetdevUserHostFwd *fwd,
     return 0;
 }
 
+static bool slirp_hostfwd_host_equal(NetdevUserHostFwdProtocol protocol_a,
+                                     SocketAddress *a,
+                                     NetdevUserHostFwdProtocol protocol_b,
+                                     SocketAddress *b)
+{
+    SlirpHostFwdAddr addr_a, addr_b;
+    socklen_t len_a, len_b;
+
+    if (protocol_a != protocol_b ||
+        slirp_hostfwd_host_to_sockaddr(protocol_a, a, &addr_a, &len_a,
+                                       NULL) < 0 ||
+        slirp_hostfwd_host_to_sockaddr(protocol_b, b, &addr_b, &len_b,
+                                       NULL) < 0) {
+        return false;
+    }
+    return len_a == len_b && !memcmp(&addr_a, &addr_b, len_a);
+}
+
+static int slirp_remove_hostfwd_rule(SlirpState *s,
+                                     NetdevUserHostFwdProtocol protocol,
+                                     SocketAddress *host, Error **errp)
+{
+    SlirpHostFwdAddr host_addr;
+    socklen_t host_addr_size;
+    GSList *entry;
+    int err;
+
+    if (slirp_hostfwd_host_to_sockaddr(protocol, host, &host_addr,
+                                       &host_addr_size, errp) < 0) {
+        return -1;
+    }
+
+#if SLIRP_CHECK_VERSION(4, 5, 0)
+    err = slirp_remove_hostxfwd(s->slirp, &host_addr.sa, host_addr_size,
+            protocol == NETDEV_USER_HOST_FWD_PROTOCOL_UDP ?
+            SLIRP_HOSTFWD_UDP : 0);
+#else
+    err = slirp_remove_hostfwd(s->slirp,
+            protocol == NETDEV_USER_HOST_FWD_PROTOCOL_UDP,
+            host_addr.in.sin_addr, ntohs(host_addr.in.sin_port));
+#endif
+    if (err) {
+        error_setg(errp, "host forwarding rule not found");
+        return -1;
+    }
+
+    for (entry = s->hostfwds; entry; entry = entry->next) {
+        NetdevUserHostFwd *fwd = entry->data;
+
+        if (slirp_hostfwd_host_equal(fwd->protocol, fwd->host,
+                                     protocol, host)) {
+            s->hostfwds = g_slist_delete_link(s->hostfwds, entry);
+            qapi_free_NetdevUserHostFwd(fwd);
+            return 0;
+        }
+    }
+    warn_report("removed host forwarding rule was not tracked");
+    return 0;
+}
+
 static int slirp_hostfwd(SlirpState *s, const char *redir_str, Error **errp)
 {
     g_autoptr(NetdevUserHostFwd) fwd = slirp_parse_hostfwd(redir_str, errp);
@@ -1176,67 +1236,18 @@ NetdevUserHostFwd *qmp_netdev_user_hostfwd_add(const char *id,
     return QAPI_CLONE(NetdevUserHostFwd, g_slist_last(s->hostfwds)->data);
 }
 
+void qmp_netdev_user_hostfwd_remove(const char *id, bool has_protocol,
+                                    NetdevUserHostFwdProtocol protocol,
+                                    SocketAddress *host, Error **errp)
+{
+    SlirpState *s = slirp_find(id, errp);
+
+    if (s) {
+        slirp_remove_hostfwd_rule(s, protocol, host, errp);
+    }
+}
+
 #ifdef CONFIG_HMP
-static bool slirp_hostfwd_host_equal(NetdevUserHostFwdProtocol protocol_a,
-                                     SocketAddress *a,
-                                     NetdevUserHostFwdProtocol protocol_b,
-                                     SocketAddress *b)
-{
-    SlirpHostFwdAddr addr_a, addr_b;
-    socklen_t len_a, len_b;
-
-    if (protocol_a != protocol_b ||
-        slirp_hostfwd_host_to_sockaddr(protocol_a, a, &addr_a, &len_a,
-                                       NULL) < 0 ||
-        slirp_hostfwd_host_to_sockaddr(protocol_b, b, &addr_b, &len_b,
-                                       NULL) < 0) {
-        return false;
-    }
-    return len_a == len_b && !memcmp(&addr_a, &addr_b, len_a);
-}
-
-static int slirp_remove_hostfwd_rule(SlirpState *s,
-                                     NetdevUserHostFwdProtocol protocol,
-                                     SocketAddress *host, Error **errp)
-{
-    SlirpHostFwdAddr host_addr;
-    socklen_t host_addr_size;
-    GSList *entry;
-    int err;
-
-    if (slirp_hostfwd_host_to_sockaddr(protocol, host, &host_addr,
-                                       &host_addr_size, errp) < 0) {
-        return -1;
-    }
-
-#if SLIRP_CHECK_VERSION(4, 5, 0)
-    err = slirp_remove_hostxfwd(s->slirp, &host_addr.sa, host_addr_size,
-            protocol == NETDEV_USER_HOST_FWD_PROTOCOL_UDP ?
-            SLIRP_HOSTFWD_UDP : 0);
-#else
-    err = slirp_remove_hostfwd(s->slirp,
-            protocol == NETDEV_USER_HOST_FWD_PROTOCOL_UDP,
-            host_addr.in.sin_addr, ntohs(host_addr.in.sin_port));
-#endif
-    if (err) {
-        error_setg(errp, "host forwarding rule not found");
-        return -1;
-    }
-
-    for (entry = s->hostfwds; entry; entry = entry->next) {
-        NetdevUserHostFwd *fwd = entry->data;
-
-        if (slirp_hostfwd_host_equal(fwd->protocol, fwd->host,
-                                     protocol, host)) {
-            s->hostfwds = g_slist_delete_link(s->hostfwds, entry);
-            qapi_free_NetdevUserHostFwd(fwd);
-            return 0;
-        }
-    }
-    warn_report("removed host forwarding rule was not tracked");
-    return 0;
-}
-
 static SlirpState *slirp_lookup(MonitorHMP *hmp, const char *id)
 {
     Error *err = NULL;
diff --git a/qapi/net.json b/qapi/net.json
index b659d0a501..9be0e10b68 100644
--- a/qapi/net.json
+++ b/qapi/net.json
@@ -1570,3 +1570,37 @@
   'data': { 'id': 'str', 'hostfwd': 'NetdevUserHostFwd' },
   'returns': 'NetdevUserHostFwd',
   'if': 'CONFIG_SLIRP' }
+
+##
+# @netdev-user-hostfwd-remove:
+#     Remove a host forwarding rule from a user mode network backend.
+#     This is the structured equivalent of the "hostfwd_remove" HMP
+#     command.
+#
+# @id: the netdev id of the backend
+#
+# @protocol: the protocol of the rule to remove.  Default is tcp.
+#
+# @host: the host address of the rule to remove.  It has to match the
+#     host address reported by @query-netdev-user-hostfwd.
+#
+# Errors:
+#     - If @id is not the netdev id of a user mode network backend
+#     - If there is no rule with this protocol and host address
+#
+# Since: 12.0
+#
+# .. qmp-example::
+#
+#     -> { "execute": "netdev-user-hostfwd-remove",
+#          "arguments": { "id": "net0",
+#                         "host": { "type": "inet",
+#                                   "host": "127.0.0.1",
+#                                   "port": "2222" } } }
+#     <- { "return": {} }
+##
+{ 'command': 'netdev-user-hostfwd-remove',
+  'data': { 'id': 'str',
+            '*protocol': 'NetdevUserHostFwdProtocol',
+            'host': 'SocketAddress' },
+  'if': 'CONFIG_SLIRP' }

-- 
2.56.1


