Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C1A5606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 21:57:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iFosyy1V;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MYXUDqnx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjO8Y-0002bm-KN; Thu, 31 Dec 2026 16:56:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xjO8W-0002ap-Ds
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 16:56:40 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xjO8U-0005Bp-Kb
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 16:56:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798754198;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=SWXrbqJoIWI67nNPfPVrmoK5FoKi8MMDx293CLAjU/U=;
 b=iFosyy1VR0uW0/AyQhu6vNURrU6bF1OsL1QHWpFUHwUnl6jKqe+f3aKSZbQHpumt9Rshbi
 1zQPIkpiOuyUDY935pXWHxGVRit0YNAvRkgEKPWz4nun855mLIeGS5cSWLCAeO3j4Xpeln
 fVWvVI3roXzAUi8DeiqXaPcyuf4w3HA=
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-592-4Nmk4LxAMBK0ERRAI1OKVA-1; Thu, 31 Dec 2026 21:56:34 +0000
X-MC-Unique: 4Nmk4LxAMBK0ERRAI1OKVA-1
X-Mimecast-MFC-AGG-ID: 4Nmk4LxAMBK0ERRAI1OKVA_1798754193
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-56081472473so89221851cf.0
 for <qemu-devel@nongnu.org>; Thu, 31 Dec 2026 13:56:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798754193; x=1799358993; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SWXrbqJoIWI67nNPfPVrmoK5FoKi8MMDx293CLAjU/U=;
 b=MYXUDqnxrYZEd9c2Dkrp7Gk4lbHlQh21/WE4AMYl0qWsEacXrnKz2J6xLQP60fsyde
 8B1OB7vmX7B/x26TxkRJT2m2i8R2JR+Il1gwUES8WngicUeEN109Dr65H3AsBRqYwXgO
 eLHpZqJYY5v1RS9HxN2FxkZNTeh6LPGYegzqw/h8/bo9KI5pLNvi9a1s231cXoYhfoVC
 QrC3eZq6ZuX+XJ/xImNS5OgoK0puacCfBne9yDFiLMYqeNvEI/foAzFjHh4VcEy1AtEF
 TWGudlxSO8dpou4neClHK93T6yMu45aBNdzdjMMzhxcL+/0Xs1oklTRldkgeu2LP7xLR
 Uoxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798754193; x=1799358993;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=SWXrbqJoIWI67nNPfPVrmoK5FoKi8MMDx293CLAjU/U=;
 b=vClRbBXaPHeECDtdDK31ZrWY6aIYv2oRrmekw3A8IKBXRTKStmH1nmB8VYpvLhGrQp
 2h0LrVMuAo27jkaylt7+VQP+HLjiA6A1U0oFnWP0NQRxq9Pq+ejN8qt9k1ZK677aFT2P
 Bu/kffCo3G2d8o9FnBt7MZEVsCC3G5YZOs5wTbggAD4OhX0i2tqZ30+sfoOxxd4dldjr
 kVt/EInzoIG2o8fuB+PJaURp2M31EtFiPHvgWslCtg2v6isUOgCaD1p5lJ0s+P/5/+5H
 53NEdO2FePu0uRqKz3+E3pKtSvqrBWj5IzmaXHewOg2DDBWduLkvYxyQ69MguqZYCORi
 cMdw==
X-Gm-Message-State: AB4q+uGEona8vZGxoBL+og5++sLIYHLLz+KCwaKTIRknOnGlEIZ5W3+r
 ur5ksKnDuEm6OoQ9UF52sj0VkM5PcDahT5fDLF2v5WD9HBZqChtKlCmq5MbCxxsqHGjxYwqcN9e
 pAsBmaeW0XXTJm6bIiu9qpnbOUBWR6t0Vl8Tj/QrAhaBzosi1jQK35duLbJE58GFA4jzcTVqKeJ
 boAS5M5F//ykMrXFzIK2uvTnYiJjccV86fjMDCtg==
X-Gm-Gg: AZFdTZehWl5Z2xnV2xg1Zph5UegrGi0Sfbpf9FX7M3+d+TkLqwn+Oi0AUZsbArbUV1s
 Aln0UYuiuyCJLz+TQ6DBa+0o3Huc0OkkV3LNrlQ5bk3j3T8eMwB5ZY/hF4ClNOyapNtOKtsz1lD
 iwdaaOkvSogyI3Gw5vgLL24GUSYd7XTuj71QXsWhK5UHh5qJn0V81C6zfJ1HbYfektS6i31GEmX
 bbEbtAdUCE3mb5bXFl/wlMM9nKJD53C02ZFI9H4xyyLDS8Fh00b8Iam1Fr1DgpSKF+TCwn4Wpmp
 iztbRTx9M7JQLtAYqTQXGY4KT3HxQcIlfqz4Q3GY2Qyzvi6PNg0O/xdIn+N1au0z/9JTPnwpj34
 HDIscBSHG4Kj6N8zwhSBw20ScBUpLk7R1Qq75y9NgSHGbPor7j2GI4LE=
