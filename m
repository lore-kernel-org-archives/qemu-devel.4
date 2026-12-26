Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 422CF606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:44:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=tcQQ26IT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhTuD-0003Bn-Ca; Sat, 26 Dec 2026 10:42:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTu5-0002yx-II; Sat, 26 Dec 2026 10:41:53 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTu3-00042C-Tc; Sat, 26 Dec 2026 10:41:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798299551; bh=hRQVzoMYBQZpwDiZYyM5yLQHY9Xfzgy0bRlPNe3D3RY=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=tcQQ26ITw2c6lFCiv5tjCi7buczg5qxDE2k23guZpwmei4w9Z06wG/dKqg7rc5qDJ
 2EGpe1KvDWmnA2m94QYcEOMWN8n5h4o0vSegZyApm1z9MwwwQNByE0YMQgpbG5w/Zw
 g9FNFRUDwEeEh+YhLXbxl6BMQ1bRFwT/C2RKB+0WxXZHR8fyot92cUW1t4Qz13OyXm
 DpDA+J7IT2x9qgila0jjzGHg9e8qMmGu7xOGc/dmlIPYRRJUa3Gtw4Mx01vEkzBuMt
 SkdczIxaNjTQzcp8FV0VcaIedwAphIAvlV/d0d0njk4ZogPC1WuC3joaFrWlzgnDVc
 eHbicZMQClUqw==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 3A4631F63B5;
 Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 347E64802AF;
 Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 9B4CA107ACF; Sat, 26 Dec 2026 18:39:10 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Mohamed Mediouni <mohamed.mediouni@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Peter Maydell <peter.maydell@linaro.org>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-11.1.5 61/97] hw/intc: gicv2m: disable KVM integration when
 not using KVM
Date: Sat, 26 Dec 2026 18:38:09 +0300
Message-ID: <20261226153849.1140905-5-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <qemu-stable-11.1.5-20261226183742@cover.tls.msk.ru>
References: <qemu-stable-11.1.5-20261226183742@cover.tls.msk.ru>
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
index b343e17ca53..c05ab7860a0 100644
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


