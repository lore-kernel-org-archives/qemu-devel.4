Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37748606A683
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 21:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KtmIh4nO;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ehwMOi10
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjO8W-0002aQ-2R; Thu, 31 Dec 2026 16:56:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xjO8T-0002Zu-T5
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 16:56:37 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xjO8S-0004ns-8o
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 16:56:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798754195;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=OIyX8WwWxTtrCH8xdUtJ00pjZmUeNlTj8k1eOP+y44M=;
 b=KtmIh4nOC60D36RWl1sb6Fne9MOZ0dU78BGWZtmkeX/YBRlmB03I1a1c8HNUgwIDf4uWh4
 hiu7ngyrFOQyaI3lfgA5XX5ElF4pc0dWLuJgrLMM0D7b5OTbWpyzUxEKAsxu3H1WxqE29s
 M+gTwtglIll5P1eoziGpOA+X+E04Gsw=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-511-S9fSs-l0Os25LsKUxik8yg-1; Thu, 31 Dec 2026 21:56:33 +0000
X-MC-Unique: S9fSs-l0Os25LsKUxik8yg-1
X-Mimecast-MFC-AGG-ID: S9fSs-l0Os25LsKUxik8yg_1798754192
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-9531f865af0so1480402885a.2
 for <qemu-devel@nongnu.org>; Thu, 31 Dec 2026 13:56:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798754192; x=1799358992; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OIyX8WwWxTtrCH8xdUtJ00pjZmUeNlTj8k1eOP+y44M=;
 b=ehwMOi10EehpL+MmIH3Ysq+0/8of2eej/+Z7inBY2iJBYMd+yVDMe4UsQcD8NdXvNh
 28/jmQiKiXU0wpKbw1uPTogaBAaKNhd67KiXXtTiWrIC7nRwaKemQpetRMtYeRzSw5Xy
 hwMt9IWGgO+SgK1QWNjE3a7sc77tsQh9h54mlHCuppp3/37ss9lyzedLkp/A1dupFDGb
 hyFxh168QdunbVgVGMl5hXvLc4qYv5s6Ba0nj/a3sVTtjosigIkQt9kQjKMykUcq2NMr
 UjVHgRHX1a0AZIpGAMipS6JO6AEGxnado/FCoBijhB5zmUpvsq0EDFHlr/IxwIQiOMST
 E0+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798754192; x=1799358992;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OIyX8WwWxTtrCH8xdUtJ00pjZmUeNlTj8k1eOP+y44M=;
 b=b+OMgXWLgjV4reOLaGnZurrOu2MY+3AGUSrIHWHtJdTKQA5r/RkeeB8/P4PfPeXmo/
 8V6VQ6VFBqfbTAMeOpBFpue69XaMHTQoIgw++EPR3SuOQoHAIapzU+QLLpYruVW5LTZZ
 +Rtv6p/PcFDZ6BM5Whs3IccY6BYkIfGluA909oxu43JoVY435RbM1T+zWP8TXX/hyEDQ
 +cHQeXNEq8JlK2ETt31oOlzMxWQv7Gi22qcLbz5JgReb1lmyYIUSap1kw4dM15sZ24Eg
 NrmUtDqQmwkjgAl/sOo9MqLlZwlnlAki+hkz6Tu95WFNag0vlT4Pts1SRaU1QGo6rs5o
 Icxw==
X-Gm-Message-State: AB4q+uEL9XSWLwhUBnwrw5Adeo3At67jix21UiNsC+99aVXg25j3dMF4
 N83C6kkBybwXBc6mCQ4b4Q9UGbKapjWy/itM1+CMwTKJ6/y5EKSQG/oy6D0CejAH6OvZURvvv1b
 sVqOLr7h3s/Sr1iwBF/YDHwOkDbEcquNxdVQEPb0oy2eNFHV8ZlcXOWac1pB/OJdcGAKokH7AVE
 sWGnxV8nl6CP7EX1dq8/WnAGCG60S7hLFmPM+D3w==
X-Gm-Gg: AZFdTZfjqR1Vk1fbBEksusohUje/T8/6KoLLpjWpgDgdC0f7uck7cHdj2x5RkLlM6W3
 Df4ljQj2pfzLr5YywoRjUBRsiXskI7WYGoEFPWCyDp/rCv2HSrwJwLAsjyeI1evwmL/nOUQOldY
 1LlzvZ1oudDjNqz20fedSkOAFCdX4MxN40Qz1wivzvZQW6qW66fB2JTrKUlvl9XD9jiL5GNb+qW
 xKTGPMnGuiTqNv/RZZHcPBmESmJ1OlMHNjQV0eiOWwWSEvkkTVQqpWgSK8DlLg2lh2eyahieUiY
 HCv+/CsCz2rDoIy8Cver2pIQeiFHA5iDLn4ygLWpI0gp+zvUu2c5Sq1ygrMBPFXma3YRcN/Q+BS
 A9N9BOuslKsvbyieBL2dfcfXIJH8jeY7IT0fyGZTXO7HCdpgdQXs7ggg=
