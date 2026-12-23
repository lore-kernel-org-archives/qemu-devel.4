Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43F18606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 16:52:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=openvz.org header.i=@openvz.org header.a=rsa-sha256 header.s=google header.b=ORFZQxa8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgPYM-000178-9n; Wed, 23 Dec 2026 11:51:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <den@openvz.org>) id 1xgPY0-0000y1-8P
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 11:50:46 -0500
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <den@openvz.org>) id 1xgPXx-0006Is-Me
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 11:50:39 -0500
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so19996375e9.2
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 08:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvz.org; s=google; t=1798044635; x=1798649435; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hiT6JvApon5b2gcz9eAGxfoJCvZZ0XFthOxD1b5zSj0=;
 b=ORFZQxa8xzRucxmdpPKAO463eDTDLS5susWdM4yGeJBP1GQ0UziZx0qTRgOtB055rz
 xYI1531jPWz7anEDpdBYuuWUinlSB1DUT3OUiBLSDaC+scSzsLddBJE2VdLYHqUNHMi7
 UvpCYdXxRKDexc2WFiVMGcZs8ZV/z/cQQwqicluTCX90pgEYjTWWGUrOFpFvdo+gRBN2
 ojUejC+zR7TQqr6fm9Ra8Vy5Cz+P6BW+8OOfK4/385TcxkFHZLQwKmBZ5iXs/By9Ks/P
 +BkWamRE5KRkwWiXBCLpDOScLwo1hIEie5oFIcdIKkmjlQ9Ed70LbrTrfIGoqj0HTp53
 Yxkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798044635; x=1798649435;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=hiT6JvApon5b2gcz9eAGxfoJCvZZ0XFthOxD1b5zSj0=;
 b=cpEBSoKu8X2N8HzzMxl0atH53ofw3zRfOXaz/z/HXhQ8hxfOvSLmVbRHzvBl9QEYgl
 +sXPnsJnIteUhPiLLKqb3CAToyiL0Z3Kt4y0QlFiJKwJV+9Jp2aEamwlyjjWAlyJ/dNq
 CgoeUv2FgzYuUPCgBTKc7YAzof028nPcPwm5992zTnVTV0ldnOrh0dz8TaTy1Ww+fcVi
 nqVTBclpDWxRshyNAGlp+yAvWuMF3QZsx2nAhGRkQ/GRcur4Kg3e+bhqQCqfqgdpvMcN
 6pFkXxF0eF5Ee30y0WsUFCdIar0VPgvS4cFPtRFxZP5tj6Y533LTn9nHD16+droB7aQ7
 1JJg==
X-Gm-Message-State: AB4q+uHhxCG8ddNDeim6D6lN7daTrXUYt6sJwTrCYd2qqpWm/UTY/vY/
 ao16X5ah+kr+fTvpgFKrYPEkMecDQuwxyVQHc/rgrzeCMdFIFkRupUw+3Og3K6EzMhBv6MJnuSc
 e5264
X-Gm-Gg: AZFdTZcwZOqjhpo5EM768CznHTxe5FfR2kNr30zs4j0oFjxLY0u6lZ7OMdyCP5CzY+z
 t9vkDolFxTdKltm5C7z4ghEzhJ+eF9XQpXfAd84gFg4pRHSikNbBe8pnFpnSXUeGtDj/HwB3jIJ
 tqrYzer+hwe0cbCXeLmYS1ZB7jUgmunIxbIaLe6VebI+K1LDGKodn7sO8KMSyu0qbP7HsemLJ/U
 q8jMIExrRKjqYMZ4NQgd/R69T/Txvhkn0V+LMZjmtkCrPLm8a3YHjSpHubqgIcLlAreQWrqv6dj
 IM+HuFqSJvzIevCNv0BD9r9zwBSmDegLAAKOKDDd8NVe/dnKO123luA7ps0f0v6UKDZuaA8QFsL
 t91HF7VVblMwR/PjQOqTAlHE2p52c5FcjPDKJbDcEZUlVglaiUuBYTYuFCaKWwIHrmOK2lHpX/7
 zNJievfUlnnNTwa/KITCzVI5hkyao/3dI67lr3Xufo05Popslgz6nXpHxe6kEr3AKZvoTWZVZq0
 Fa4X/Z4RAk9jzFwYOspa0OyUMA1rwQQLmjTm4IbzRbC8NVux21qfFpa/AbjZKfwYtjSBWkLW6AB
 8+wPNzfQMERlt6fgQ+tp5+dSOAAtMNZ4KkE546JowzW0rKY9
X-Received: by 2002:a05:600c:3554:b0:4bd:9166:4634 with SMTP id
 5b1f17b1804b1-4bdcf8c077dmr127054775e9.18.1798044635487; 
 Wed, 23 Dec 2026 08:50:35 -0800 (PST)
Received: from artemis.sw.ru ([2a06:5b06:b600:300:c68c:7997:cf31:4baa])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdc96c7b69sm78491875e9.3.2026.12.23.08.50.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 08:50:35 -0800 (PST)
From: "Denis V. Lunev" <den@openvz.org>
To: qemu-devel@nongnu.org
Cc: den@openvz.org, qemu-block@nongnu.org, John Snow <jsnow@redhat.com>,
 Thomas Huth <thuth@redhat.com>
Subject: [PULL 1/3] hw/ide/atapi: fix division by zero in cd_read_sector after
 migration
Date: Wed, 23 Dec 2026 17:50:30 +0100
Message-ID: <20261223165032.2946860-2-den@openvz.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261223165032.2946860-1-den@openvz.org>
References: <20261223165032.2946860-1-den@openvz.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32c;
 envelope-from=den@openvz.org; helo=mail-wm1-x32c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

cd_read_sector() divides by cd_sector_size before checking it. After
migration cd_sector_size is 0, so QEMU dies with SIGFPE. Divide after
the check.

Fixes: 12289dc700d9 ("hw/ide/atapi: read the whole elementary transfer asynchronously")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5087
Signed-off-by: Denis V. Lunev <den@openvz.org>
Cc: John Snow <jsnow@redhat.com>
Cc: Thomas Huth <thuth@redhat.com>
Reviewed-by: Thomas Huth <thuth@redhat.com>
---
 hw/ide/atapi.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/hw/ide/atapi.c b/hw/ide/atapi.c
index aec20f968d..0c4f0f22c8 100644
--- a/hw/ide/atapi.c
+++ b/hw/ide/atapi.c
@@ -144,13 +144,15 @@ static int cd_read_sector(IDEState *s)
 {
     int et = s->elementary_transfer_size;
     int skip = s->io_buffer_index;
-    int nsec = DIV_ROUND_UP(skip + et, s->cd_sector_size);
+    int nsec;
 
     if (s->cd_sector_size != 2048 && s->cd_sector_size != 2352) {
         block_acct_invalid(blk_get_stats(s->blk), BLOCK_ACCT_READ);
         return -EINVAL;
     }
 
+    nsec = DIV_ROUND_UP(skip + et, s->cd_sector_size);
+
     /* a burst is bounded by the byte count limit, so it fits io_buffer */
     assert(nsec * s->cd_sector_size <= s->io_buffer_total_len);
 
-- 
2.55.0


