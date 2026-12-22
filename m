Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C0D606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:59:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=fxhfBMEV;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=CSfWgZ6n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=1fo0AejMhsVJvdZomHxvoyxLmM9elvDo9it13YnnGE4=; b=fxhfBMEVXe8UIhEbCnzr
	vqFrleFcNRhsfmYzInACp95a8JcCm4z8e7ZrSymlpkJTyn/ole7GwRd3v4xhVH0JVED8JvNT/C57P
	JKRAXQs+IrY1NfZgahXfN9YBNuztw+lSBe1C08yQ7yyeA95R26JvYgZ3r8oKijwLe703aPZNA6sLe
	lhfr6KtuWovRDwAJt9hh4L1W1b5DC4VKQPS0m67BwNnn9Jbq+7YIB0X7gTXlgX/4ovhTJP3c+VThc
	r7rL3QDsJTSxVrXxq8wKy2JZuPi4dNnGCFSw9AD9nVrm26JgR4K7DSGaJWN8915vNqmw0YXbhvPeo
	sGOd+gXzJ99KvA==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg3C5-0007km-TT; Tue, 22 Dec 2026 11:58:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261222164755ad0b4f65890002076d-BFjHZj@rts-flowmailer.siemens.com>)
 id 1xg3Be-0007WK-OC
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 11:58:07 -0500
Received: from mta-65-226.siemens.flowmailer.net ([185.136.65.226])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261222164755ad0b4f65890002076d-BFjHZj@rts-flowmailer.siemens.com>)
 id 1xg3Ba-0005CY-8m
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 11:58:06 -0500
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id
 20261222164755ad0b4f65890002076d for <qemu-devel@nongnu.org>;
 Tue, 22 Dec 2026 17:47:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=1fo0AejMhsVJvdZomHxvoyxLmM9elvDo9it13YnnGE4=;
 b=CSfWgZ6nD+uQPnJEC/ki6kbtaQOPEfuD3Xswwd4ZqgTp+saps6GA/tqp2gNyWUfw0PhgHt
 JxD721sJqdu/o2o1X+Q/Taaqzyonv19LlIrvf+Bni9kjiOUOszG30VZOF2KUO5fBcz95MK4j
 ZBUi+YMOowTO1VbeGwZ8g4qVf7a+SAdNBH2mbHEJ//4LQYayA2GO3EDWbaAcvuxdsyj6ZNTb
 jfCs4vdiozsnzCED/5EjOGWsqvF37pwCjIp67DD2YPCXJrbirxFb0tIHJO7iqZWFTfJxawm2
 6GFGiB//8l9IC1lv6+ceMt6Ic9ySJRLdzuTGGu2YmGqtV9cr/+AsnQ6w==;
Date: Tue, 22 Dec 2026 17:47:44 +0100
Subject: [PATCH v4 15/18] hostfwd: fix syntax description for unix host
 forwarding rules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-adrianf-netdev-user-hostfwd-v4-15-77945ac042d8@siemens.com>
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
Received-SPF: pass client-ip=185.136.65.226;
 envelope-from=fm-1329275-20261222164755ad0b4f65890002076d-BFjHZj@rts-flowmailer.siemens.com;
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

Commit 6d10e02131 ("Add a feature for mapping a host unix socket to a
guest tcp socket") described the hostfwd_add and -netdev user,hostfwd=
syntax as "[tcp|udp|unix]:[[hostaddr]:hostport|hostpath]". This syntax
suggests that you can have tcp:hostpath, which is not allowed.

Change this to a syntax which clearly separates TCP/UDP rules from UNIX
rules:
   ([tcp|udp]:[hostaddr]:hostport|unix:hostpath)-[guestaddr]:guestport

Also mention UNIX in the hostfwd_add documentation.

No functional change: params is only used for help printing, the rest
is documentation.

Suggested-by: Dr. David Alan Gilbert <dave@treblig.org>
AI-used-for: docs
Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 hmp-commands.hx | 4 ++--
 qemu-options.hx | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/hmp-commands.hx b/hmp-commands.hx
index f0b8d8914c..575436ea74 100644
--- a/hmp-commands.hx
+++ b/hmp-commands.hx
@@ -1378,14 +1378,14 @@ ERST
     {
         .name       = "hostfwd_add",
         .args_type  = "arg1:s,arg2:s?",
-        .params     = "[netdev_id] [tcp|udp|unix]:[[hostaddr]:hostport|hostpath]-[guestaddr]:guestport",
+        .params     = "[netdev_id] ([tcp|udp]:[hostaddr]:hostport|unix:hostpath)-[guestaddr]:guestport",
         .help       = "redirect TCP, UDP or UNIX connections from host to guest (requires -net user)",
         .cmd        = hmp_hostfwd_add,
     },
 #endif
 SRST
 ``hostfwd_add``
-  Redirect TCP or UDP connections from host to guest (requires -net user).
+  Redirect TCP, UDP or UNIX connections from host to guest (requires -net user).
 ERST
 
 #ifdef CONFIG_SLIRP
diff --git a/qemu-options.hx b/qemu-options.hx
index 5fe9d73eaa..23d376fe77 100644
--- a/qemu-options.hx
+++ b/qemu-options.hx
@@ -3490,7 +3490,7 @@ SRST
 
         Note that a SAMBA server must be installed on the host OS.
 
-    ``hostfwd=[tcp|udp|unix]:[[hostaddr]:hostport|hostpath]-[guestaddr]:guestport``
+    ``hostfwd=([tcp|udp]:[hostaddr]:hostport|unix:hostpath)-[guestaddr]:guestport``
         Redirect incoming TCP, UDP or UNIX connections to the host port
         hostport to the guest IP address guestaddr on guest port
         guestport. If guestaddr is not specified, its value is x.x.x.15

-- 
2.56.1


