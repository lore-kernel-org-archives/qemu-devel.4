Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 755D3606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 17:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=LOpzuTjY;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=DRTgyiHd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=vb/RaLxmv8c9MigYEX/Y7AG+3yeNKo9U2MBlhmYkmoo=; b=LOpzuTjYJsR8ypupOcdA
	LkJnqJkeCfF41Lnnqa7qRqbO0tIlczpgevM2zF+RrKwcWSRooOZNufVvRmuEmAvqqbJsDMwpouFPw
	4ejfdT/oGlQmWQoonhOhb4emmbL5SiMofxWA+CNpWiGjL7LE/9yoeJVOgcfTWp3zcEZprD+oEXOxj
	8kVBxw1aDepZ2UVYYlbjKFBSPhbQ9LSzoNreoOlO5Gjpf8QKpQpMmsTTMNuv0mDhvuUxjVGzmBCgZ
	fESdAGgpUcQeU29bpFoYSpsmlQPzhj6mFJdwYsJ2u7+fc2rWxakaV9T8gclvE0BvUa/UsnTB2cMHN
	hgW+9yEEhOv78g==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg3CP-000898-M3; Tue, 22 Dec 2026 11:58:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-2026122216475662ba24e28100020772-jOcraf@rts-flowmailer.siemens.com>)
 id 1xg3Be-0007WI-LK
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 11:58:07 -0500
Received: from mta-64-225.siemens.flowmailer.net ([185.136.64.225])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-2026122216475662ba24e28100020772-jOcraf@rts-flowmailer.siemens.com>)
 id 1xg3BY-0005AH-G9
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 11:58:06 -0500
Received: by mta-64-225.siemens.flowmailer.net with ESMTPSA id
 2026122216475662ba24e28100020772 for <qemu-devel@nongnu.org>;
 Tue, 22 Dec 2026 17:47:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=vb/RaLxmv8c9MigYEX/Y7AG+3yeNKo9U2MBlhmYkmoo=;
 b=DRTgyiHdIhRO1yOK/wbH+eemiglAOx+jevHsdhCvNSgaepAOw8Ee6FkxG6jbLVIdvH+T6t
 ot8g4z/EalpKzpf1+QLXY2OafdS9M6NB1pOnCzSsUPteCKwRNBmBm4WAmjyHtRPPyUM8P/uv
 HYFO2UrVw9/EATY01h+OkPh5ofhHioCQvgweuO9rDgb5m+GBWKd4ChH3P/pW0Xkv+Z37FUk/
 4e0TpTSPCpM/FAa9yKETazesGsaCn6bQmpR+PH9eGGRYEJwH1GEwJI+4EKWzj6pyXDlB6tLG
 eEWIdlVtaTEayhGfALWpKJUBsN6jbiWkvtRsI7Q+JRFw7y/9szYNdvAA==;
Date: Tue, 22 Dec 2026 17:47:46 +0100
Subject: [PATCH v4 17/18] net/slirp: report why a hostfwd_remove rule is
 invalid
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-adrianf-netdev-user-hostfwd-v4-17-77945ac042d8@siemens.com>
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
 Adrian Freihofer <adrian.freihofer@siemens.com>
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
Received-SPF: pass client-ip=185.136.64.225;
 envelope-from=fm-1329275-2026122216475662ba24e28100020772-jOcraf@rts-flowmailer.siemens.com;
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

Print a reason why a hostfwd_remove rule is invalid, like hostfwd_add
does.

Suggested-by: Dr. David Alan Gilbert <dave@treblig.org>
AI-used-for: code
Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 net/slirp.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/net/slirp.c b/net/slirp.c
index 347ce4c39f..0885b0ad3d 100644
--- a/net/slirp.c
+++ b/net/slirp.c
@@ -1278,6 +1278,7 @@ void hmp_hostfwd_remove(MonitorHMP *hmp, const QDict *qdict)
     int err;
     char buf[256];
     const char *src_str, *p;
+    const char *fail_reason;
     SlirpState *s;
     const char *arg1 = qdict_get_str(qdict, "arg1");
     const char *arg2 = qdict_get_try_str(qdict, "arg2");
@@ -1295,6 +1296,7 @@ void hmp_hostfwd_remove(MonitorHMP *hmp, const QDict *qdict)
 
     p = src_str;
     if (!p || get_str_sep(buf, sizeof(buf), &p, ':') < 0) {
+        fail_reason = "No : separators";
         goto fail_syntax;
     }
 
@@ -1312,25 +1314,30 @@ void hmp_hostfwd_remove(MonitorHMP *hmp, const QDict *qdict)
     }
 #endif
     else {
+        fail_reason = "Bad protocol name";
         goto fail_syntax;
     }
 
     if (host->type == SOCKET_ADDRESS_TYPE_UNIX) {
         if (p[0] == '\0') {
+            fail_reason = "Missing unix socket path";
             goto fail_syntax;
         }
         host->u.q_unix.path = g_strdup(p);
     } else {
         if (get_str_sep(buf, sizeof(buf), &p, ':') < 0) {
+            fail_reason = "Missing : separator";
             goto fail_syntax;
         }
         if (buf[0] != '\0' && !inet_aton(buf, &addr)) {
+            fail_reason = "Bad host address";
             goto fail_syntax;
         }
         host->u.inet.host = g_strdup(buf);
 
         if (qemu_strtoi(p, NULL, 10, &host_port) ||
             host_port < 0 || host_port > 65535) {
+            fail_reason = "Bad host port";
             goto fail_syntax;
         }
         host->u.inet.port = g_strdup_printf("%d", host_port);
@@ -1343,7 +1350,7 @@ void hmp_hostfwd_remove(MonitorHMP *hmp, const QDict *qdict)
     return;
 
  fail_syntax:
-    monitor_hmp_printf(hmp, "invalid format\n");
+    monitor_hmp_printf(hmp, "invalid format (%s)\n", fail_reason);
 }
 
 void hmp_hostfwd_add(MonitorHMP *hmp, const QDict *qdict)

-- 
2.56.1


