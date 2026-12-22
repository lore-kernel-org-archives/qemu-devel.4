Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC93606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 21:03:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nIXAl/oc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg70v-0006lS-BV; Tue, 22 Dec 2026 16:03:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dehunc@gmail.com>) id 1xg6YK-0001lQ-Nk
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 15:33:45 -0500
Received: from mail-pj2-x00.google.com ([2607:f8b0:4864:39::])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dehunc@gmail.com>) id 1xg6YI-0007iV-Pc
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 15:33:44 -0500
Received: by mail-pj2-x00.google.com with SMTP id
 98e67ed59e1d1-3bb71feda03so314718a91.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 12:33:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797971621; x=1798576421; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=K7JqTXmyyjGapNqU5d+qx9gTYhp7ZJ6AOK30q1n1nMs=;
 b=nIXAl/ocJRXsDV+a9bcQhuQ7ml2b7Vxxu+arKIFRlcCbqkRkzwssfYGENNaieNgkhS
 IQ1ytv/xgAe9G+VuBdAmPKga3AU+OXUmojn+AzOphqWrQadCrYxsO5X/hQQwsNptQm5a
 IUrGe2C4xyYuMJ6QFb4hvb9B4ilbZDiCX2KwLmFz2Oy8gAR/BunViYOy7WKVqrKq/hEl
 ieJAzCxhxHIUbkvleJ61rAqOyqF3qAw7NgNbzt+gg6wq5QZPUAL8tETQ3Up8SW4MITCi
 oaXjJjJI53rCOUV7oAkpUsLgoXIBawf5Z90xjYEnIo0VGu+3d8Am07ESagWiAEQE7KzX
 77rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797971621; x=1798576421;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=K7JqTXmyyjGapNqU5d+qx9gTYhp7ZJ6AOK30q1n1nMs=;
 b=bAepZXAFBegnEiBIPpnPjhPuwBtu7TeLICWEgpfDAlXpPmRGPMAHdt7KFqM/pZ2M5b
 y4/Uxe2h6XE4f+v0WQWAWVvYz1JCj74X1jBBw6x9LCj1Tt96M1pQDQU+ZqivrWNgVSvu
 RcF9t7imX7Vnj7VS5veAiq8bQjqh2gyuttEHmiABqDWwPRI5i6806WVbiS+Q4YLN8fWf
 P0LZujbUgTdrAKGaFbR73eJTPbxBzoTsGfZIRVq73lXNEQlkbgDcWHdsRVYdn02dN6uD
 YZ1JqpjQS/yaP41ZrgGvcoKWTA3EtDTBSf8ldOqRq2y8tAVNT5+ZtKTkozbky9sl+Plg
 01hQ==
X-Gm-Message-State: AB4q+uEGk3nxq0aZ/RO0hMXLaEG9rp/qO8AtUL/9hkf+CMvZp9o0Z43w
 AxXfZH0q56P1PvD8asOoaEMIrU830m2iB1qmZlXdnUdYMgpIR8V3trnJOv6Hi3Gd4DhijqwU
X-Gm-Gg: AZFdTZeP9N3f48+PAK74zp+oKUu9csrBPCNYWzuv5m05QdPDH0HQJkm18k8lxB/v962
 jncyIP3RfkV/nMpRu5/hj2j2LAYHy2nNvxi9K1HJJSgmCYHOR8ZLykSOxBgQrv8KGQERdpSKCWH
 uMMEJUEOaJDw4sxCSuV32h25MehoMf0LVEaRz6Lj54MQbJSNuiMc6RnbENn0ooIxDgrGKdn0WoC
 YbxtF4wlVeXIRcaFrnyTKgVe2sbG3VH+k2PgZfHbUwYNqppdDqyHnjypJBf9snAO6+UYaJhMj4d
 nOuaDmt67LvIAwFaPfXc2OSirK4iM6u+KOVFPdWAbb+d7qrfYeSZ64LW/EP4SwTgQu5OH4VD83Q
 8QdKFAz7hXddXOp30rfzMoEZ9q5jixdZpf5RGrC+4QUASUa8DsVTQZt2f/WREcuSnCNNxuMexx6
 LhM9lQe2QTB4rOc4SJRTGeVGOXz1/kNtaNGMnPHI770TGd/4wtx3Q4gfIlwaGb2pp0cajaH3dLn
 3M9n5VI3NhycnNYlZEJoySjCwdiM01iaFK2Wxg+YiQKF0F0F4B7W5S2IDS879GuRstX9WMpcczB
 TWbTapNeWMHQHubmFYWNcUzegfL4dRaSALjp3ODO0+KrkqWA3Zug9uOjFQrfCus3+jFlhaOxUQN
 PlZbV9/4iqlmlIAduB/iqpksk8KVjML2+K0uK0Q==
