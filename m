Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD2B5606A683
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 21:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GPYjImKG;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Gxu/Jz19
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjO8O-0002YE-HO; Thu, 31 Dec 2026 16:56:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xjO8M-0002XX-Kt
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 16:56:30 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xjO8K-0003Rf-CK
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 16:56:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798754187;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=XXJ9ypDY2AOxVAmalw6mBL3xjy7VFUMWeYLCvMdaV+U=;
 b=GPYjImKGgyhV4WNK5aaTCJKEH8ivIFQmnlmxadumz+PI5yFyN6qS0uuN+YoXuer1sGoAak
 y5XmtjrlmvdHEONSxYyvdJJVdTBXdRX0U96UKKp//8CP/6KGwNvkQOUfQnxPxcyLyQjMsV
 bVLZk//v4GRVzs3R/swrnuSm6Vtp9SI=
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-612-hfjwSLmQNZmR6ui-u3ewhA-1; Thu, 31 Dec 2026 21:56:24 +0000
X-MC-Unique: hfjwSLmQNZmR6ui-u3ewhA-1
X-Mimecast-MFC-AGG-ID: hfjwSLmQNZmR6ui-u3ewhA_1798754184
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-9545d18b186so118109685a.2
 for <qemu-devel@nongnu.org>; Thu, 31 Dec 2026 13:56:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798754184; x=1799358984; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XXJ9ypDY2AOxVAmalw6mBL3xjy7VFUMWeYLCvMdaV+U=;
 b=Gxu/Jz19MNUHpTz2+MAsA92KmhGIPlPakzLNGcY6OZJXkXE6dfL6dqVCk7N84XaETh
 sE33lG7aOXWd2gxE7KILAiil+6bcsLWGRyYMun9Jy1UY60D7giBhlurzS7B8MGeMxCmc
 MNTq17nsfmja3n2gVAU8xtjwQhourRKNryJtHnd0xWykf65Bi4ODMqZkKiy8QRsXnwD7
 1tlJdR3aQBZTGSpN3n0livPLWFDSF2sPhy4fc81k2ahFCECcXB9WuBbWEsk1sESWe0Wz
 VKWndWwe3x1gW+7CyEh/2ZklTPxmi1m9zLfNNYZMjrsxD//veP9sPi0z0lPfygq2G5K0
 mlvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798754184; x=1799358984;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XXJ9ypDY2AOxVAmalw6mBL3xjy7VFUMWeYLCvMdaV+U=;
 b=1tIZxPymVF48r6h0ImSJur8Kc2ptp/OLt10cAKxIpDvt2boCgQDOWgio+Z9ICaEg/w
 sEG6syxQyY2zDNqndfvQB6ox7Pp46Ba/KlrSKnx/7AM4KFJ6kniuha+ovGtYVYA3+JSg
 U+yMflGHZnb5nhTtV5XoqoHjUii1xKvtZfspZUqNHRlt9bEPSrjae8bsyWYVWm+oNT6h
 O7FyfAc0P838axhZVtnynJo36jpQc2MJTEilqpK8IFyWvTBqEqn/du4kMtelr4rxcWra
 KiyYAeE1x7a/OxvEgtXb3Nozxu++7amWf0VHZBhUxE6DQcpn0L8hQY9kLdGYqnDHzAi7
 GQRg==
X-Gm-Message-State: AB4q+uE5VqpHY1jyFP/q99y5hWgAINe4WiqMjWPfgFX/I5z9WtAFI+hJ
 Q1Kj/+XeOrljpgfXs/ZzHQR3yrGwLsS+qgltsD8rABdX4C9WwYvM2wiqmvlRSDikr9eKvOdOY/d
 IVU1yp/V0/8CqtyO+YYNu3Clw8VRHOXiQnGc4Vr6MSbzQCXOiG8Xzp9JpMzkeM5npUkqYRU7Kk2
 O0ukXLl/w4+Ztqyq+RQcdbgv2Lx1h3LK+VV6Px8Q==
