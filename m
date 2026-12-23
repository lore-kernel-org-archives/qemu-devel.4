Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFAA7606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 16:51:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=openvz.org header.i=@openvz.org header.a=rsa-sha256 header.s=google header.b=D/xwBoRs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgPYQ-00019P-1s; Wed, 23 Dec 2026 11:51:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <den@openvz.org>) id 1xgPY0-0000y2-Sr
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 11:50:46 -0500
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <den@openvz.org>) id 1xgPXy-0006TD-VP
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 11:50:40 -0500
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so18753125e9.2
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 08:50:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvz.org; s=google; t=1798044637; x=1798649437; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=23UkzR9eE0hUXt1XCE5OcJ+Ou8iRjYrMVv5g/yW+flo=;
 b=D/xwBoRsPg5Mkmt6jqtByazmauDXblH3hCXGrpvgkOOtLNh0SQthHLx/bf2h86SE6E
 oHyrNmHtWwpO4/+1O5q3oUlOeOutjmHTeBhI8slv+ymjhDPNHSQmqx1MobrCwFpQlaeD
 KO0COr9lY4/YQj9hNAYO55i+WWsAJgnmWoEn/CrFCCASc2Lu2IV4JAt0BlsVwjUTubgB
 bsQLtqwuOfjlbp0zhA7xqc/SHqX7izX0+GTLrcQefYAuJoe2NDMmSgLhlglm9cCxE+uI
 MBmZqnNl2zaP4hzrqD3Uvwi/wbkjLW58oI3hNlUsS7sAeZVL5DuMC62fe79AV+s/LOoP
 t+fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798044637; x=1798649437;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=23UkzR9eE0hUXt1XCE5OcJ+Ou8iRjYrMVv5g/yW+flo=;
 b=JD8WbaP2PWL/BPqUNIvqcaIzGALb6HN4kgf/8E1UIZi7T09cRlCDNtVmyucm8xf3a7
 gvPaMl+pVLByYacxYKFAe1eG8HlsvGx1ZCO9DZEhgzbGYN2tI/2K1oetuewFhdipEnXE
 1CAhjp82FauB0moqprDysnT/v6dIjt4FhyJNcL61Atz3dR+q2xSlHIXmT1Gp9i9CXczR
 XLbrE7qlraI4LmnFtcI7TBzlJGwUhWO3cFAjJuRTLPL3zPyNY+4FwgMWBI0eaJ5LmZ3M
 ad5FjykE3mcSyfnEBVtLkI06LQ88ZkvrZ9WY/ZCiPNe08gUT1mxIdRuYtyJVfjVpURIh
 Fg8g==
X-Gm-Message-State: AB4q+uEWervrQlZMTzqoMYYz46kV+v77MzM8zDzl1L+btWQjYtnZ+Rtu
 hifdz0g8HELA2MwrCFtjz8yestFXaY5GtGlVeWUlFXZoijKsZsyAnbjkaSC26X0k7FQofivv2aY
 KC/Fz
X-Gm-Gg: AZFdTZcdwMOYEA21Ov0twAG7Z8aeHj0LXykC6am4MFnnuTnST7Zqthy4NisjwXcYuxH
 OZ25AR5Kw+yVNf8EVbd4HlGAXwcLNG+9DfbPhxnuOkreqkirYcI3fP/buxqAzNmI8YDBPfvX3y7
 MjgF7eGpsKGyv9QcTWK+PeKxYEr090CMoN4e6qaEmq2nqCZr3t0pqrCo3vfXrgxYzSoawNzRs/1
 zrXrZKn7vRut3gw4+u6QI7mcZuJFP/4JpvwQtXkw4yGwXiLS2MDcu7X+CpQ44iJInZD5FoLCDyg
 l5nTVKMPk2b1RFbE9q6O2zY7mqwFVqfC8LHf8gdJgh3WDUOzTbjBNfQME0+rRFFtByI/yLAy3mD
 8AuCMlzg3XkenIXZDP5EHvvxof2vH3prHRvbwi1YYTeQp/7At8RR6Mv1SaDDLiN1Cgulj/0+Pj8
 z2JLGvb3+Xfx72IHHDe6a+Dtn4XH3gdPqqR7r1OF9s/jPCvkGTe6q55uAZNdYJrC7QqCtp0rM6I
 oj0d/Y7ltf1ayL/XFh4J09l2r2GWNXvzaimbhIU54m9LwrZ7NpvlSbEVaOCx1+O3wPuslKH1VYS
 UAHtrWJRgw5euGlTqj4qkaURJzIZdZ4LQkU46MLME17mYZfM
