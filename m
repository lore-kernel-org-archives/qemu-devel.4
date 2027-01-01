Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C1E606A683
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 20:57:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TmBbBFUZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjjg6-000118-MF; Fri, 01 Jan 2027 15:56:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjjfa-0008Gy-P1
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:56:15 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjjfY-0008Ur-QU
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:56:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798836972;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=hwqHkdeB7xZZJBbHWDFf/U4zZeT/1m2+BdiS7HKeGjs=;
 b=TmBbBFUZtiszQHtGC+H416oyVsBbuIWkB0gAgzI+YT1Ny4CzSZI0aGeJPP4LPi74OtkN1v
 WvulRJFue5IOEnHBHvKEBE6rQGMz7cwOBu5MtGK6nn5aeu45SyXFkNDxeWfMCsuSnpnHv7
 diZTOY0mye3Z1OQVFuBrgAbZ5VFjgO0=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-145-jxpYKC7cPR6aSIrScH6oRA-1; Fri,
 1 Jan 2027 20:56:09 +0000
X-MC-Unique: jxpYKC7cPR6aSIrScH6oRA-1
X-Mimecast-MFC-AGG-ID: jxpYKC7cPR6aSIrScH6oRA_1798836968
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id E350B19560B1; Fri,  1 Jan 2027 20:56:07 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 8E0CD1956088; Fri,  1 Jan 2027 20:56:05 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: qemu-devel@nongnu.org
Cc: Yu Ding <dingelish@google.com>,
	qemu-stable@nongnu.org
Subject: [PULL 29/29] i386/sev: Implement usable_phys_bits() for SEV guests
Date: Fri,  1 Jan 2027 21:55:13 +0100
Message-ID: <20270101205514.2322866-30-pbonzini@redhat.com>
In-Reply-To: <20270101205514.2322866-1-pbonzini@redhat.com>
References: <20270101205514.2322866-1-pbonzini@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.129.124; envelope-from=pbonzini@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -5
X-Spam_score: -0.6
X-Spam_bar: /
X-Spam_report: (-0.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

For SEV, SEV-ES and SEV-SNP guests, the C-bit position (CPUID 0x8000001F
EBX[5:0]) is an encryption attribute in the guest page tables rather
than an address bit, and the guest physical address width is reduced by
reduced-phys-bits (EBX[11:6]).

On a 52-bit EPYC host with cbitpos=51, microvm currently places the
64-bit PCIe MMIO window at [0xc000000000000, 0xfffffffffffff], and set
bit 51 in every 64-bit BAR. The Linux SEV guest removes the C-bit from
physical_mask in sme_enable(), so it cannot express these BAR addresses
in its page tables, the accesses never reach the device, and modern
virtio-pci devices fail to probe with "device uses modern interface but
does not have VIRTIO_F_VERSION_1" (-EINVAL).

Implement usable_phys_bits() for SevCommonState, which covers both
sev-guest (SEV and SEV-ES) and sev-snp-guest, returning MIN(phys_bits -
reduced_phys_bits, cbitpos). sev_common_kvm_init() validates both values
during accelerator setup, before microvm creates its PCIe host bridge.

Fixes: 8c2d9f9a38aa ("microvm/pcie: add 64bit mmio window")
Cc: qemu-stable@nongnu.org
Signed-off-by: Yu Ding <dingelish@google.com>
Link: https://lore.kernel.org/r/20261223043827.2150645-5-dingelish@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 target/i386/sev.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/target/i386/sev.c b/target/i386/sev.c
index 604c2255ac0..12926be94a4 100644
--- a/target/i386/sev.c
+++ b/target/i386/sev.c
@@ -2871,13 +2871,37 @@ static void sev_common_set_debug_swap(Object *obj, bool value, Error **errp)
     sev_set_feature(SEV_COMMON(obj), SVM_SEV_FEAT_DEBUG_SWAP, value);
 }
 
+static uint32_t sev_common_usable_phys_bits(X86ConfidentialGuest *cg,
+                                            CPUState *cs)
+{
+    SevCommonState *sev_common = SEV_COMMON(cg);
+    uint32_t bits = X86_CPU(cs)->phys_bits;
+
+    /*
+     * The guest physical address width is reduced by reduced-phys-bits
+     * (CPUID 0x8000001F EBX[11:6]), and the C-bit (EBX[5:0]) is an
+     * encryption attribute rather than an address bit, so usable GPAs must
+     * stay below it.
+     */
+    if (bits > sev_common->reduced_phys_bits) {
+        bits -= sev_common->reduced_phys_bits;
+    }
+    if (sev_common->cbitpos) {
+        bits = MIN(bits, sev_common->cbitpos);
+    }
+
+    return bits;
+}
+
 static void
 sev_common_class_init(ObjectClass *oc, const void *data)
 {
     ConfidentialGuestSupportClass *klass = CONFIDENTIAL_GUEST_SUPPORT_CLASS(oc);
+    X86ConfidentialGuestClass *x86_klass = X86_CONFIDENTIAL_GUEST_CLASS(oc);
     ResettableClass *rc = RESETTABLE_CLASS(oc);
 
     klass->kvm_init = sev_common_kvm_init;
+    x86_klass->usable_phys_bits = sev_common_usable_phys_bits;
     /*
      * the exit phase makes sure sev handles reset after all legacy resets
      * have taken place (in the hold phase) and IGVM has also properly
-- 
2.98.0


