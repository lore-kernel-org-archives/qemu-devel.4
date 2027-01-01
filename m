Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 718A3606A684
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 20:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WM0QM91Q
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjjfh-000080-78; Fri, 01 Jan 2027 15:56:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjjfY-0008EF-Kh
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:56:12 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjjfW-00089L-A7
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:56:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798836969;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=BV/LLQR8JkTyqfk6ezFBwKx65kYjLyS2cG97eDfCBe4=;
 b=WM0QM91QSQt23tYnTnjCjcjPox8FxkMQryohpmnlLlYutrtC4KQMmsJvZDu5eizCRorpgg
 8heMpZQU2mqxzK7g6xQwzJxaMWkW2iggRikYtm7VJuyngNcj/nJcZiPMNKdFowppaIp2sR
 107Pv7vBQLy+dtCEuBuQkjYJv24rgao=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-336-dEL7gdKAN6ytpIUDo8eHUQ-1; Fri,
 1 Jan 2027 20:56:06 +0000
X-MC-Unique: dEL7gdKAN6ytpIUDo8eHUQ-1
X-Mimecast-MFC-AGG-ID: dEL7gdKAN6ytpIUDo8eHUQ_1798836965
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 2533A19560AF; Fri,  1 Jan 2027 20:56:05 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id DA9341956088; Fri,  1 Jan 2027 20:56:03 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: qemu-devel@nongnu.org
Cc: Yu Ding <dingelish@google.com>,
	qemu-stable@nongnu.org
Subject: [PULL 28/29] i386/tdx: Implement usable_phys_bits() for TDX guests
Date: Fri,  1 Jan 2027 21:55:12 +0100
Message-ID: <20270101205514.2322866-29-pbonzini@redhat.com>
In-Reply-To: <20270101205514.2322866-1-pbonzini@redhat.com>
References: <20270101205514.2322866-1-pbonzini@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124; envelope-from=pbonzini@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -5
X-Spam_score: -0.6
X-Spam_bar: /
X-Spam_report: (-0.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Yu Ding <dingelish@google.com>

KVM configures a TDX Trust Domain's guest physical address width (GPAW)
from CPUID 0x80000008 EAX[23:16], i.e. cpu->guest_phys_bits, and
currently only accepts 48 or 52. The topmost GPA bit, bit 47 for GPAW-48
and bit 51 for GPAW-52, is the "shared" bit, so only the bits below it
address private memory or MMIO.

With GPAW-52, microvm currently places the 64-bit PCIe MMIO window at
[0xc000000000000, 0xfffffffffffff], so bit 51 is set in every 64-bit
BAR. When the guest accesses such a BAR, KVM's tdx_emulate_mmio()
clears the shared bit before forwarding the access to userspace
(0xc000000000000 -> 0x4000000000000). The access lands in unmapped
space, reads return zero, and modern virtio-pci devices fail to
probe with "device uses modern interface but does not have
VIRTIO_F_VERSION_1" (-EINVAL).

Implement usable_phys_bits() for TdxGuest, returning 51 for GPAW-52
and 47 for GPAW-48, so that microvm places the window below the shared
bit: [0x6000000000000, 0x7ffffffffffff] for GPAW-52 and
[0x600000000000, 0x7fffffffffff] for GPAW-48.

Fixes: 756e12e79177 ("i386: Introduce tdx-guest object")
Cc: qemu-stable@nongnu.org
Signed-off-by: Yu Ding <dingelish@google.com>
Link: https://lore.kernel.org/r/20261223043827.2150645-4-dingelish@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 target/i386/kvm/tdx.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/target/i386/kvm/tdx.c b/target/i386/kvm/tdx.c
index 52bb2ec6ced..9f46d690c62 100644
--- a/target/i386/kvm/tdx.c
+++ b/target/i386/kvm/tdx.c
@@ -966,6 +966,17 @@ static int tdx_check_features(X86ConfidentialGuest *cg, CPUState *cs)
     return 0;
 }
 
+static uint32_t tdx_usable_phys_bits(X86ConfidentialGuest *cg, CPUState *cs)
+{
+    /*
+     * KVM configures the TD guest physical address width (GPAW) from
+     * CPUID 0x80000008 EAX[23:16], i.e. guest_phys_bits, and only accepts
+     * 48 or 52.  The topmost GPA bit (bit 47 or bit 51) is the shared bit,
+     * so only the bits below it can address private memory or MMIO.
+     */
+    return X86_CPU(cs)->guest_phys_bits == 52 ? 51 : 47;
+}
+
 static int tdx_validate_attributes(TdxGuest *tdx, Error **errp)
 {
     if ((tdx->attributes & ~tdx_caps->supported_attrs)) {
@@ -1626,6 +1637,7 @@ static void tdx_guest_class_init(ObjectClass *oc, const void *data)
     x86_klass->cpu_instance_init = tdx_cpu_instance_init;
     x86_klass->adjust_cpuid_features = tdx_adjust_cpuid_features;
     x86_klass->check_features = tdx_check_features;
+    x86_klass->usable_phys_bits = tdx_usable_phys_bits;
 
     /*
      * the exit phase makes sure sev handles reset after all legacy resets
-- 
2.98.0



