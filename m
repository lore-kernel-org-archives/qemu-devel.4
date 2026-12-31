Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0F7606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 21:57:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WXdMYs41;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EQ7EpXZS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjO8R-0002Z8-DD; Thu, 31 Dec 2026 16:56:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xjO8P-0002Yb-TD
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 16:56:33 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xjO8N-000453-QH
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 16:56:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798754191;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=sJvie1o+hdDvsHvqpC1jKetF2TiTISIEGLTx8zoN3dU=;
 b=WXdMYs41OBRln4pYWES3S+rzsjS2CqbJOq5XTxPNfkKqPu59VsiXSKOwGNX3EhgvZkTad6
 Y8moUpZ/apUAXcaOAAgXLjYOVB5PSobWCEJUTRrksnN4LVm9X6LHxKI2i4CM6G02xRixzK
 uj7eSvZ4y5BydPDtH1TUcCmuQAoON/k=
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-688-VJCbnFu8OMmKVyEgEFa49A-1; Thu, 31 Dec 2026 21:56:29 +0000
X-MC-Unique: VJCbnFu8OMmKVyEgEFa49A-1
X-Mimecast-MFC-AGG-ID: VJCbnFu8OMmKVyEgEFa49A_1798754188
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-9267cf59cb3so70244646d6.1
 for <qemu-devel@nongnu.org>; Thu, 31 Dec 2026 13:56:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798754188; x=1799358988; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sJvie1o+hdDvsHvqpC1jKetF2TiTISIEGLTx8zoN3dU=;
 b=EQ7EpXZSK65p180IpRlHqtMFIR2c1lqz1m7kHl4D0GffoJrW0RmNx/CvXz4dvI/87m
 j3+PXG41oSbqVCt9MXeu2/VrkrWnsZDkDQ+lIFh+5oa2OLY26ehBZcmeBOKTAleWAR7p
 VlaikrTuBsJjdH9c9v/IHthad5NB0HIuRElXCA8w73Svi4/pNU06sRFkDQ4ppegwF057
 oMFR6mWR4fRhS+8XX3NWZ3Kbc2SECXEfRfY5n4b7zWXo8i/I9DX8/ZSYdoyE6J3Srndk
 eJRg3lMYaiH2LLzjxQ/OfqgvldjVzOKzcV7w0Oz55kM8QiihiwJu5+VkbuPSY676HlVM
 aRPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798754188; x=1799358988;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sJvie1o+hdDvsHvqpC1jKetF2TiTISIEGLTx8zoN3dU=;
 b=cSZBrdyvDkqy/5ywDorJadKf/95PhhjFezjJ1/0Vf0f7NmYpxLjhBHZSr1ne/MawTy
 E0vDhsploODXujVFiil5wSLG+uNtprp9gjUJP46pm9tcxgII5xU6nnvRxtoiD3sFXfuu
 /wIXrffPZZlVFOJtE4kwwP1R5YfhgKSzTtwulT3ol5OpAeYvAp8c2/89+dd8VQyYqrCz
 nWS6Mih6pECycjS0k4yq0F4A+dOFSi5Wyfs06Qm1rRMNDlU6HIpiE0Sydact2r8J1b2Z
 fliFog7UJ5RgnY/EnxlxhFwh71vsBm7LUbohv3E4EaJ+ffi0Jiz7PgVD7nlrnOTfEIPB
 7YKA==
X-Gm-Message-State: AB4q+uGW507aAXFqgOBN4cY8jpEtWUJnUZptwpprO/mwq2C2pwQzBp5K
 vjlg0ZYyaButdU1M/pp3D0vPKAI33TQpe7UGkuok0flBekjGrBuIVCqAyA2DfaJTtknbpmuTPaS
 iZ9Bq8OdwjxrzMNI9i2M+iVd2XQ566IoBkGGnWLLbO1QP6t8X4XYGmX9lJysBXqPEoWjc8lGgOT
 01rhFV5Qsi+FP5Z76nt5ZQLObZudSd8Nr7j9W84A==
X-Gm-Gg: AZFdTZemQMkPOlJ69VliHu1nvhO2XwNlBhHDKGTkGWObQPP+EYMmWGO+oi22DbbHuFs
 MFrhPu0AMd8U/Bqu8W8XpYyUp1yy1zwrbX8Pq0EpmyxyQw6JOaeU8E981Hz7HlFm/7KXKMr3Tp6
 /3ch9TD7kYbYcbB8Z1jCHuShaVRxliieWiAOu8ydNVCVsD6RzownBsP3UbIZ8B+js21HpZQdaq+
 AbEIzveFK3215qGAJjP8F503ufL2GsLwpj8ypB+k9hdKUEFGf4DEGij6rYcMj0Ifdp3Fx8cVs81
 EthkI2tAeuCSWdWdwchSWSppYzohvJWklgN6aEuPx8EfwBLOV4wK6yI4JirmA/ISDkwc34Mx2V8
 UqjqC0+RbsELtpnsqc5GPHMDLuPGyMq3JNS8v2Po1KiHqDTKkOk8V+2w=