X-Received: by 2002:a05:622a:30c:b0:560:82f8:2a84 with SMTP id
 d75a77b69052e-5608f43f5aemr486821511cf.26.1798754193536; 
 Thu, 31 Dec 2026 13:56:33 -0800 (PST)
X-Received: by 2002:a05:622a:30c:b0:560:82f8:2a84 with SMTP id
 d75a77b69052e-5608f43f5aemr486821281cf.26.1798754192982; 
 Thu, 31 Dec 2026 13:56:32 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9246ef15f87sm319759536d6.8.2026.12.31.13.56.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 13:56:32 -0800 (PST)
From: Peter Xu <peterx@redhat.com>
To: qemu-devel@nongnu.org
Cc: Fabiano Rosas <farosas@suse.de>, Eric Auger <eric.auger@redhat.com>,
 Juraj Marcin <jmarcin@redhat.com>, peterx@redhat.com,
 Gavin Shan <gshan@redhat.com>, Peter Maydell <peter.maydell@linaro.org>,
 "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH v3 6/9] hpet: Move VMSTATE_VALIDATE() check into post_load
Date: Thu, 31 Dec 2026 16:56:17 -0500
Message-ID: <20261231215620.2067480-7-peterx@redhat.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261231215620.2067480-1-peterx@redhat.com>
References: <20261231215620.2067480-1-peterx@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.751,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

To pave way for removing VMSTATE_VALIDATE(), move the usage of hpet into
post_load.  To make it safer, loading the timers with the num_timers, then
only check against the wire number at last.

Cc: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Peter Xu <peterx@redhat.com>
---
 hw/timer/hpet.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/hw/timer/hpet.c b/hw/timer/hpet.c
index 42285cff76..85cd26a454 100644
--- a/hw/timer/hpet.c
+++ b/hw/timer/hpet.c
@@ -254,25 +254,28 @@ static int hpet_pre_save(void *opaque)
     return 0;
 }
 
-static bool hpet_validate_num_timers(void *opaque, int version_id)
+static bool hpet_validate_num_timers(HPETState *s)
 {
-    HPETState *s = opaque;
-
     return s->num_timers == s->num_timers_save;
 }
 
-static int hpet_post_load(void *opaque, int version_id)
+static bool hpet_post_load(void *opaque, int version_id, Error **errp)
 {
     HPETState *s = opaque;
     int i;
 
+    if (!hpet_validate_num_timers(s)) {
+        error_setg(errp, "num_timers must match");
+        return false;
+    }
+
     for (i = 0; i < s->num_timers; i++) {
         HPETTimer *t = &s->timer[i];
         t->cmp64 = hpet_calculate_cmp64(t, s->hpet_counter, t->cmp);
         t->last = qemu_clock_get_ns(QEMU_CLOCK_VIRTUAL) - NANOSECONDS_PER_SECOND;
     }
 
-    return 0;
+    return true;
 }
 
 static bool hpet_offset_needed(void *opaque)
@@ -332,14 +335,13 @@ static const VMStateDescription vmstate_hpet = {
     .version_id = 2,
     .minimum_version_id = 2,
     .pre_save = hpet_pre_save,
-    .post_load = hpet_post_load,
+    .post_load_errp = hpet_post_load,
     .fields = (const VMStateField[]) {
         VMSTATE_UINT64(config, HPETState),
         VMSTATE_UINT64(isr, HPETState),
         VMSTATE_UINT64(hpet_counter, HPETState),
         VMSTATE_UINT8(num_timers_save, HPETState),
-        VMSTATE_VALIDATE("num_timers must match", hpet_validate_num_timers),
-        VMSTATE_STRUCT_VARRAY_UINT8(timer, HPETState, num_timers_save, 0,
+        VMSTATE_STRUCT_VARRAY_UINT8(timer, HPETState, num_timers, 0,
                                     vmstate_hpet_timer, HPETTimer),
         VMSTATE_END_OF_LIST()
     },
-- 
2.56.0