X-Received: by 2002:ad4:5c64:0:b0:926:4ff3:14cd with SMTP id
 6a1803df08f44-9264ff3160emr465751676d6.2.1798754192278; 
 Thu, 31 Dec 2026 13:56:32 -0800 (PST)
X-Received: by 2002:ad4:5c64:0:b0:926:4ff3:14cd with SMTP id
 6a1803df08f44-9264ff3160emr465751336d6.2.1798754191452; 
 Thu, 31 Dec 2026 13:56:31 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9248204e122sm299798106d6.20.2026.12.31.13.56.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 13:56:30 -0800 (PST)
From: Peter Xu <peterx@redhat.com>
To: qemu-devel@nongnu.org
Cc: Fabiano Rosas <farosas@suse.de>, Eric Auger <eric.auger@redhat.com>,
 Juraj Marcin <jmarcin@redhat.com>, peterx@redhat.com,
 Gavin Shan <gshan@redhat.com>, Peter Maydell <peter.maydell@linaro.org>,
 qemu-arm@nongnu.org
Subject: [PATCH v3 5/9] hw/gpio/zaurus: Move VMSTATE_VALIDATE() check into
 post_load_errp()
Date: Thu, 31 Dec 2026 16:56:16 -0500
Message-ID: <20261231215620.2067480-6-peterx@redhat.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261231215620.2067480-1-peterx@redhat.com>
References: <20261231215620.2067480-1-peterx@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.751,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

To pave way for removing VMSTATE_VALIDATE(), remove the use in this file by
moving it into the post_load_errp().

Cc: Peter Maydell <peter.maydell@linaro.org>
Cc: qemu-arm@nongnu.org
Signed-off-by: Peter Xu <peterx@redhat.com>
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/gpio/zaurus.c | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/hw/gpio/zaurus.c b/hw/gpio/zaurus.c
index 3cf626a550..ede28f0929 100644
--- a/hw/gpio/zaurus.c
+++ b/hw/gpio/zaurus.c
@@ -23,6 +23,7 @@
 #include "qemu/module.h"
 #include "qemu/log.h"
 #include "qom/object.h"
+#include "qapi/error.h"
 
 /* SCOOP devices */
 
@@ -188,12 +189,19 @@ static void scoop_init(Object *obj)
     sysbus_init_mmio(sbd, &s->iomem);
 }
 
-static int scoop_post_load(void *opaque, int version_id)
+static bool scoop_post_load(void *opaque, int version_id, Error **errp)
 {
     ScoopInfo *s = (ScoopInfo *) opaque;
     int i;
     uint32_t level;
 
+    if (s->prev_level & 0xffff0000 ||
+        s->gpio_level & 0xffff0000 ||
+        s->gpio_dir & 0xffff0000) {
+        error_setg(errp, "irq levels are not 16-bits");
+        return false;
+    }
+
     level = s->gpio_level & s->gpio_dir;
 
     for (i = 0; i < 16; i++) {
@@ -202,7 +210,7 @@ static int scoop_post_load(void *opaque, int version_id)
 
     s->prev_level = level;
 
-    return 0;
+    return true;
 }
 
 static bool is_version_0(void *opaque, int version_id)
@@ -210,27 +218,17 @@ static bool is_version_0(void *opaque, int version_id)
     return version_id == 0;
 }
 
-static bool vmstate_scoop_validate(void *opaque, int version_id)
-{
-    ScoopInfo *s = opaque;
-
-    return !(s->prev_level & 0xffff0000) &&
-        !(s->gpio_level & 0xffff0000) &&
-        !(s->gpio_dir & 0xffff0000);
-}
-
 static const VMStateDescription vmstate_scoop_regs = {
     .name = "scoop",
     .version_id = 1,
     .minimum_version_id = 0,
-    .post_load = scoop_post_load,
+    .post_load_errp = scoop_post_load,
     .fields = (const VMStateField[]) {
         VMSTATE_UINT16(status, ScoopInfo),
         VMSTATE_UINT16(power, ScoopInfo),
         VMSTATE_UINT32(gpio_level, ScoopInfo),
         VMSTATE_UINT32(gpio_dir, ScoopInfo),
         VMSTATE_UINT32(prev_level, ScoopInfo),
-        VMSTATE_VALIDATE("irq levels are 16 bit", vmstate_scoop_validate),
         VMSTATE_UINT16(mcr, ScoopInfo),
         VMSTATE_UINT16(cdr, ScoopInfo),
         VMSTATE_UINT16(ccr, ScoopInfo),
-- 
2.56.0