X-Received: by 2002:a05:6214:27e7:b0:926:5ae5:6822 with SMTP id
 6a1803df08f44-9265ae569cdmr423609406d6.9.1798754188268; 
 Thu, 31 Dec 2026 13:56:28 -0800 (PST)
X-Received: by 2002:a05:6214:27e7:b0:926:5ae5:6822 with SMTP id
 6a1803df08f44-9265ae569cdmr423608996d6.9.1798754187690; 
 Thu, 31 Dec 2026 13:56:27 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9248204e122sm299797096d6.20.2026.12.31.13.56.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 13:56:27 -0800 (PST)
From: Peter Xu <peterx@redhat.com>
To: qemu-devel@nongnu.org
Cc: Fabiano Rosas <farosas@suse.de>, Eric Auger <eric.auger@redhat.com>,
 Juraj Marcin <jmarcin@redhat.com>, peterx@redhat.com,
 Gavin Shan <gshan@redhat.com>, Peter Maydell <peter.maydell@linaro.org>,
 Zhao Liu <zhao1.liu@intel.com>
Subject: [PATCH v3 3/9] rust/migration: Remove vmstate_validate!() macro and
 test
Date: Thu, 31 Dec 2026 16:56:14 -0500
Message-ID: <20261231215620.2067480-4-peterx@redhat.com>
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

From: Zhao Liu <zhao1.liu@intel.com>

We have moved all users (in Rust side) to other API, now they're never
used.

After the related test (originally FOOD) was removed, rename FOOE to
new FOOD test.

Suggested-by: Peter Xu <peterx@redhat.com>
Signed-off-by: Zhao Liu <zhao1.liu@intel.com>
Link: https://lore.kernel.org/r/20261124095814.437738-4-zhao1.liu@intel.com
Signed-off-by: Peter Xu <peterx@redhat.com>
---
 rust/migration/src/prelude.rs     |  1 -
 rust/migration/src/vmstate.rs     | 17 ------
 rust/tests/tests/vmstate_tests.rs | 93 +++----------------------------
 3 files changed, 8 insertions(+), 103 deletions(-)

diff --git a/rust/migration/src/prelude.rs b/rust/migration/src/prelude.rs
index 797e7ec59d..e2cbbda43e 100644
--- a/rust/migration/src/prelude.rs
+++ b/rust/migration/src/prelude.rs
@@ -16,4 +16,3 @@
 pub use crate::vmstate_of;
 pub use crate::vmstate_subsections;
 pub use crate::vmstate_unused;
-pub use crate::vmstate_validate;
diff --git a/rust/migration/src/vmstate.rs b/rust/migration/src/vmstate.rs
index 0b05db4e70..ec8b712cbf 100644
--- a/rust/migration/src/vmstate.rs
+++ b/rust/migration/src/vmstate.rs
@@ -384,23 +384,6 @@ macro_rules! vmstate_fields {
     }}
 }
 
-#[doc(alias = "VMSTATE_VALIDATE")]
-#[macro_export]
-macro_rules! vmstate_validate {
-    ($struct_name:ty, $test_name:expr, $test_fn:expr $(,)?) => {
-        $crate::bindings::VMStateField {
-            name: ::std::ffi::CStr::as_ptr($test_name),
-            field_exists: $crate::vmstate_exist_fn!($struct_name, $test_fn),
-            flags: $crate::bindings::VMStateFlags(
-                $crate::bindings::VMStateFlags::VMS_MUST_EXIST.0
-                    | $crate::bindings::VMStateFlags::VMS_NO_STATE.0,
-            ),
-            num: 0, // 0 elements: no data, only run test_fn callback
-            ..::common::zeroable::Zeroable::ZERO
-        }
-    };
-}
-
 /// Helper macro to allow using a struct in [`vmstate_of!`]
 ///
 /// # Safety
