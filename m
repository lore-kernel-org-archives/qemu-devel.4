Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62140606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 21:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aF2b6qBY;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XHn/6phS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjO8P-0002Yd-VN; Thu, 31 Dec 2026 16:56:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xjO8N-0002Y3-WA
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 16:56:32 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xjO8M-0003oe-A3
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 16:56:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798754189;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=l1Qg3LQ3LO7V7dxn17KNCAY8BfJNlf4502KPIAbTvd4=;
 b=aF2b6qBYzN6l9O/5H5n9X5g8EF/pt1zw2xWETKSWMnPqlXzx5onr4kYJ++BgV0/8pYQ5oi
 1F3HE8xlPKEBswuFS2meWnpevXbl+97WaX0z3syWHXcInN10aGeB5zUKieP6phdZQzQHka
 23t3P4UsvEfjQI+dyw/RJ8+P3qxh6CQ=
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-503-K8s6QF7sML-h5Ay8Oi08Qg-1; Thu, 31 Dec 2026 21:56:27 +0000
X-MC-Unique: K8s6QF7sML-h5Ay8Oi08Qg-1
X-Mimecast-MFC-AGG-ID: K8s6QF7sML-h5Ay8Oi08Qg_1798754187
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-5624af66fcdso42903591cf.1
 for <qemu-devel@nongnu.org>; Thu, 31 Dec 2026 13:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798754187; x=1799358987; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=l1Qg3LQ3LO7V7dxn17KNCAY8BfJNlf4502KPIAbTvd4=;
 b=XHn/6phSfhHha2cHdOOf2BmzFv0LfjIyjCUkKHbJpZwN4BhjHywVAC6LZvrenYm+b/
 OGIHHqyxjuMdZKl/lpQ+Q8eDUn4p2rg5NoQp9dJCIs++V/XtN4n1XRlloLe0hmlp10rc
 JjBSaX/tUiJuxcaurF6t46w2/Vz0qGDGN4DV7fRuZGGoXt0uAzRE27lZQu5asiFR8ffY
 qBidr9l0GD2AA3V0igZCEgkAbGj8afe+rgBhVH+06cP0JlmVJYF/0m4rMPE76d69avqz
 unVJZierpJ7qNP9zTqmSMDtto3GSilFj4FPlY5R59Xer6mSVfI4SOcdJQAgBou/ki8Pf
 B1mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798754187; x=1799358987;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=l1Qg3LQ3LO7V7dxn17KNCAY8BfJNlf4502KPIAbTvd4=;
 b=gOlS54+cRQkXgmxTBIGDaQqZ7NqvAtz1/Xw1oTRpEqAqbiv0n1DEEq2fQWvFCZ/a/I
 X/reAqYadln1Or/0u7eadpeOwMsnEBSWFHvufmtMAfsr3MbZQgyAKx0UBgMbeFMoxI9b
 z4qCiKgs5wsLZg7CMgP1DidAAX6d9T8fDjZ9eFSRK3XxpLots3pvkZpnT7qCKNmAyj+U
 51Vbvb6O6UOHl2C62j8WJ40ma+znlJwdfBiAcjsF+IbeY0waVBAk4FX5BkRUJsuU6N8J
 /vwYrkGC//aIQQZ5cITOL1x2UyLN3t9n/07VVdsDwSEI8lUf5Ua7fdSL1yewSjAGpk6U
 FI/w==
X-Gm-Message-State: AB4q+uE+pJOHzBT62gK+AHd7ZqU9Ngt5dF5pLwh/e9+C4FOy6ZMyfDKb
 +Flg5EjdZwGNV8k5T4aA4bStkWyclRoTc0wYAEgavc7HYfKZI4zR7YVHUTYz/vtYNeVEwrq3pzv
 daCzgPhVgIdIoC7n4yKWEpMS+bu/HP9e1iFQmOt22FXUAQKpYI0GIq0G40KiFoGOqiLjnm/Husm
 Y79c0EsPrX5Ye5yS/nL+DuIRbhwfQk45UpKVPjhA==
X-Gm-Gg: AZFdTZeOSc/fHHqtsOEXNs33RfGw3c2nkHWizKqRy+EfomSPNzEtV/PvwLiKw84ovcL
 +OMFahkINUlu/JvopEnNubo45GlEc5ZkFbn8KeZrLCgp5qS7DFtfuKRbDkrTQ8DFGGHmw4N3N0i
 v6jUw4G9FBFG0n10rgQ8y5BogE73U90Z7bD9L734XLv++liZZ2wXBjmaGDRE/2NsrtLMVmOhYvN
 FL5qd4rP+tVGpcruaygkkm9+7vpG2sraL6rEBiRIERBGrfKHz95vmN80/P+qOx4VvjPugPISSJZ
 oQBkTruw5GnHcLJBa6zKujIJ0AyacgRfNQ83WYBbw9PWJvitjgU47n5OtDA6Yq7Q33o7n4L1lrQ
 65c1ymnKMi9Bpb3Xsii9ejmoUuZRg1pU+IB8IBG0hxGZliVxgoLmLy54=
X-Received: by 2002:a05:622a:120f:b0:560:755c:4b8c with SMTP id
 d75a77b69052e-5608f513483mr532161401cf.71.1798754186953; 
 Thu, 31 Dec 2026 13:56:26 -0800 (PST)
X-Received: by 2002:a05:622a:120f:b0:560:755c:4b8c with SMTP id
 d75a77b69052e-5608f513483mr532161051cf.71.1798754186375; 
 Thu, 31 Dec 2026 13:56:26 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5607c73cae7sm278304441cf.20.2026.12.31.13.56.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 13:56:24 -0800 (PST)