X-Received: by 2002:a17:90b:4b03:b0:3b9:ba40:2815 with SMTP id
 98e67ed59e1d1-3bbbb7c6cfemr2971090a91.53.1797971620952; 
 Tue, 22 Dec 2026 12:33:40 -0800 (PST)
Received: from localhost ([119.135.234.6]) by smtp.gmail.com with UTF8SMTPSA id
 41be03b00d2f7-ce41d363218sm9775496a12.29.2026.12.22.12.33.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 12:33:40 -0800 (PST)
From: Dehunc <dehunc@gmail.com>
X-Google-Original-From: Dehunc <Dehunc@Gmail.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 =?UTF-8?q?Daniel=20P=20=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH] util/main-loop: raise FD_SETSIZE for Windows slirp sockets
Date: Wed, 23 Dec 2026 04:33:38 +0800
Message-ID: <20261222203338.6019-1-Dehunc@Gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:39::;
 envelope-from=dehunc@gmail.com; helo=mail-pj2-x00.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 22 Dec 2026 16:03:15 -0500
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Windows the main loop polls slirp (and other) sockets with Winsock
select().  A Winsock fd_set is a fixed-size array of FD_SETSIZE entries,
64 by default, and FD_SET() silently ignores any socket past that limit.

slirp keeps one socket per guest flow: each TCP connection, each DNS
query's UDP socket for a distinct source port (lingering for 240 s),
sockets waiting in FIN_WAIT/TIME_WAIT, plus the hostfwd listener.  Once
the main loop has more than FD_SETSIZE fds to poll, the slirp sockets
that did not fit are never polled: DNS replies, TCP data and forwarded
connections stop reaching the guest until slirp's timers close enough
sockets to bring the count back under the limit (this can take many
minutes).  A guest doing a moderate parallel download triggers it.

Raise FD_SETSIZE to 1024 for Windows builds so the main loop can poll
all slirp sockets.  The only cost is about 24 KB of stack in
os_host_main_loop_wait(), which declares three fd_sets.

Report and reproducer:
https://github.com/msys2/MINGW-packages/issues/34780

Signed-off-by: Dehunc <Dehunc@Gmail.com>
---
 meson.build | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/meson.build b/meson.build
index 54b9caf..8600205 100644
--- a/meson.build
+++ b/meson.build
@@ -378,6 +378,11 @@ elif host_os == 'sunos'
 elif host_os == 'haiku'
   qemu_common_flags += ['-DB_USE_POSITIVE_POSIX_ERRORS', '-D_BSD_SOURCE', '-fPIC']
 elif host_os == 'windows'
+  # Winsock fd_set is limited to FD_SETSIZE sockets (64 by default) and
+  # FD_SET() silently ignores sockets past that.  The main loop polls
+  # slirp sockets with select(), so once it has more than FD_SETSIZE fds
+  # to poll, the slirp sockets that did not fit never get events.
+  qemu_common_flags += '-DFD_SETSIZE=1024'
   # plugins use delaylib, and clang needs to be used with lld to make it work.
   if compiler.get_id() == 'clang' and compiler.get_linker_id() != 'ld.lld'
     error('On windows, you need to use lld with clang - use msys2 clang64/clangarm64 env')
-- 
2.47.3


