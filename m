Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D41E606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 17:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=XBt3/+A+;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=a5qG+4ED
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=r+GbrVGAr94pQmZna8fGqeZ+iQTIkhRwLesyRHeZNiU=; b=XBt3/+A+WhnrLzgJ57ic
	VdmjDGGu4xh3zmjkBGjckfBOHnUjx9mhwK134OqfBSvoIQ+66H9OhB9ruSMD6pthbR+t5xROkIoy+
	3KZqudg0Gbh1PKivwnBiixROQpgOcgEG7shjYX8VqYCCD5/NOXpYXln2pTqsRAYIC9HhDHGgZ8sVc
	yBJsLO1W68fU2ovfw5qH5I/LI8KaBBaFsxfbdtungIYvWCgeCne9rDLqy1kXIhEPb7vhLY+0aTX1B
	bFIwlMBbWXIIJktI0fBVZQLkrEuuk1Ljf5pzvHlpC4rZ5W+stOZegASmaVSyWkAtv5XDXNDp6mfgv
	yAJXJ5Kh7T/sDw==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg3C2-0007jU-8k; Tue, 22 Dec 2026 11:58:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-202612221647553214390474000207ee-caaFtP@rts-flowmailer.siemens.com>)
 id 1xg3Be-0007Vx-At
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 11:58:06 -0500
Received: from mta-64-228.siemens.flowmailer.net ([185.136.64.228])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-202612221647553214390474000207ee-caaFtP@rts-flowmailer.siemens.com>)
 id 1xg3BY-00055w-2m
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 11:58:05 -0500
Received: by mta-64-228.siemens.flowmailer.net with ESMTPSA id
 202612221647553214390474000207ee for <qemu-devel@nongnu.org>;
 Tue, 22 Dec 2026 17:47:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=r+GbrVGAr94pQmZna8fGqeZ+iQTIkhRwLesyRHeZNiU=;
 b=a5qG+4ED9wSRgDEAr51EHewb2cgORTteimvF791Jpw6J6S2yXuQSj72BM54CcurbKvaJEY
 ULaGbpcCEx/BPnrtkMqczvc+NpwZedqqHT1KfhyyP5a1BfhjHRGAwzpQYxinDyRxZtC1QeoR
 MAf+LLybLj0JHd/nEFxK69Os2Zid3F8bAN8gXeolKzXFYsfAMswrmUNGcOGD/1GjAIXGIleE
 a9XhrkCMAKlqkftWBNCSNeNvyPbK5zMygW5ifj4eIh0+Gr3NHIYCDHx7TMv9taJwSUUN7xGL
 e6BEyG3AUaOl+lDs9P7wXLzVNl/XN6Je0TzboK1Me5EvukdeQeyQk2LQ==;
Date: Tue, 22 Dec 2026 17:47:41 +0100
Subject: [PATCH v4 12/18] net/slirp: add query-netdev-user-hostfwd QMP command
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261222-adrianf-netdev-user-hostfwd-v4-12-77945ac042d8@siemens.com>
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
Received-SPF: pass client-ip=185.136.64.228;
 envelope-from=fm-1329275-202612221647553214390474000207ee-caaFtP@rts-flowmailer.siemens.com;
 helo=mta-64-228.siemens.flowmailer.net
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

The only way for a management application to learn which host
forwarding rules a user mode network backend has is to parse the human
readable connection table returned by "info usernet" or
x-query-usernet. The latter is explicitly unstable and meant for
debugging.

Add query-netdev-user-hostfwd, which returns the active host forwarding
rules of all, or of one given, user mode network backend as structured
NetdevUserHostFwd data.

Move slirp_find() out of the CONFIG_HMP block, since the QMP command
uses it as well.

AI-used-for: docs
Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>
Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 net/slirp.c   | 63 +++++++++++++++++++++++++++++++++++++++++++++--------------
 qapi/net.json | 59 ++++++++++++++++++++++++++++++++++++++++++++++++++++---
 2 files changed, 104 insertions(+), 18 deletions(-)

diff --git a/net/slirp.c b/net/slirp.c
index 3dff71bbbb..ceb707a5d1 100644
--- a/net/slirp.c
+++ b/net/slirp.c
@@ -1115,6 +1115,54 @@ static int slirp_hostfwd(SlirpState *s, const char *redir_str, Error **errp)
     return slirp_add_hostfwd_rule(s, fwd, errp);
 }
 
