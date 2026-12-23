Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59C3B606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 15:02:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Br/Kw0Tk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgNr9-0006qw-7E; Wed, 23 Dec 2026 10:02:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xgNpX-0005pf-Qb
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:00:40 -0500
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xgNpT-0004Ju-Ky
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:00:39 -0500
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c559e9bf774so258019966b.2
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 07:00:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798038033; x=1798642833; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=L+jaMuGu0tugl0uQUDfc5rIFkwUTWBQMStezj65r5L4=;
 b=Br/Kw0TkSGf2Sj0SlgHz6CXBXQ+C3m1QC1dVgcKuCzxcqq/QbROIw/byE3+xCTey2c
 1tL4VBsyufWBof1vXzZCuXgT0QcesC76u/bRidL+eTCKRS81n+RC3UPFjBab52se3OsA
 hsNOZw4vv5/RbBmhgJBPt5kQen4PCSw/V7/Kjex4GRJqh+qtiOlMu4U7DvjpoF2VC4n8
 V+PGOxu2OFmwbDgltqbIZvep5GEhJ7YXzrZ4g+1Kh4tOvoZY3Siy25DX3VVapp0XkPc9
 autewNBVkW+Fgm4aiJYzVjZ7q3zSC8+Xkna8PbZj4fGfWrTAU+k3tp7GQ8OWio+an5lF
 QKhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798038033; x=1798642833;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=L+jaMuGu0tugl0uQUDfc5rIFkwUTWBQMStezj65r5L4=;
 b=LfRqaK6YJF1b/PTbCsKu6M8YCmFHGUa3Fwa+SyxsUokhxSB7sRa2OzG8Bu7KxqGptc
 ToZ5IZX8DT+FoKe4c4+4UL0xk+byXyhlro4hUmDIuPKPxxpTZtu1iNUyjObd0kyZLB5C
 SESVO3tWSG7U++eqJzoat2sYqeZNkjha22OLL0x3P1PMQe5ZoongAQOXCcUZlgErh+KK
 XB9qWZ2xtQbuRpa+BBOrBlH9Ha8lIhhCjveR5YE2eq7uRtq/64c2ZjdH1NxW02h57xzd
 NTGSuFaNrOq5dKM0A6iuUUsVphj3IPuugOW15g574wHL0ZXfn3dMCMCs2Gb0IEpFMwOH
 8YBg==
X-Gm-Message-State: AB4q+uHw9df+X7mZNL4+GrJCHyT6JEhM1Xh9GAlZHa32xdrWJJFc8PRh
 9TpipLF33WUwtb96dE2h1vxSp5S9rw/9HMiQtOkVJgbp9KbaAwCXISGBy9qYR0i4xYg=
X-Gm-Gg: AZFdTZc0tK4FrBRBb5l4H6TzYyKxhdYnxrHVlenv6x+p46i8FAUwm5L3LKw6QYy+7kG
 LuP4IaPCiGZMAlvoykD2EqidgrIupaTVJHjRWQoxbqMZrC2cG5BJsSbTjCkQPiMZRuNBurLXZ5Y
 qHsQJAbbKf1qNs711X5EFJ3lGzjVVed3iSdUGqF4RenIE6XQu9oH9y4tbevdKywKgSr2pSH1DrC
 2hVmHm8unydW+f3ditn88u3V0pSc+i4xS+pn2MvDw32RMnHPkolmLWxLl6hi4mklKn58yp5Xz8D
 wEeAORnF7YKZyziVvjehfkKRAdC39dBji5dRU31LcD7HOYeGktsOtC/yn7/Y4GVnGHPpZXVQ4Hv
 nhBAeKNMPM+DCe0iw0jIcF29GN9p1CfQZIoo0/nENkZihoeCX8rp/0IrDTvrNrwZ+h+SUTl3qz8
 IA/vcH4nBNg040pzLU2a/6OgIpoebFsot+KYpXr9QuUPEHvG0Q2ef3q6xV62PVXgf3SakUTrU1O
 EgLjN4IenrZOHXXgROsbNyeyodMEPu50vHEEIx5RsItMHuyhb//ooj3IDNhApSkrLen3zW6C7Gd
 RmeHAD6CLY9cgw8c2xrGrlp6SbKvgSnILAO6PbfnMY61YA3p5fgViX7ZdzsX1Sk4VPsTeizsX9l
 gq2MIO60U8qBFUa8YbV7eZN1ZMizcvKbjKB46y4+KYDFTRLRwRRSwy9bXAtqHWif4sfb2S9/xrU
 pElk5k/w==
X-Received: by 2002:a17:907:e8e:b0:c56:c702:9c1e with SMTP id
 a640c23a62f3a-c59ea5e313emr493485766b.4.1798038032411; 
 Wed, 23 Dec 2026 07:00:32 -0800 (PST)
Received: from tulp.my.domain
 (2001-1c02-1a15-3000-2727-f7d1-9628-aa81.cable.dynamic.v6.ziggo.nl.
 [2001:1c02:1a15:3000:2727:f7d1:9628:aa81])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5f2c9dsm328658266b.32.2026.12.23.07.00.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:00:32 -0800 (PST)
From: Roman Bogorodskiy <bogorodskiy@gmail.com>
To: qemu-devel@nongnu.org
Cc: Roman Bogorodskiy <bogorodskiy@gmail.com>, Brad Smith <brad@comstyle.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH v4 04/10] tests/qtest: unset socket timeout
Date: Wed, 23 Dec 2026 15:57:35 +0100
Message-ID: <20261223145742.35177-5-bogorodskiy@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261223145742.35177-1-bogorodskiy@gmail.com>
References: <20261223145742.35177-1-bogorodskiy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::62d;
 envelope-from=bogorodskiy@gmail.com; helo=mail-ej1-x62d.google.com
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

The qtest_socket_accept() sets a timeout on a listening
socket. FreeBSD also inherits this timeout for the accepted socket,
which breaks some tests. Explicitly set timeout on the accepted socket
to 0.

Signed-off-by: Roman Bogorodskiy <bogorodskiy@gmail.com>
Reviewed-by: Brad Smith <brad@comstyle.com>
Reviewed-by: Daniel P. Berrangé <berrange@redhat.com>
---
 tests/qtest/libqtest.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/tests/qtest/libqtest.c b/tests/qtest/libqtest.c
index c6ee2b9c45..b4d2539842 100644
--- a/tests/qtest/libqtest.c
+++ b/tests/qtest/libqtest.c
@@ -145,6 +145,19 @@ static int qtest_socket_accept(QTestState *s, int sock)
     }
     if (ret == -1) {
         fprintf(stderr, "%s failed: %s\n", __func__, strerror(errno));
+    } else {
+        /*
+         * Accepted sockets might inherit listener's timeout on
+         * BSD systems, so set it to 0 explicitly
+         */
+        memset(&timeout, 0, sizeof(timeout));
+        if (setsockopt(ret, SOL_SOCKET, SO_RCVTIMEO,
+                       (void *)&timeout, sizeof(timeout)) < 0) {
+            fprintf(stderr, "%s failed to set SO_RCVTIMEO: %s\n",
+                    __func__, strerror(errno));
+            close(ret);
+            return -1;
+        }
     }
 
     return ret;
-- 
2.56.0


