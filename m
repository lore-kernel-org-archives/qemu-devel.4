Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA8A606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G6PuHJqZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgHT3-0005Qa-4S; Wed, 23 Dec 2026 03:13:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <3UlArawkKCgEejohfmjtihpphmf.dpnrfnv-efwfmopohov.psh@flex--dingelish.bounces.google.com>)
 id 1xgE7k-0005Pd-OU
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 23:38:48 -0500
Received: from mail-ot1-x347.google.com ([2607:f8b0:4864:20::347])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from
 <3UlArawkKCgEejohfmjtihpphmf.dpnrfnv-efwfmopohov.psh@flex--dingelish.bounces.google.com>)
 id 1xgE7h-0005UM-8s
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 23:38:47 -0500
Received: by mail-ot1-x347.google.com with SMTP id
 46e09a7af769-8642772b78fso882601a34.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 20:38:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1798000722; x=1798605522; darn=nongnu.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=vXXO+7lfOPaspbfOCaifs63lUB3/Wxk3iBskGZ/TlMw=;
 b=G6PuHJqZQL5RIIW0WAiC2eEu2yc0uXux7aSQLTyMkw6W+Lcor39iL/dTdWqWQwVpLu
 nU1FitDFWF67LmH5CKHh+BuwTxCCaoWkTKH4hL8wcgNlPTO38GkJU3zGtJypURbS+V53
 S3Le5rNJPjGrBiFs9f07u/7XLKVAHw/sUCgWMnNu413coY0HuD9qOz2CMxQAcCDhghJj
 fP6zSW9OgzyUB+C1gmdoH0So7cS+aKxjr0hKxCMKogEamt27BbeoIHoaIF7BaCOjhOkQ
 O/qFTnWg4IoChtxxj2Ln8sCRbbPVYUxYQhH+71Bu//VXDDO3mVHb+0UMoJHAwjADUKOB
 Zp8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798000722; x=1798605522;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vXXO+7lfOPaspbfOCaifs63lUB3/Wxk3iBskGZ/TlMw=;
 b=hDmpN65PNv3fwEQDZp33V5q2LjxuIxIaqCKhcR5J8aY/UQfNaftsQwBZ08WFIulfBH
 2Tcb38UKc+KWQSDqz3o5nARnaslPpp5Oxwh+GcI5KCZpOfBro+hJcW3vMlfQIhgbY5oQ
 /9RPT/OPtdlP1Xt+c7Nboap2wJYaOePrWR1/3wjj9hrDBk3Dl063RNnKMd1z+UwztbQA
 IjGuaW5PrlpX2R8LGKG31Kp1P7whWekYxaBGSMgmYTys4aQK4cNiWK/+7Rdja61TJHTQ
 fmGG+yfdowr0wt9uYmqLGoo9+1RT30uyOeItfjHuVWx2cE11GlwJ7ME6EC1rCO23moUY
 y7XQ==
X-Gm-Message-State: AB4q+uHai476aldeU9RImsBXxD7b1F932QRtB2P/yL9Z+9hIzJd0lQyL
 OZOsXxcmON0LMcvtuMSb343wZaRhsEAyniuxG53BMmpu3wYomWT5p+ofwGxgTGoNT3725QJk7Io
 tY8rRnvROuOnsy+gexG/6zmvAF8WsLJi7sa0nwJUCMxOrp69fTh0a0GjQL+mWa5uqlGvT9/yaJJ
 tlWRBaggGybrmXu+7wrI0lY8bw8pAmR+369AcQiTMEIfPRwXg80GI=
X-Received: from otpv11.prod.google.com ([2002:a05:6830:140b:b0:866:5c11:7f7f])
 (user=dingelish job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6830:6414:b0:862:a48e:24d7 with SMTP id
 46e09a7af769-8668408ee70mr3646269a34.23.1798000722032; 
 Tue, 22 Dec 2026 20:38:42 -0800 (PST)
Date: Tue, 22 Dec 2026 20:38:26 -0800
In-Reply-To: <20261223043827.2150645-1-dingelish@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261223043827.2150645-1-dingelish@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223043827.2150645-4-dingelish@google.com>
Subject: [PATCH 3/4] i386/tdx: Implement usable_phys_bits() for TDX guests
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::347;
 envelope-from=3UlArawkKCgEejohfmjtihpphmf.dpnrfnv-efwfmopohov.psh@flex--dingelish.bounces.google.com;
 helo=mail-ot1-x347.google.com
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
---
 target/i386/kvm/tdx.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/target/i386/kvm/tdx.c b/target/i386/kvm/tdx.c
index 52bb2ec6ce..9f46d690c6 100644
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
2.98.0.rc2.307.g244b56dba8-goog