X-Received: by 2002:a05:600c:4e4b:b0:4bd:bf11:c3cf with SMTP id
 5b1f17b1804b1-4bdcf8a0e7dmr115017405e9.16.1798044637283; 
 Wed, 23 Dec 2026 08:50:37 -0800 (PST)
Received: from artemis.sw.ru ([2a06:5b06:b600:300:c68c:7997:cf31:4baa])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdc96c7b69sm78491875e9.3.2026.12.23.08.50.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 08:50:36 -0800 (PST)
From: "Denis V. Lunev" <den@openvz.org>
To: qemu-devel@nongnu.org
Cc: den@openvz.org, qemu-block@nongnu.org, Hui Peng <benquike@gmail.com>,
 John Snow <jsnow@redhat.com>, Peter Lieven <pl@kamp.de>,
 Thomas Huth <thuth@redhat.com>
Subject: [PULL 2/3] hw/ide: fix crash on reset during an ATAPI PIO read
Date: Wed, 23 Dec 2026 17:50:31 +0100
Message-ID: <20261223165032.2946860-3-den@openvz.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261223165032.2946860-1-den@openvz.org>
References: <20261223165032.2946860-1-den@openvz.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=den@openvz.org; helo=mail-wm1-x333.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Denis V. Lunev <den@openvz.org>

A reset does not cancel an ATAPI PIO read in flight, so its completion
runs against the reset drive or the command after it. Since 12289dc700
that divides by the cleared cd_sector_size and QEMU dies with SIGFPE.
Orphan the pending buffered requests in ide_reset().

Fixes: 5f81724d80a1 ("ide/atapi: make PIO read requests async")
Fixes: 12289dc700d9 ("hw/ide/atapi: read the whole elementary transfer asynchronously")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4512
Reported-by: Hui Peng <benquike@gmail.com>
Signed-off-by: Denis V. Lunev <den@openvz.org>
Cc: John Snow <jsnow@redhat.com>
Cc: Peter Lieven <pl@kamp.de>
Cc: Thomas Huth <thuth@redhat.com>
Cc: Hui Peng <benquike@gmail.com>
---
 hw/ide/core.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/hw/ide/core.c b/hw/ide/core.c
index 06e6bb6067..b84064ed8d 100644
--- a/hw/ide/core.c
+++ b/hw/ide/core.c
@@ -1363,6 +1363,8 @@ void ide_ioport_write(void *opaque, uint32_t addr, uint32_t val)
 
 static void ide_reset(IDEState *s, IDEResetKind kind)
 {
+    IDEBufferedRequest *req;
+
     trace_ide_reset(s);
 
     if (s->pio_aiocb) {
@@ -1370,6 +1372,11 @@ static void ide_reset(IDEState *s, IDEResetKind kind)
         s->pio_aiocb = NULL;
     }
 
+    /* A completion arriving after the reset must not touch the new state */
+    QLIST_FOREACH(req, &s->buffered_requests, list) {
+        req->orphaned = true;
+    }
+
     if (kind == IDE_RESET_HARDWARE || s->reset_reverts) {
         s->reset_reverts = false;
         s->heads         = s->drive_heads;
-- 
2.55.0