X-Gm-Gg: AZFdTZdTnI5+njWMYIGSiUDHvbyTYU1Ke3EeQqOvgeiDTilf5i7c0bZ49daihxD4Oby
 SFijOsBZujeTWXc/XgQ6/x0TW8vdGD0z424ykn6vj0S5Y3RjZm3huVSvWXxXlCOTImLggKZ1vg2
 C21EZVgyhVRaHm87K2KX563b0PzAxos2k+0W8p8lC5a3W9Pydh/ArWTKsqwGAMuL3BIIut3CtAv
 llTnVK6vHf7E+5e36SgbhP+R7qVHfyXB25IxgqAqmG4aJDxOIz4FCuC5FE7iM5VERzlgRdHwVRl
 YycE+Wkr6p3nynxj2iQw7xu0EWxeKh361rH9aRa8kINccc4eu/FCoTlbKWLDwl3ulXhoVZ+uDIf
 Azh/r8IUcVRD+Eg/mX9EeNB3Pvpm8yZxW5NisjhZjN8jAhqEKJYVqW2w=
X-Received: by 2002:a05:620a:4104:b0:96e:2c59:7d42 with SMTP id
 af79cd13be357-96e2c597ea1mr449294785a.56.1798754184114; 
 Thu, 31 Dec 2026 13:56:24 -0800 (PST)
X-Received: by 2002:a05:620a:4104:b0:96e:2c59:7d42 with SMTP id
 af79cd13be357-96e2c597ea1mr449292285a.56.1798754183564; 
 Thu, 31 Dec 2026 13:56:23 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951def4ca31sm2861231585a.15.2026.12.31.13.56.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 13:56:23 -0800 (PST)
From: Peter Xu <peterx@redhat.com>
To: qemu-devel@nongnu.org
Cc: Fabiano Rosas <farosas@suse.de>, Eric Auger <eric.auger@redhat.com>,
 Juraj Marcin <jmarcin@redhat.com>, peterx@redhat.com,
 Gavin Shan <gshan@redhat.com>, Peter Maydell <peter.maydell@linaro.org>,
 Zhao Liu <zhao1.liu@intel.com>
Subject: [PATCH v3 1/9] rust/migration: Allow usize as the length of a varray
Date: Thu, 31 Dec 2026 16:56:12 -0500
Message-ID: <20261231215620.2067480-2-peterx@redhat.com>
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
X-Spam-Status: No, score=-24.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zhao Liu <zhao1.liu@intel.com>

Since commit f9f70b50e3eb ("migration: Introduce VMStateStructMember")
and commit 1f0b40dccfe5 ("Rmigration: Remove redundant flags"), the
length of a varray is no longer tied to a specific integer type.

This makes it possible to use `usize` type for varray length. It's safe
since it is used only to resolve varray lengths in the local vmstate
code and is not used for migration.

Thus, implement a "dummy" VMState for `usize` so that it can provide
VARRAY_FLAG, and panic when anyone tries to define VMStateField with
`usize` type (including integers, pointers, [usize; N], Box<usize>,
BqlCell<usize>, etc).

In addition, add a test case for such case.

Signed-off-by: Zhao Liu <zhao1.liu@intel.com>
Link: https://lore.kernel.org/r/20261124095814.437738-2-zhao1.liu@intel.com
Signed-off-by: Peter Xu <peterx@redhat.com>
---
 rust/migration/src/vmstate.rs     | 16 ++++++++--
 rust/tests/tests/vmstate_tests.rs | 49 +++++++++++++++++++++++++++++++
 2 files changed, 63 insertions(+), 2 deletions(-)