+static SlirpState *slirp_find(const char *id, Error **errp)
+{
+    NetClientState *nc = qemu_find_netdev(id);
+
+    if (!nc) {
+        error_setg(errp, "unrecognized netdev id '%s'", id);
+        return NULL;
+    }
+    if (strcmp(nc->model, "user")) {
+        error_setg(errp, "invalid device specified");
+        return NULL;
+    }
+    return DO_UPCAST(SlirpState, nc, nc);
+}
+
+NetdevUserHostFwdInfoList *qmp_query_netdev_user_hostfwd(const char *id,
+                                                         Error **errp)
+{
+    g_autoptr(NetdevUserHostFwdInfoList) head = NULL;
+    NetdevUserHostFwdInfoList **tail = &head;
+    SlirpState *s;
+
+    if (id && !slirp_find(id, errp)) {
+        return NULL;
+    }
+
+    QTAILQ_FOREACH(s, &slirp_stacks, entry) {
+        NetdevUserHostFwdInfo *info;
+        NetdevUserHostFwdList **fwd_tail;
+        GSList *entry;
+
+        if (id && strcmp(id, s->nc.name)) {
+            continue;
+        }
+
+        info = g_new0(NetdevUserHostFwdInfo, 1);
+        QAPI_LIST_APPEND(tail, info);
+        info->id = g_strdup(s->nc.name);
+        fwd_tail = &info->hostfwd;
+        for (entry = s->hostfwds; entry; entry = entry->next) {
+            NetdevUserHostFwd *rule = entry->data;
+
+            QAPI_LIST_APPEND(fwd_tail, QAPI_CLONE(NetdevUserHostFwd, rule));
+        }
+    }
+    return g_steal_pointer(&head);
+}
+
 #ifdef CONFIG_HMP
 static bool slirp_hostfwd_host_equal(NetdevUserHostFwdProtocol protocol_a,
                                      SocketAddress *a,
@@ -1176,21 +1224,6 @@ static int slirp_remove_hostfwd_rule(SlirpState *s,
     return 0;
 }
 
-static SlirpState *slirp_find(const char *id, Error **errp)
-{
-    NetClientState *nc = qemu_find_netdev(id);
-
-    if (!nc) {
-        error_setg(errp, "unrecognized netdev id '%s'", id);
-        return NULL;
-    }
-    if (strcmp(nc->model, "user")) {
-        error_setg(errp, "invalid device specified");
-        return NULL;
-    }
-    return DO_UPCAST(SlirpState, nc, nc);
-}
-
 static SlirpState *slirp_lookup(MonitorHMP *hmp, const char *id)
 {
     Error *err = NULL;
diff --git a/qapi/net.json b/qapi/net.json
index 2476920e52..6087831c5e 100644
--- a/qapi/net.json
+++ b/qapi/net.json
@@ -1457,9 +1457,11 @@
 # @host: the host address to bind to.  Only types inet and unix are
 #     supported, the latter only with protocol tcp.  For type inet,
 #     host and port must be numeric.  An empty host means all host
-#     IPv4 addresses, and port "0" lets the host pick a free port.
-#     The optional members of InetSocketAddress and UnixSocketAddress
-#     are not supported, except for numeric.
+#     IPv4 addresses, and port "0" lets the host pick a free port,
+#     which @query-netdev-user-hostfwd reports if QEMU is built with
+#     libslirp 4.10 or later, and reports as "0" otherwise.  The
+#     optional members of InetSocketAddress and UnixSocketAddress are
+#     not supported, except for numeric.
 #
 #     A relative path of type unix is made absolute against the
 #     working directory of QEMU when the rule is added or removed.
@@ -1476,3 +1478,54 @@
             'host': 'SocketAddress',
             'guest': 'InetSocketAddressBase' },
   'if': 'CONFIG_SLIRP' }
+
+##
+# @NetdevUserHostFwdInfo:
+#     Host forwarding rules of a user mode network backend.
+#
+# @id: the netdev id of the backend
+#
+# @hostfwd: the active host forwarding rules
+#
+# Since: 12.0
+##
+{ 'struct': 'NetdevUserHostFwdInfo',
+  'data': { 'id': 'str', 'hostfwd': ['NetdevUserHostFwd'] },
+  'if': 'CONFIG_SLIRP' }
+
+##
+# @query-netdev-user-hostfwd:
+#     Query the host forwarding rules of user mode network backends.
+#
+#     This includes the rules set up with the "hostfwd" option of
+#     "-netdev user" as well as the rules added at run time.  The host
+#     address and port of TCP and UDP rules are the ones the rule is
+#     effectively bound to, and the guest address is the one the rule
+#     forwards to, also if it was left empty.
+#
+# @id: only query the backend with this netdev id.  Default is to
+#     query all user mode network backends.
+#
+# Returns: the host forwarding rules of each user mode network backend
+#
+# Errors:
+#     - If @id is not the netdev id of a user mode network backend
+#
+# Since: 12.0
+#
+# .. qmp-example::
+#
+#     -> { "execute": "query-netdev-user-hostfwd" }
+#     <- { "return": [
+#            { "id": "net0",
+#              "hostfwd": [
+#                { "protocol": "tcp",
+#                  "host": { "type": "inet", "host": "127.0.0.1",
+#                            "port": "2222" },
+#                  "guest": { "host": "10.0.2.15",
+#                             "port": "22" } } ] } ] }
+##
+{ 'command': 'query-netdev-user-hostfwd',
+  'data': { '*id': 'str' },
+  'returns': ['NetdevUserHostFwdInfo'],
+  'if': 'CONFIG_SLIRP' }

-- 
2.56.1


