Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B216606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 17:08:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=openvz.org header.i=@openvz.org header.a=rsa-sha256 header.s=google header.b=DNj7KXiu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg3Lq-0000MM-TO; Tue, 22 Dec 2026 12:08:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <den@openvz.org>) id 1xg3Lg-0000Kh-Oe
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 12:08:30 -0500
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <den@openvz.org>) id 1xg3Ld-0008KA-Ln
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 12:08:27 -0500
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4ef97ca265dso580874f8f.3
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 09:08:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvz.org; s=google; t=1797959303; x=1798564103; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=j4RkmYPzYkGhUE44qSEBN6PkdfxmnfVaTo4XuM04ZIQ=;
 b=DNj7KXiu7xqjx1cwusUblJIdqxkLGryGEluxW2SSaYaNEwJnkajGSLYeFPVnzs11LR
 m+91BVvbA/e9BWUuxOJ9P1NJy7zpk5gZ2VDgHEhf758rIqfuG4w2VDHuezXDtVGJyuqy
 hewnWMqX5veljfZrfa6TE5n3CJrJFuJDVof2EQNWQ/j0GVII2qO6GYxM/AzOc+eoeBFh
 SB1ksVxPnRLw4aTudfBOA9XJmqlbU1jYISU+CqbTaZ6jTdXcNSHlNVt1zOhlKgpu/YeV
 /jC7sfpU5kvbBhnvgmnb7FG95oXbuJLQ6UxqA9PX7hyk7BNkDV7WmuWX20ptgJFGPx2/
 Mcbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797959303; x=1798564103;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=j4RkmYPzYkGhUE44qSEBN6PkdfxmnfVaTo4XuM04ZIQ=;
 b=10JTiEV+Ssf+MP1QG98L7hvcwgOr5QJ+gMByBBVShJbEZvGZ1d1wFu2l901u6kITOg
 zN9vTGkTeVKnWEB+pcKUpeJHNPHCZAvr4rcXJHSCBeHcmcN0Os+Z9ZXjHhdPO2sOdu3w
 nIeZ1tTCl4gRvImIkrrz+qjhwGDBCq/oX+OZnvtKDvPGgU4XcKkeX4Vd4aWI/ISeC3UO
 G48YWEiMBPDPUzyhayjo60CjZnxXcYABRIBsMhN06KP6cBHf9eG8EEn8j00NqLKrDMPU
 zFqonoMb8ok/H/rYHHK5l2V6QQUH4dyZ1mtv57fJOxlytL+OIDID0QCFYi1USQNpvyhX
 qyrg==
X-Gm-Message-State: AB4q+uHUUbAACpM/CzC64uovDvD59TlLIM9WFxt3KRCtexqmvBz91aDk
 unqBMJEgA9pYsl6Lg0147DQmV9JKqFcBt2U+wu6IqAH0mKDlVrNqDr7HWVfZkbmTxBGQ79GWVR4
 Fz9wu
X-Gm-Gg: AZFdTZeoDhdrTznXS+OmzfKGgEh3Tj0mUPTut6pwMunIDsHGPausM0nhwB2YgzXx6yf
 RCgQ30ugSILQKrxFcWGQWZAcVtVka5IC/dKSEz5AZ7SSYZBuTNkItwBbtDe9yNVpVUZ0QFuP3/o
 /ZFup6SxVthrT/mmqEfZ26OgRPt2iE33YD9pKzAxRgiI25srIy0M+R7S+LAczGfVto3cNn18hAb
 y7eXtcplQB/eEVV1BO2SAsUOBXtQLMdBpu3Tvhe1/u2G4Hs0wosm9AkrUJO1N+sDWCgYHlKu7z1
 Rut3dH0M3BD8QA7qxQ3qQspZ0XfLSUEu00szzk2P4Zj3UK6GP86qj5iIYAyXTLYWvaGk3Ha91Sa
 nffCO9BicI2tLmOcS7p+8OpGOHpUo8vUplc+30lPi0Z9UGG5DKX+7DjWaxOZNBouXZ73G0z20R5
 ZeigMMT2Ytx4Y1yELb7NULH4GD9/9WRIoBVRxKNvlLwgYWxMo19m3w5vT76pO230IvgWiwjnrBy
 Sg+LXh1wt70qXjPvpZ3vXAT5huyTlRwYlKUVG0ZXP95KGO1+L/adkcCdg/ILFhRHK1zIXNEtIkv
 PZ4t5mTxEWWyVU+sUuue27/SV+cK1fb7Q5jdcD2aKXWjfXFs4Q==
X-Received: by 2002:a05:6000:208a:b0:4ec:5a17:5ea8 with SMTP id
 ffacd0b85a97d-4f00e1efaf6mr5429391f8f.57.1797959303277; 
 Tue, 22 Dec 2026 09:08:23 -0800 (PST)
Received: from artemis.sw.ru ([2a06:5b06:b600:300:70b2:2911:8ca9:58b0])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef9d2c7288sm20250362f8f.58.2026.12.22.09.08.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 09:08:22 -0800 (PST)
From: "Denis V. Lunev" <den@openvz.org>
To: qemu-devel@nongnu.org
Cc: den@openvz.org, qemu-stable@nongnu.org, Peter Xu <peterx@redhat.com>,
 Fabiano Rosas <farosas@suse.de>,
 "Maciej S. Szmigiero" <maciej.szmigiero@oracle.com>
Subject: [PATCH 1/2] migration/multifd: fix a source crash when a file fails
 to open
Date: Tue, 22 Dec 2026 18:08:18 +0100
Message-ID: <20261222170820.986978-2-den@openvz.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222170820.986978-1-den@openvz.org>
References: <20261222170820.986978-1-den@openvz.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=den@openvz.org; helo=mail-wr1-x42c.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Denis V. Lunev <den@openvz.org>

Saving a running VM to a file with multifd crashes the source QEMU if a
multifd channel cannot open the file. The VM is lost, as there is no
destination yet. Only the migration should fail, and the VM should keep
running on the source.

This happens, for example, if direct-io is enabled but the fdset given to
QEMU has no descriptor opened with O_DIRECT. The source gets SIGSEGV in:

  multifd_device_state_send_cleanup
  multifd_send_shutdown
  migration_cleanup

On such an error multifd_send_setup() returns before it allocates
multifd_send_device_state, and the cleanup dereferences the NULL pointer.
Migration over a socket is not affected, a failed connection is reported
after the allocation.

Skip this part of the cleanup if the state was never allocated.

Fixes: 0525b91a0b99 ("migration/multifd: Device state transfer support - send side")
Cc: qemu-stable@nongnu.org
Signed-off-by: Denis V. Lunev <den@openvz.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: Fabiano Rosas <farosas@suse.de>
Cc: Maciej S. Szmigiero <maciej.szmigiero@oracle.com>
---
 migration/multifd-device-state.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/migration/multifd-device-state.c b/migration/multifd-device-state.c
index 91d5d81556b..d9941bf09c6 100644
--- a/migration/multifd-device-state.c
+++ b/migration/multifd-device-state.c
@@ -42,6 +42,11 @@ void multifd_device_state_send_setup(void)
 
 void multifd_device_state_send_cleanup(void)
 {
+    /* multifd_send_setup() failed before allocating it */
+    if (!multifd_send_device_state) {
+        return;
+    }
+
     g_clear_pointer(&multifd_send_device_state->threads, thread_pool_free);
     g_clear_pointer(&multifd_send_device_state->send_data,
                     multifd_send_data_free);
-- 
2.55.0