diff --git a/rust/tests/tests/vmstate_tests.rs b/rust/tests/tests/vmstate_tests.rs
index b680cfd3c7..9dbbb848b8 100644
--- a/rust/tests/tests/vmstate_tests.rs
+++ b/rust/tests/tests/vmstate_tests.rs
@@ -411,106 +411,29 @@ fn test_vmstate_macro_array_of_pointer_wrapped() {
 // Test the use cases of the vmstate macro, corresponding to the following C
 // macro variants:
 //   * VMSTATE_FOOD:
-//     - VMSTATE_VALIDATE
-
-// Add more member fields when vmstate_of support "test" parameter.
-struct FooD;
-
-impl FooD {
-    fn validate_food_0(&self, _version_id: u8) -> bool {
-        true
-    }
-
-    fn validate_food_1(_state: &FooD, _version_id: u8) -> bool {
-        false
-    }
-}
-
-fn validate_food_2(_state: &FooD, _version_id: u8) -> bool {
-    true
-}
-
-static VMSTATE_FOOD: VMStateDescription<FooD> = VMStateDescriptionBuilder::<FooD>::new()
-    .name(c"foo_d")
-    .version_id(3)
-    .minimum_version_id(1)
-    .fields(vmstate_fields! {
-        vmstate_validate!(FooD, c"foo_d_0", FooD::validate_food_0),
-        vmstate_validate!(FooD, c"foo_d_1", FooD::validate_food_1),
-        vmstate_validate!(FooD, c"foo_d_2", validate_food_2),
-    })
-    .build();
-
-#[test]
-fn test_vmstate_validate() {
-    let foo_fields: &[VMStateField] =
-        unsafe { slice::from_raw_parts(VMSTATE_FOOD.as_ref().fields, 4) };
-    let mut foo_d = FooD;
-    let foo_d_p = std::ptr::addr_of_mut!(foo_d).cast::<c_void>();
-
-    // 1st VMStateField in VMSTATE_FOOD
-    assert_eq!(
-        unsafe { CStr::from_ptr(foo_fields[0].name) }.to_bytes_with_nul(),
-        b"foo_d_0\0"
-    );
-    assert_eq!(foo_fields[0].offset, 0);
-    assert_eq!(foo_fields[0].num_indirect.size, 0);
-    assert!(foo_fields[0].info.is_null());
-    assert_eq!(foo_fields[0].version_id, 0);
-    assert_eq!(foo_fields[0].size, 0);
-    assert_eq!(foo_fields[0].num, 0);
-    assert_eq!(
-        foo_fields[0].flags.0,
-        VMStateFlags::VMS_NO_STATE.0 | VMStateFlags::VMS_MUST_EXIST.0
-    );
-    assert!(foo_fields[0].vmsd.is_null());
-    assert!(unsafe { foo_fields[0].field_exists.unwrap()(foo_d_p, 0) });
-
-    // 2nd VMStateField in VMSTATE_FOOD
-    assert_eq!(
-        unsafe { CStr::from_ptr(foo_fields[1].name) }.to_bytes_with_nul(),
-        b"foo_d_1\0"
-    );
-    assert!(!unsafe { foo_fields[1].field_exists.unwrap()(foo_d_p, 1) });
-
-    // 3rd VMStateField in VMSTATE_FOOD
-    assert_eq!(
-        unsafe { CStr::from_ptr(foo_fields[2].name) }.to_bytes_with_nul(),
-        b"foo_d_2\0"
-    );
-    assert!(unsafe { foo_fields[2].field_exists.unwrap()(foo_d_p, 2) });
-
-    // The last VMStateField in VMSTATE_FOOD.
-    assert_eq!(foo_fields[3].flags, VMStateFlags::VMS_END);
-}
-
-// =========================== Test VMSTATE_FOOE ===========================
-// Test the use cases of the vmstate macro, corresponding to the following C
-// macro variants:
-//   * VMSTATE_FOOE:
 //     - VMSTATE_VARRAY with a `usize` length
 #[repr(C)]
 #[derive(Default)]
-struct FooE {
+struct FooD {
     arr: [u8; FOO_ARRAY_MAX],
     num: usize,
 }
 
-static VMSTATE_FOOE: VMStateDescription<FooE> = VMStateDescriptionBuilder::<FooE>::new()
-    .name(c"foo_e")
+static VMSTATE_FOOD: VMStateDescription<FooD> = VMStateDescriptionBuilder::<FooD>::new()
+    .name(c"foo_d")
     .version_id(1)
     .minimum_version_id(1)
     .fields(vmstate_fields! {
-        vmstate_of!(FooE, arr[0 .. num]),
+        vmstate_of!(FooD, arr[0 .. num]),
     })
     .build();
 
 #[test]
 fn test_vmstate_varray_usize() {
     let foo_fields: &[VMStateField] =
-        unsafe { slice::from_raw_parts(VMSTATE_FOOE.as_ref().fields, 2) };
+        unsafe { slice::from_raw_parts(VMSTATE_FOOD.as_ref().fields, 2) };
 
-    // 1st VMStateField ("arr") in VMSTATE_FOOE
+    // 1st VMStateField ("arr") in VMSTATE_FOOD
     assert_eq!(
         unsafe { CStr::from_ptr(foo_fields[0].name) }.to_bytes_with_nul(),
         b"arr\0"
@@ -518,7 +441,7 @@ fn test_vmstate_varray_usize() {
     assert_eq!(foo_fields[0].offset, 0);
     assert_eq!(
         foo_fields[0].num_indirect.offset,
-        std::mem::offset_of!(FooE, num) as u32
+        std::mem::offset_of!(FooD, num) as u32
     );
     assert_eq!(foo_fields[0].num_indirect.size, size_of::<usize>() as u8);
     assert_eq!(foo_fields[0].info, unsafe { &vmstate_info_uint8 });
@@ -529,6 +452,6 @@ fn test_vmstate_varray_usize() {
     assert!(foo_fields[0].vmsd.is_null());
     assert!(foo_fields[0].field_exists.is_none());
 
-    // The last VMStateField in VMSTATE_FOOE.
+    // The last VMStateField in VMSTATE_FOOD.
     assert_eq!(foo_fields[1].flags, VMStateFlags::VMS_END);
 }
-- 
2.56.0


