Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D731606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 13:32:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OP6nwZZg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiXIV-0004Ns-Tl; Tue, 29 Dec 2026 08:31:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <timpambor@gmail.com>)
 id 1xiXIP-0004NG-E4
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 08:31:22 -0500
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <timpambor@gmail.com>)
 id 1xiXIN-00087r-4k
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 08:31:20 -0500
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bce42696e3so57247745e9.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 05:31:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798551077; x=1799155877; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=73FIzqzIJVXLvQnlBGb0phz2lbtlsv02DaR+cdCKik0=;
 b=OP6nwZZgKzChPFLR+5mHPDxXkpgX0eRFqLPi6YtdQjqeoy/Y24hTyziFoVBqjzzfu1
 A5329UjvsZ8FZBTsN31EUovWGG0leqpMEHOub59WaTMZ9B7cezpOaHddeJ7w4SX1wlKT
 a8NYAwvBVlj5MlANqBTtjDH6IW1Iptwsq0OCJlzulUet7xKtnIz8+943rZX+gpMIAYGi
 5K1BNVKbfp31m1slJzsaTfKWlFV+VPVsMngBa22BzZBv7AJrIasYkGK6SjKNF55qBHj7
 nI/kUXlGpZYWDEvXM7yzmF7vUaTX65WijpEogxq67BwbRJwKEJwZ37g/c4M8oPA1f9bD
 oIgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798551077; x=1799155877;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=73FIzqzIJVXLvQnlBGb0phz2lbtlsv02DaR+cdCKik0=;
 b=vXqQ4cyr4vjqpV3M+cOge4C8ZUg6NkD4XTZUVD6Tf4eJtREzOvUMeu/RITbO8riy5n
 r1ZewQkmJBXRbYcWfwUvuO6kZruwiRTdXrrvIs5zrzRZanOmxZIfQOxg1ZRxi3sYUIz2
 g/U9DOanHIbSw4sDDKSM456hW/aB1/oxsDN5kZI5Jo/Tl9v39Ljtf2BagnZtszM3W/eG
 HPULpzx/eWk9txon9hnDnfcdVxPWbhV7fzK6TanBd98zA/jVUtH8j3U479kdTuRcDeUV
 btlGjWTqXGl75eiFyhmBvKoMplzpJRTJz1fg9MQUjjC8iUm6bdoDf6RU8q79rrLQWgYK
 q+Qg==
X-Gm-Message-State: AB4q+uHOXdWE9o0bpDfRc6s+JsDSB3/qXm+kpuV5+7s9ZWF6mxC2MMn+
 Mr5ZQRQWErWYYsUiIN3RtziSVPfnOqOz1fNupMocSh1qOE052adhicGcymiatSTU
X-Gm-Gg: AZFdTZe0N8kgcpXdojahzvJo3+iMWGN6A6QfbL4T4S7N2yqy7UV1M/OTkDNUcukG2nI
 AYthjBK1NOWT6Eyi3jQn/4nnTTQsbjp7pig/hRm8oSxB75Z4O9gpBDBSrmCi02Lc5JnWN8qveKo
 Fd80XwRs43PXVtgI1SSwkSUFJjilUnEb9H9yZYyUAK4tuqX38966XP3iZRtSemheTOBkcuYRiuf
 6/9mOKWC4Q++IHSSxYIUEiTQLMEw+LftEwW1uYWKEt23yr8z61/DTI3MjWvKaDjyjvjke3Sffvz
 3CJPNCp0ntBDxT/PNmSilpb5Aqte89Uqu1lbAYwyE60Bzknp62crlnOMxbwx3GDz1Ph1NttJ9c6
 VM7H6voToS3PifpA8gQHCSj6kw0vzcdIO/NoN9A1M4frPR3wRRnQWiS3vkp1Dfyu2oz/XcEf4m8
 q9QZtddqOR7+aDQq7I3n3rjr2SRoPsvV6EnOW9mHtaZnLe97gxQbXDKwCDqMBJj3ZPX0Av8qJO3
 PUimOdDEWFVDnlswRqQEJheNS3XetIgjDkvHitQfIi2UUrE8n2lftiHs5inoqKzv4C9QZ+NRFzx
 AhIyB1BYZxOGKug2sVs0lDpFZ+Xuu1Si/NMbB2u9slvIF+21fSz5fS9SP2bsArWdEFGW9t7L574
 ua8SA3Q+4b8YDteSpJsDy8e0OVqtZMAmScNhOnYrxN3YPeYHQw8ly8hl6zy44naJ7DwzMvM52s+
 y6xZ+piL4=