diff --git a/rust/migration/src/vmstate.rs b/rust/migration/src/vmstate.rs
index 5ed061f2ab..0b05db4e70 100644
--- a/rust/migration/src/vmstate.rs
+++ b/rust/migration/src/vmstate.rs
@@ -97,8 +97,8 @@ pub unsafe trait VMState {
 
     /// A flag that is added to another field's `VMStateField` to specify the
     /// length's type in a variable-sized array.  If this is not a supported
-    /// type for the length (i.e. if it is not `u8`, `u16`, `u32`), using it
-    /// in a call to [`vmstate_of!`](crate::vmstate_of) will cause a
+    /// type for the length (i.e. if it is not `u8`, `u16`, `u32`, `usize`),
+    /// using it in a call to [`vmstate_of!`](crate::vmstate_of) will cause a
     /// compile-time error.
     #[doc(hidden)] // https://github.com/rust-lang/rust/issues/149635
     const VARRAY_FLAG: VMStateFlags = {
@@ -256,6 +256,18 @@ unsafe impl $crate::vmstate::VMState for $type {
 impl_vmstate_scalar!(vmstate_info_uint64, u64);
 impl_vmstate_scalar!(vmstate_info_timer, util::timer::Timer);
 
+// SAFETY: BASE is never produced (any use of a usize as migrated data will
+// always result in a compile-time error). VARRAY_FLAG only tells the C code to
+// read `size_of::<usize>()` bytes (see `size_of_field_type!`) at the length's
+// offset.
+unsafe impl VMState for usize {
+    #[doc(hidden)] // https://github.com/rust-lang/rust/issues/149635
+    const BASE: VMStateField = {
+        panic!("usize cannot be migrated, use a fixed-size integer type");
+    };
+    const VARRAY_FLAG: VMStateFlags = VMStateFlags::VMS_VARRAY;
+}
+
 #[macro_export]
 macro_rules! impl_vmstate_c_struct {
     ($type:ty, $vmsd:expr) => {
diff --git a/rust/tests/tests/vmstate_tests.rs b/rust/tests/tests/vmstate_tests.rs
index 6578d54b37..b680cfd3c7 100644
--- a/rust/tests/tests/vmstate_tests.rs
+++ b/rust/tests/tests/vmstate_tests.rs
@@ -483,3 +483,52 @@ fn test_vmstate_validate() {
     // The last VMStateField in VMSTATE_FOOD.
     assert_eq!(foo_fields[3].flags, VMStateFlags::VMS_END);
 }
+
+// =========================== Test VMSTATE_FOOE ===========================
+// Test the use cases of the vmstate macro, corresponding to the following C
+// macro variants:
+//   * VMSTATE_FOOE:
+//     - VMSTATE_VARRAY with a `usize` length
+#[repr(C)]
+#[derive(Default)]
+struct FooE {
+    arr: [u8; FOO_ARRAY_MAX],
+    num: usize,
+}
+
+static VMSTATE_FOOE: VMStateDescription<FooE> = VMStateDescriptionBuilder::<FooE>::new()
+    .name(c"foo_e")
+    .version_id(1)
+    .minimum_version_id(1)
+    .fields(vmstate_fields! {
+        vmstate_of!(FooE, arr[0 .. num]),
+    })
+    .build();
+
+#[test]
+fn test_vmstate_varray_usize() {
+    let foo_fields: &[VMStateField] =
+        unsafe { slice::from_raw_parts(VMSTATE_FOOE.as_ref().fields, 2) };
+
+    // 1st VMStateField ("arr") in VMSTATE_FOOE
+    assert_eq!(
+        unsafe { CStr::from_ptr(foo_fields[0].name) }.to_bytes_with_nul(),
+        b"arr\0"
+    );
+    assert_eq!(foo_fields[0].offset, 0);
+    assert_eq!(
+        foo_fields[0].num_indirect.offset,
+        std::mem::offset_of!(FooE, num) as u32
+    );
+    assert_eq!(foo_fields[0].num_indirect.size, size_of::<usize>() as u8);
+    assert_eq!(foo_fields[0].info, unsafe { &vmstate_info_uint8 });
+    assert_eq!(foo_fields[0].version_id, 0);
+    assert_eq!(foo_fields[0].size, 1);
+    assert_eq!(foo_fields[0].num, 0);
+    assert_eq!(foo_fields[0].flags, VMStateFlags::VMS_VARRAY);
+    assert!(foo_fields[0].vmsd.is_null());
+    assert!(foo_fields[0].field_exists.is_none());
+
+    // The last VMStateField in VMSTATE_FOOE.
+    assert_eq!(foo_fields[1].flags, VMStateFlags::VMS_END);
+}
-- 
2.56.0


