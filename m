Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF8D606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 20:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=eb224zqQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgSgh-0004yv-CV; Wed, 23 Dec 2026 15:11:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex@amutable.com>) id 1xgSgc-0004xP-1J
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 15:11:47 -0500
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex@amutable.com>) id 1xgSgY-00073G-FD
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 15:11:45 -0500
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4ee39ea767aso1791454f8f.1
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 12:11:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1798056700; x=1798661500;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=IDD+Ie6O+aA7C5RObzklnHwXbkqUhvs+7adeHO/FYe4=;
 b=eb224zqQdl3wsynMLwgP7U0OzY6GrKua//qTh/eMPxpgPmIIv4VDaf2nGI4QR1YQvE
 fviKuyZxFkPE7eKUw1mQ3zw4pJEzqR/8GH1h5dSFqTLSBjaQ6rBo3lIG/xNZCZsDKmFy
 6MlwWjchJiss3/UHfKadiRJMi4Q85QJWm9XjqqzNk/MGdDGbqx/l1reNxY1aYv2C2WER
 7rSRtOPVPUI4YD8IW8e2PAu20JLzxXAkR7+u1qdg7edXN0WH9eLQkhQhjcfwa0h1XlOc
 2A3x9eCg/A7x1/JYK2jLkZtrtITlBKdIS2mwldX+LjGfvFo0oobSZZHxOaNPYKyffy34
 UKkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798056700; x=1798661500;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IDD+Ie6O+aA7C5RObzklnHwXbkqUhvs+7adeHO/FYe4=;
 b=BI1yjkfSRr+kCL7/uSap+JT3ac54c+zPRBnNTxWiuNpMXiNSXnVrhoJVC7yjOlL2LA
 R/ERL3gd09mXrKc5caHCkeZ3xj4Hw7seJxFOFxJMaG61KZuMUfiSSreCCbSNySkrhuYq
 TJIP7SuE8Ew3Sel5Xh3p5rB5Trv5zyDaVR5WsFuunyV1eg+lKjnE0pfvo9ENHf+egYUX
 J0gZDw4YHDsxkoMA/Mi/I+yoMXmHrWzMtoyeivVT5d6hbfSHqMQ+T9R33Sk+ixRRSd+D
 1FHW4bDJD5fVL1Cflx9pLOKNw/6C4yrZA4SxPp9majnKAXk8ZSH9NmDYAS715Qiq2TNl
 bDww==
X-Gm-Message-State: AB4q+uGDqrFIAWOai8rsuLwZ4A2JRxL/6/d/szM2/q5G5ChKNNVbaEji
 4REY10yU19uFBwIYSTyS8DZK31mTfw2OtRVxZsDC6SsiIb0C2ZwJKFbb84s6F+gIdXdRDMde14u
 bwVqLniSr
X-Gm-Gg: AZFdTZd2WVac9/Xz3UMcUSjbFuTljeVORDz62UsvkvlkNll5THN5bUPF8Z9V3ZPFQne
 dve4uHbzDheWi+FlbV2KsNvwP+wpEu2mMX5UUikadZrpgzIUUzynY1G1R3tKE6b5HxUfqSoimTm
 BEIvl8fhUG7iLVZ0w5ksznSi65W3ezu24rYZUET4St3TWSDLzfsZ8OimEEDK3nnFk1Gt3f1ksuI
 H5syTVyKZzYwvb1i5BGqe8nzVVt4thi0RlLAIlUcfAV+RoS9v9gkPl6NojBe47WHzVC7orT9ho9
 Cck+Uwp/XVdTXi4+6BuYu3Xlk5IWIXX0AW0nozUfRhhSTLq+pnCzPlqONUWH42HaFEbfvClhSma
 HDfsk5Z36Fd6y17w8UJjoBwKOYSLMSeJE2+RXqjD4BSqHxm0cPDWFEbznYyAUAcuupYXUM7vLUb
 MItWEEy80CuaBMk1zeeCpwvQkxmqEpndC2vvVBv1L97LkqZRKYmB92GRhnTQLvlt0Tg9EpLUB3h
 9tMqKMY4K21dCZQzSoP0Y9ZLf7aYd119lRPNkQLyjKeDIfS84Hb9N51H8NXO98JwrYgIVy5Y3lr
 7oUT05pTH2ebrZHH5nA+Qx4dJwobWOACofZLsAwn9Ndl2mKDkgqWf5D/m4dE49zTbwbwdpiAkDu
 0aZJvdaklKxsa55kiE60fFMJgLLn+WrABOR8E3A==
X-Received: by 2002:a05:6000:200c:b0:4ef:e7b4:1438 with SMTP id
 ffacd0b85a97d-4effb74f116mr14031554f8f.0.1798056700134; 
 Wed, 23 Dec 2026 12:11:40 -0800 (PST)
Received: from alex-t14g7.lan
 (p200300cf57139e0056a89d846219f903.dip0.t-ipconnect.de.
 [2003:cf:5713:9e00:56a8:9d84:6219:f903])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13ea1423fsm7904060f8f.0.2026.12.23.12.11.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 12:11:39 -0800 (PST)
From: Alexander Mikhalitsyn <alex@amutable.com>
To: qemu-devel@nongnu.org
Cc: Jesper Devantier <foss@defmacro.it>, qemu-block@nongnu.org,
 =?UTF-8?q?St=C3=A9phane=20Graber?= <stgraber@stgraber.org>,
 Keith Busch <kbusch@kernel.org>, Klaus Jensen <its@irrelevant.dk>,
 Alexander Mikhalitsyn <alex@amutable.com>, qemu-stable@nongnu.org
Subject: [PATCH] hw/nvme: remove assert on empty or full CQ after
 nvme_post_cqes
Date: Wed, 23 Dec 2026 21:11:38 +0100
Message-ID: <20261223201138.195023-1-alex@amutable.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42d;
 envelope-from=alex@amutable.com; helo=mail-wr1-x42d.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For some reason I assumed that after nvme_post_cqes() we can get
either:
- completely empty cq->req_list (all CQEs were written to guest's
                                 memory)
- non-empty cq->req_list with nvme_cq_full(cq)

This is not correct. In fact, after nvme_post_cqes() run, some
cq->req_list entries can be left (if pci_dma_write() fails).

Let's correct my comment and also remove that assertion.

Cc: qemu-stable@nongnu.org
Fixes: 9d378cab537d ("hw/nvme: add basic live migration support")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5164
Signed-off-by: Alexander Mikhalitsyn <alex@amutable.com>
---
 hw/nvme/ctrl.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/hw/nvme/ctrl.c b/hw/nvme/ctrl.c
index 5755aad1fa..386e41384a 100644
--- a/hw/nvme/ctrl.c
+++ b/hw/nvme/ctrl.c
@@ -10341,7 +10341,7 @@ static bool nvme_ctrl_pre_save(void *opaque, Error **errp)
         }
 
         qemu_bh_cancel(cq->bh);
-        /* this should empty cq->req_list unless CQ is full */
+        /* try to empty cq->req_list */
         nvme_post_cqes(cq);
 
         trace_pci_nvme_pre_save_cq_req_check(n, i,
@@ -10350,8 +10350,6 @@ static bool nvme_ctrl_pre_save(void *opaque, Error **errp)
         if (!QTAILQ_EMPTY(&cq->req_list)) {
             NvmeRequest *req;
 
-            assert(nvme_cq_full(cq));
-
             QTAILQ_FOREACH(req, &cq->req_list, entry) {
                 trace_pci_nvme_pre_save_cq_unposted_cqe(
                                             n, i, nvme_cid(req),
-- 
2.47.3


