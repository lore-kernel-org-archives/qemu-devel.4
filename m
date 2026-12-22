Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78127606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 17:01:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=Mvc2ilhG;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=P2Stmo9n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=HZVopVNjAoRcgRQtt8EqEYZUwWmUYvFAMYrtBJaERCk=; b=Mvc2ilhGDcPp84Vx5UtW
	7AjhYgD+H1c8z5mDQTn+JC0SPVmqCeay8BxnHCtXSVoAZkGqEapYfdSzN757W26CXKa4Vhu77+rcq
	aEyhecLlcaKgYbcFOm3AitlZlpjTe+e2/P+eS9fDpappJk+V75YfIOvVY5Ox+kbSsk9WqSgmWvQDP
	gonM4tNoQO1zPpOl3BAj7ySqI+mTOYFiHuym5q2DMGWxgJxlJNEEkpf0WV5t1Y7wXaROurtArXg88
	6jDkstnSng8Yec/ouCfDPO/0/EtJONbgsbkO0MUIk1sn09iC9qjAXjGT/QF2jvY5M2MfDq/CIiuuk
	QovgBv9VT3M5UQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg3CR-0008Mm-N9; Tue, 22 Dec 2026 11:58:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-202612221647559bb219beb9000207db-w3QsTX@rts-flowmailer.siemens.com>)
 id 1xg3Bg-0007X8-4C
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 11:58:11 -0500
Received: from mta-65-227.siemens.flowmailer.net ([185.136.65.227])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-202612221647559bb219beb9000207db-w3QsTX@rts-flowmailer.siemens.com>)
 id 1xg3Be-0004x6-7q
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 11:58:07 -0500
Received: by mta-65-227.siemens.flowmailer.net with ESMTPSA id
 202612221647559bb219beb9000207db for <qemu-devel@nongnu.org>;
 Tue, 22 Dec 2026 17:47:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=HZVopVNjAoRcgRQtt8EqEYZUwWmUYvFAMYrtBJaERCk=;
 b=P2Stmo9nlSsxtB1xO9aQm9vMJ7LLJqQuceILC8+WO6lE/H3XnyW1ksClPG+xKUXcjX8+s8
 CTs3bXoLB0mev95f099//NyM8vkDjWRCkO319eDbJq3+hRx3r5WM8xODvSQ6lvDDXsYRF607
 Tz85YKmi9ygtyMT0MaDRfz10GZxuEw1XcWhkmBDjX3MfJGg2y7ggDP4SG47kTvSKUKBLAcu6
 9m4btLHOsykUvodkImQzc80ce7sVA/si0J/F8wvlfS9zEW45n7ATBUjAV8kzOVJCJeJHk9tS
 sp1qX7le2FCqlxChkDzxeIzs5fI9X/eGLspoOeEwzfst4+sgcz8ru14w==;
Date: Tue, 22 Dec 2026 17:47:42 +0100
Subject: [PATCH v4 13/18] net/slirp: add netdev-user-hostfwd-add QMP
 command
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261222-adrianf-netdev-user-hostfwd-v4-13-77945ac042d8@siemens.com>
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
Received-SPF: pass client-ip=185.136.65.227;
 envelope-from=fm-1329275-202612221647559bb219beb9000207db-w3QsTX@rts-flowmailer.siemens.com;
 helo=mta-65-227.siemens.flowmailer.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.498,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_PASS=-0.001,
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
Reply-to:  Adrian Freihofer <adrian.freihofer@siemens.com>
From:  Adrian Freihofer via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Host forwarding rules of a user mode network backend can only be added
at run time with the "hostfwd_add" HMP command. It takes the rule as
a string, implicitly picks the first backend when no netdev id is given
and reports errors as free form text that does not even distinguish
success from failure.

Add netdev-user-hostfwd-add as a stable, structured QMP equivalent. It
requires the netdev id, takes the rule as NetdevUserHostFwd, as also
returned by query-netdev-user-hostfwd, and reports failures as QMP
errors. On success, it returns the rule as added. With libslirp 4.10 or
later this includes the host port picked for a host port of 0.

This enables management applications to let QEMU bind the host ports
itself and fall back to another port if the preferred one is in use,
instead of probing for free ports before starting QEMU, which is racy.

AI-used-for: docs
Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>
Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 net/slirp.c   | 13 +++++++++++++
 qapi/net.json | 41 +++++++++++++++++++++++++++++++++++++++++
 2 files changed, 54 insertions(+)

diff --git a/net/slirp.c b/net/slirp.c
index ceb707a5d1..f39bbd5283 100644
--- a/net/slirp.c
+++ b/net/slirp.c
@@ -1163,6 +1163,19 @@ NetdevUserHostFwdInfoList *qmp_query_netdev_user_hostfwd(const char *id,
     return g_steal_pointer(&head);
 }
 
+NetdevUserHostFwd *qmp_netdev_user_hostfwd_add(const char *id,
+                                               NetdevUserHostFwd *hostfwd,
+                                               Error **errp)
+{
+    SlirpState *s = slirp_find(id, errp);
+
+    if (!s || slirp_add_hostfwd_rule(s, hostfwd, errp) < 0) {
+        return NULL;
+    }
+    /* slirp_add_hostfwd_rule() appends the rule as added */
+    return QAPI_CLONE(NetdevUserHostFwd, g_slist_last(s->hostfwds)->data);
+}
+
 #ifdef CONFIG_HMP
 static bool slirp_hostfwd_host_equal(NetdevUserHostFwdProtocol protocol_a,
                                      SocketAddress *a,
diff --git a/qapi/net.json b/qapi/net.json
index 6087831c5e..b659d0a501 100644
--- a/qapi/net.json
+++ b/qapi/net.json
@@ -1529,3 +1529,44 @@
   'data': { '*id': 'str' },
   'returns': ['NetdevUserHostFwdInfo'],
   'if': 'CONFIG_SLIRP' }
+
+##
+# @netdev-user-hostfwd-add:
+#     Add a host forwarding rule to a user mode network backend.  This
+#     is the structured equivalent of the "hostfwd_add" HMP command.
+#
+# @id: the netdev id of the backend
+#
+# @hostfwd: the rule to add
+#
+# Returns: the rule as added, with the host address and port of TCP
+#     and UDP rules it is effectively bound to, as
+#     @query-netdev-user-hostfwd reports them
+#
+# Errors:
+#     - If @id is not the netdev id of a user mode network backend
+#     - If the rule is invalid
+#     - If the host endpoint cannot be set up, e.g. because the host
+#       port is already in use
+#
+# Since: 12.0
+#
+# .. qmp-example::
+#
+#     -> { "execute": "netdev-user-hostfwd-add",
+#          "arguments": { "id": "net0",
+#                         "hostfwd": {
+#                           "host": { "type": "inet",
+#                                     "host": "127.0.0.1",
+#                                     "port": "0" },
+#                           "guest": { "host": "", "port": "22" } } } }
+#     <- { "return": {
+#            "protocol": "tcp",
+#            "host": { "type": "inet", "host": "127.0.0.1",
+#                      "port": "40123" },
+#            "guest": { "host": "10.0.2.15", "port": "22" } } }
+##
+{ 'command': 'netdev-user-hostfwd-add',
+  'data': { 'id': 'str', 'hostfwd': 'NetdevUserHostFwd' },
+  'returns': 'NetdevUserHostFwd',
+  'if': 'CONFIG_SLIRP' }

-- 
2.56.1


