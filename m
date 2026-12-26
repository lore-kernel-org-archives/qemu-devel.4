Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B34606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:49:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=m8D9dnCv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhU1d-00015D-VL; Sat, 26 Dec 2026 10:49:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTzA-0005r6-GF; Sat, 26 Dec 2026 10:47:09 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTz8-0004BQ-QA; Sat, 26 Dec 2026 10:47:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798299552; bh=UrlaTMQrRtEXAKDrNbLNMLA6TdUxlNsq6NXXxqOh2+M=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=m8D9dnCvoKYEJ1u4noJBF3zQwfy/skkJjazgbaDj0LEZDixAev6oeIJzgQFevkNk+
 VpRFe0BDPSJirdOAylTHuu+C7Q6J8GB0mxExUSoZMmKVqz7rrpQZtGfiAf4mNJdwq2
 8o0GQ6gUxxhgqliiHcvTuh8QIYTFkskZ8NPXPxrsaQmi3dh/GX6BQv8TPVCCFQUtDF
 Mq0/WQFHcBiD43V00NOV3SVRpe7xnFNMZ1XWGta0uriGd0Vgho2+HG8SFUmuIL9uRw
 HTt6FSe1rzi50cgWPi41SGm2zWkx8YJ+5gM9J0hxo9I5jY6gZDLVM5ePMTfqqEbPaL
 zz+CJcHbsG8zw==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 96C361F63FD;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 93BAC4802DF;
 Sat, 26 Dec 2026 18:39:12 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 1A3C5107B23; Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Mohamed Mediouni <mohamed.mediouni@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Peter Maydell <peter.maydell@linaro.org>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-10.0.17 58/92] hw/intc: gicv2m: disable KVM integration when
 not using KVM
Date: Sat, 26 Dec 2026 18:37:44 +0300
Message-ID: <20261226153825.1140725-6-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <qemu-stable-10.0.17-20261226183657@cover.tls.msk.ru>
References: <qemu-stable-10.0.17-20261226183657@cover.tls.msk.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=212.248.84.144; envelope-from=mjt@tls.msk.ru;
 helo=isrv.corpit.ru
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 SUBJECT_DRUG_GAP_L=1.561 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-22.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,SUBJECT_DRUG_GAP_L,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mohamed Mediouni <mohamed.mediouni@linaro.org>

Fix an issue where KVM's irqfd code path used
despite KVM being disabled.

Fixes: 9718e4ae3 ("arm_gicv2m: set kvm_gsi_direct_mapping and kvm_msi_via_irqfd_allowed")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5022
Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Message-id: 20261130204811.60370-1-mohamed@unpredictable.fr
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
(cherry picked from commit 9e648b83baa8e52248ceb5a361536670c92b7870)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/hw/intc/arm_gicv2m.c b/hw/intc/arm_gicv2m.c
index 3a8c62698c8..f1e37d811aa 100644
--- a/hw/intc/arm_gicv2m.c
+++ b/hw/intc/arm_gicv2m.c
@@ -156,8 +156,10 @@ static void gicv2m_realize(DeviceState *dev, Error **errp)
     }
 
     msi_nonbroken = true;
-    kvm_gsi_direct_mapping = true;
-    kvm_msi_via_irqfd_allowed = kvm_irqfds_enabled();
+    if (kvm_enabled()) {
+        kvm_gsi_direct_mapping = true;
+        kvm_msi_via_irqfd_allowed = kvm_irqfds_enabled();
+    }
 }
 
 static void gicv2m_init(Object *obj)
-- 
2.47.3


