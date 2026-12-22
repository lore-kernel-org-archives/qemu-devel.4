Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87614606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 17:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=e7roByJ7;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=H7jAE4nY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=yCj9EMeyZSGg8x/LGaLWy8ZMHlJndKvO3eaYO8Hq3AQ=; b=e7roByJ7x7LbfQQLxOz7
	R9LiIMx4k1vGt1RfNlznuDtloD8tGSEsAWtQB0LnbodNZpjzfwCVGSJI6jO8YMd0rIuAl0/A+LaXj
	AEsgWLZ1lmLsEMFby4Yi2v2/8orLUbph+GFrH9Afgd/r+73Hw+2Z/SR464IDTOJvALyY9189wUwJM
	DlsumElxI39vPEyTYTIpeDJxIQEeAq2zyaS63YcHKU3FK916TBB/mKR3DKH638on+4w5sMM0uzvSp
	JjgYrFxz7j0U04Au89uA+/ayLYRPnNDmTrJBReeHQ0B1PErc5vI1uJu5JqJlhWl5Cj4ci67EEjIwE
	Mi+JMBtfRNP+Wg==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg3Bw-0007ep-F0; Tue, 22 Dec 2026 11:58:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-202612221647521f09a1ec200002070d-tCuOcr@rts-flowmailer.siemens.com>)
 id 1xg3Bc-0007Uu-Dk
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 11:58:04 -0500
Received: from mta-65-226.siemens.flowmailer.net ([185.136.65.226])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-202612221647521f09a1ec200002070d-tCuOcr@rts-flowmailer.siemens.com>)
 id 1xg3BX-0004x4-1i
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 11:58:04 -0500
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id
 202612221647521f09a1ec200002070d for <qemu-devel@nongnu.org>;
 Tue, 22 Dec 2026 17:47:52 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=yCj9EMeyZSGg8x/LGaLWy8ZMHlJndKvO3eaYO8Hq3AQ=;
 b=H7jAE4nYWZNU/tENqCxeOyecTfgvVKIgGq5Iw8wktaJHwtdMaf34LnpsFNTKvCRygj5kd/
 knVuPfg+lsUlSYGI37KgKpOS3e6Rmqlt35kdU1XLT/AMIbxaQCl9LU2lVvnHPWtzpSGschhM
 KodchBj89+FX78OQyGQ3lrNYshxDqC50V+lKHAsESZxZHXQEkdjlH38zoTPro0kVWsLq+J2l
 xF9N47KwMYq8L6zLN8jeiwOnWM83Ft9cEhL6uV6DavkT3Bi39PmLMDELhW6CkbXN24aGJlkN
 AKsEuPvwvw/HlZGgOYy34TqqrOCwu6UZgSYU2l24reyTTk6ZQDDppuew==;
Date: Tue, 22 Dec 2026 17:47:30 +0100
Subject: [PATCH v4 01/18] net/slirp: don't set the error twice when
 unlinking a Unix socket fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261222-adrianf-netdev-user-hostfwd-v4-1-77945ac042d8@siemens.com>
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
Received-SPF: pass client-ip=185.136.65.226;
 envelope-from=fm-1329275-202612221647521f09a1ec200002070d-tCuOcr@rts-flowmailer.siemens.com;
 helo=mta-65-226.siemens.flowmailer.net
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

If a stale Unix domain socket of a "hostfwd=unix:..." rule can't be
unlinked, slirp_hostfwd() sets an error and then jumps to fail_syntax,
which sets another one. error_setg() asserts that the error isn't set
yet, so QEMU aborts instead of reporting the failure.

Return right after setting the error instead.

Fixes: 6d10e021318b ("Add a feature for mapping a host unix socket to a guest tcp socket")
Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>
Reviewed-by: Markus Armbruster <armbru@redhat.com>
Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 net/slirp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/slirp.c b/net/slirp.c
index 298695a676..f7cb730162 100644
--- a/net/slirp.c
+++ b/net/slirp.c
@@ -872,7 +872,7 @@ static int slirp_hostfwd(SlirpState *s, const char *redir_str, Error **errp)
 
             if (unlink(buf) < 0) {
                 error_setg_errno(errp, errno, "Failed to unlink '%s'", buf);
-                goto fail_syntax;
+                return -1;
             }
         }
         host_addr.un.sun_family = AF_UNIX;

-- 
2.56.1


