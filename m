Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 760CF606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:27:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=I8INESuZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgldI-0004Jx-V9; Thu, 24 Dec 2026 11:25:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xgldH-0004Gt-6e
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 11:25:35 -0500
Received: from msg-2.mailo.com ([213.182.54.12] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xgldF-0001ln-Jy
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 11:25:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798129532; bh=ORc+LJK0GfyXVxT68SzXZl3jN78lGpxTo8WiClJqqJo=;
 h=X-EA-Auth:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=I8INESuZyJ0hpQ7UI85CAZwGQWd20hVce4vjJbcdX3zRAxPfOLRUjsHLJ77Twgdw3
 nnrD1Msw5FsgV2u54ezu5ViGBUuHpgOaw6Ew/ZBacPl6ehxhnrf3/JB1mbLGyY+PJz
 AfNqFZBud7/lxNTNEe22j6wohirViEnjdOFLrGFk=
Received: by be1-2.in.mailobj.net [192.168.91.12] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Thu, 24 Dec 2026 17:25:32 +0100 (CET)
X-EA-Auth: TVDaywGbR1CX1ZcaB09MxyR6rxg39piVjhh7ApY5JgfxBsbt5jHVni5vGDGegogQ7aPExy5vEndmiHXq6EDigzww3aarppsI
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Subject: [PULL 09/14] util/oslib-posix: Have qemu_get_thread_id return the
 thread id on macOS
Date: Thu, 24 Dec 2026 17:24:48 +0100
Message-ID: <20261224162454.29493-10-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261224162454.29493-1-philmd@mailo.com>
References: <20261224162454.29493-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.12; envelope-from=philmd@mailo.com;
 helo=mailo.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

qemu_get_thread_id() fell back to getpid() on macOS, so
every thread, including each vCPU reported by query-cpus-fast,
shared the process id. Use pthread_threadid_np(), keeping the
value positive.

For example running '-M virt -smp 2 -accel tcg,thread=multi',
QMP 'query-cpus-fast' returned before:

  {"return": [{"thread-id": 58412, "cpu-index": 0, ...},
              {"thread-id": 58412, "cpu-index": 1, ...}]}

and now:

  {"return": [{"thread-id": 75188616, "cpu-index": 0, ...},
              {"thread-id": 75188617, "cpu-index": 1, ...}]}

QAPI thread-id is 'int', which is int64 on the wire, so QMP
needs no change.

Warn once when falling back to getpid().

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Message-Id: <20261126220001.58932-1-philmd@oss.qualcomm.com>
---
 util/oslib-posix.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/util/oslib-posix.c b/util/oslib-posix.c
index dc001da66dd4..df8971bb16c3 100644
--- a/util/oslib-posix.c
+++ b/util/oslib-posix.c
@@ -107,7 +107,12 @@ int qemu_get_thread_id(void)
     return _lwp_self();
 #elif defined(__OpenBSD__)
     return getthrid();
+#elif defined(__APPLE__)
+    uint64_t tid;
+    pthread_threadid_np(NULL, &tid);
+    return tid & INT_MAX;
 #else
+    warn_report_once("No qemu_get_thread_id() implementation on this platform");
     return getpid();
 #endif
 }
-- 
2.55.0




