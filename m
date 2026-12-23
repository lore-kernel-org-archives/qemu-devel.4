Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A626A606A333
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UO8isfx5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgHT4-0005Rg-UC; Wed, 23 Dec 2026 03:13:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <3VlArawkKCgUinsljqnxmlttlqj.htrvjrz-ij0jqstslsz.twl@flex--dingelish.bounces.google.com>)
 id 1xgE7o-0005QR-KJ
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 23:38:52 -0500
Received: from mail-dl1-x1246.google.com ([2607:f8b0:4864:20::1246])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from
 <3VlArawkKCgUinsljqnxmlttlqj.htrvjrz-ij0jqstslsz.twl@flex--dingelish.bounces.google.com>)
 id 1xgE7m-0005rN-Cb
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 23:38:51 -0500
Received: by mail-dl1-x1246.google.com with SMTP id
 a92af1059eb24-1383723dfddso2043121c88.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 20:38:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1798000726; x=1798605526; darn=nongnu.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=YzgMuDCSNMmmi2s5TC7Q0x/iFMj2dvEWPTLOP1pFnq4=;
 b=UO8isfx5emtmpd5LoiRgV8dQBQ9ymsrD3OCYQ8WJmhWHx7qWv7BI6VmRVhloRrK7M6
 tlHc2pqYW402p6wbgoNShzAhXWIava12pAXzH4eWX8s+LO+ra393aHn2mcqBaTengMOg
 Z4r4Z+ErpOhIFBMDORPqemOsWBD7/ssxSiVxiHEwIDkdVIteugQXZNHsuG1VDAc6gVlH
 kgwEMFKoOaAkvblw41VJIVwLxjF/LRMso1sW3ocEK+dMAAj3UlbilhCMKDIUpUgPLTc+
 Sovvm9n+uL5X9K5xHnlNttHFFGCAYb9M/rk7kj9JJPMe/RSYHSFwd/vB2wZtNtpa6B8n
 7Qhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798000726; x=1798605526;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YzgMuDCSNMmmi2s5TC7Q0x/iFMj2dvEWPTLOP1pFnq4=;
 b=CndQ3VtSFai2kVV6Nh9tcXuKbZx+DFzozsFGDhXrQGNPKSKL4HWILQH55Hd+HlNDjO
 wEFaViCIPgZvWhTv1YvebH1AUXdg/1/ziq2ZVD85ob66X4krZHbJiDFw46OQ0IWvh7tU
 3E4JBK5vxUoPl5gS6NnnO/yxi/GKihTYPs9Vjmr8/AjQaQBQVMLlu9PRyN0hpAzCBt/L
 Ehb1PPvHRjVSUU7z+SxEFVKd3jkwJeQ+J2tJUAETYSWzJlzkkOxBfeGsZ5EVN8QWrpyr
 /3Lxe7NoY3PDpKLNOAvxFQTQCrHvgdfbXe1w/iPQIobUkOts5H4fuEj9b9rsrrt/t+M2
 afCw==
X-Gm-Message-State: AB4q+uE/xeggeMjp4my65ozIAgP2mQIv1SjWSf1fFmnoEF2oaWxyNA90
 t2IVY03bth6ZblQpSP2IAG09Qj9kjxrtAEsNk3udXudh0Puj3tqW6cDRf4tj2dtsjhZmOuMRu6Z
 xecKZJWJ71wK0xB0SY0c1M3dNG1FRDwPlFGEbh3d1hdTIHK91nQddtYxGzTLod1DGkawmRld0iu
 00IYHWG+dsfkrcnV/rxbc8ceru1MnR5zQTc1SpnvP9VvXbHCrsR5g=
X-Received: from dlgs14-n1.prod.google.com
 ([2002:a05:701a:cc4e:10b0:1c1:6eab:c81b])
 (user=dingelish job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:cc8c:10b0:1c7:4301:e0a9 with SMTP id
 a92af1059eb24-1c9b78e4139mr3724474c88.25.1798000726212; 
 Tue, 22 Dec 2026 20:38:46 -0800 (PST)
Date: Tue, 22 Dec 2026 20:38:27 -0800
In-Reply-To: <20261223043827.2150645-1-dingelish@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261223043827.2150645-1-dingelish@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223043827.2150645-5-dingelish@google.com>
Subject: [PATCH 4/4] i386/sev: Implement usable_phys_bits() for SEV guests
From: Yu Ding <dingelish@google.com>
To: qemu-devel@nongnu.org
Cc: kvm@vger.kernel.org, Paolo Bonzini <pbonzini@redhat.com>,
 Sergio Lopez <slp@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Richard Henderson <richard.henderson@linaro.org>,
 Marcelo Tosatti <mtosatti@redhat.com>, 
 Zhao Liu <zhao1.liu@intel.com>, Xiaoyao Li <xiaoyao.li@intel.com>, 
 Tom Lendacky <thomas.lendacky@amd.com>, Michael Roth <michael.roth@amd.com>, 
 Yu Ding <dingelish@google.com>, qemu-stable@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1246;
 envelope-from=3VlArawkKCgUinsljqnxmlttlqj.htrvjrz-ij0jqstslsz.twl@flex--dingelish.bounces.google.com;
 helo=mail-dl1-x1246.google.com
X-Spam_score_int: -100
X-Spam_score: -10.1
X-Spam_bar: ----------
X-Spam_report: (-10.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.498,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 USER_IN_DEF_DKIM_WL=-7.5 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 23 Dec 2026 03:12:53 -0500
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
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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
---
 target/i386/sev.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/target/i386/sev.c b/target/i386/sev.c
index 604c2255ac..12926be94a 100644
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
2.98.0.rc2.307.g244b56dba8-goog