X-Received: by 2002:a05:600c:8b32:b0:4bc:549a:d69 with SMTP id
 5b1f17b1804b1-4bdcf8958efmr340067875e9.8.1798551076794; 
 Tue, 29 Dec 2026 05:31:16 -0800 (PST)
Received: from tim-m2.local
 (dynamic-2a02-3100-6032-d200-710d-a46a-716d-7967.310.pool.telefonica.de.
 [2a02:3100:6032:d200:710d:a46a:716d:7967])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1718a4862sm5003480f8f.46.2026.12.29.05.31.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 05:31:16 -0800 (PST)
From: Tim Pambor <timpambor@gmail.com>
Date: Tue, 29 Dec 2026 14:31:10 +0100
Subject: [PATCH] qtest: clear SO_RCVTIMEO on accepted sockets
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-qtest-accept-clear-timeout-v1-1-779678a3cc52@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CQAwF0KuQrm0iYwT1KsbFWP5ojQJOizEh3
 N1Rl2/zZjJkhdGhminjpaZDX1CvKpJr7C9g7YoprENTh7Dnp8OcowhGZ7kjZnZ9YJict2hb2XR
 plxqhEowZSd+//Hj626bzDeLfkZblA1uM0p9+AAAA
X-Change-ID: 20261229-qtest-accept-clear-timeout-5e77c3df8f6c
To: qemu-devel@nongnu.org
Cc: Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Tim Pambor <timpambor@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=timpambor@gmail.com; helo=mail-wm1-x331.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

qtest_socket_accept() sets a 250ms SO_RCVTIMEO on the listening
socket. On FreeBSD and OpenBSD, the accepted socket inherits it. If
QEMU then takes longer than 250ms to reply, recv() fails with EAGAIN
and libqtest aborts with "Broken pipe", although QEMU is still running.

The timeout was inherited before commit c12ad5378739 ("qtest: fail fast
when QEMU terminates early") too, but it was 50 seconds back then, which
was long enough not to matter.

Clear it on the accepted socket, so that reads block until QEMU
replies, as they already do on Linux.

Fixes: c12ad5378739 ("qtest: fail fast when QEMU terminates early")
Signed-off-by: Tim Pambor <timpambor@gmail.com>
---
 tests/qtest/libqtest.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/tests/qtest/libqtest.c b/tests/qtest/libqtest.c
index c6ee2b9c45..da2cc37572 100644
--- a/tests/qtest/libqtest.c
+++ b/tests/qtest/libqtest.c
@@ -145,6 +145,21 @@ static int qtest_socket_accept(QTestState *s, int sock)
     }
     if (ret == -1) {
         fprintf(stderr, "%s failed: %s\n", __func__, strerror(errno));
+        return -1;
+    }
+
+    /*
+     * On some hosts, such as FreeBSD and OpenBSD, the accepted socket inherits
+     * SO_RCVTIMEO from the listener.  Clear it: the timeout is only meant for
+     * accept(), and QEMU can take longer than that to reply.
+     */
+    memset(&timeout, 0, sizeof(timeout));
+    if (setsockopt(ret, SOL_SOCKET, SO_RCVTIMEO,
+                   (void *)&timeout, sizeof(timeout))) {
+        fprintf(stderr, "%s failed to clear SO_RCVTIMEO: %s\n",
+                __func__, strerror(errno));
+        close(ret);
+        return -1;
     }
 
     return ret;

---
base-commit: d8d713c81edf8f2392b8010c1802ef478d6ac118
change-id: 20261229-qtest-accept-clear-timeout-5e77c3df8f6c

Best regards,
--  
Tim Pambor <timpambor@gmail.com>