From: Peter Xu <peterx@redhat.com>
To: qemu-devel@nongnu.org
Cc: Fabiano Rosas <farosas@suse.de>, Eric Auger <eric.auger@redhat.com>,
 Juraj Marcin <jmarcin@redhat.com>, peterx@redhat.com,
 Gavin Shan <gshan@redhat.com>, Peter Maydell <peter.maydell@linaro.org>,
 Zhao Liu <zhao1.liu@intel.com>
Subject: [PATCH v3 2/9] rust/hpet: Move vmstate_validate!() check into
 post_load
Date: Thu, 31 Dec 2026 16:56:13 -0500
Message-ID: <20261231215620.2067480-3-peterx@redhat.com>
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

From: Zhao Liu <zhao1.liu@intel.com>

To pave way for removing VMSTATE_VALIDATE() (and vmstate_validate!()),
move the usage of hpet into post_load. To make it safer, loading the
timers with the num_timers, then only check against the wire number at
last.

In addition, drop the test_fn() in the VMStateField of HPETState.timers
- this was duplicated, but now the check in post_load is enough
(and test_fn should not be used for validation).

Originally-by: Peter Xu <peterx@redhat.com>
Signed-off-by: Zhao Liu <zhao1.liu@intel.com>
Link: https://lore.kernel.org/r/20261124095814.437738-3-zhao1.liu@intel.com
Signed-off-by: Peter Xu <peterx@redhat.com>
---
 rust/hw/timer/hpet/src/device.rs | 45 ++++++++++++++++----------------
 1 file changed, 23 insertions(+), 22 deletions(-)

diff --git a/rust/hw/timer/hpet/src/device.rs b/rust/hw/timer/hpet/src/device.rs
index 89ba7a5c4d..c7a2b7f6c2 100644
--- a/rust/hw/timer/hpet/src/device.rs
+++ b/rust/hw/timer/hpet/src/device.rs
@@ -934,10 +934,15 @@ fn pre_save(&self) -> Result<(), migration::Infallible> {
         Ok(())
     }
 
-    fn post_load(&self, _version_id: u8) -> Result<(), migration::Infallible> {
+    fn post_load(&self, _version_id: u8) -> Result<(), migration::InvalidError> {
         let mut regs = self.regs.borrow_mut();
         let cnt = regs.counter;
 
+        /* FIXME: use post_load_errp() to print error message. */
+        if !self.validate_num_timers() {
+            return Err(migration::InvalidError);
+        }
+
         for tn_regs in regs.tn_regs.iter_mut().take(self.num_timers) {
             tn_regs.update_cmp64(cnt);
             tn_regs.last = CLOCK_VIRTUAL.get_ns() - NANOSECONDS_PER_SECOND;
@@ -956,7 +961,7 @@ fn is_offset_needed(&self) -> bool {
         self.regs.borrow().is_hpet_enabled()
     }
 
-    fn validate_num_timers(&self, _version_id: u8) -> bool {
+    fn validate_num_timers(&self) -> bool {
         self.num_timers == self.num_timers_save.get().into()
     }
 }
@@ -1082,8 +1087,6 @@ fn restore_migrated_state(
 
 impl_vmstate_struct!(HPETTimerMigration, VMSTATE_HPET_TIMER);
 
-const VALIDATE_TIMERS_NAME: &CStr = c"num_timers must match";
-
 // HPETRegistersMigration is generated by ToMigrationState macro.
 impl_vmstate_struct!(
     HPETRegistersMigration,
@@ -1099,24 +1102,22 @@ fn restore_migrated_state(
         .build()
 );
 
-const VMSTATE_HPET: VMStateDescription<HPETState> =
-    VMStateDescriptionBuilder::<HPETState>::new()
-        .name(c"hpet")
-        .version_id(2)
-        .minimum_version_id(2)
-        .pre_save(&HPETState::pre_save)
-        .post_load(&HPETState::post_load)
-        .fields(vmstate_fields! {
-            vmstate_of!(HPETState, regs),
-            vmstate_of!(HPETState, num_timers_save),
-            vmstate_validate!(HPETState, VALIDATE_TIMERS_NAME, HPETState::validate_num_timers),
-            vmstate_of!(HPETState, timers[0 .. num_timers_save], HPETState::validate_num_timers).with_version_id(0),
-        })
-        .subsections(vmstate_subsections!(
-            VMSTATE_HPET_RTC_IRQ_LEVEL,
-            VMSTATE_HPET_OFFSET,
-        ))
-        .build();
+const VMSTATE_HPET: VMStateDescription<HPETState> = VMStateDescriptionBuilder::<HPETState>::new()
+    .name(c"hpet")
+    .version_id(2)
+    .minimum_version_id(2)
+    .pre_save(&HPETState::pre_save)
+    .post_load(&HPETState::post_load)
+    .fields(vmstate_fields! {
+        vmstate_of!(HPETState, regs),
+        vmstate_of!(HPETState, num_timers_save),
+        vmstate_of!(HPETState, timers[0 .. num_timers]).with_version_id(0),
+    })
+    .subsections(vmstate_subsections!(
+        VMSTATE_HPET_RTC_IRQ_LEVEL,
+        VMSTATE_HPET_OFFSET,
+    ))
+    .build();
 
 impl DeviceImpl for HPETState {
     const VMSTATE: Option<VMStateDescription<Self>> = Some(VMSTATE_HPET);
-- 
2.56.0


