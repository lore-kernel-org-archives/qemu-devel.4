Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B30BB606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 20:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hoJDweQm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjjfC-0007rR-2w; Fri, 01 Jan 2027 15:55:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjjfA-0007qv-LW
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:55:48 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjjf8-0005HX-Qx
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 15:55:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798836946;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=LBRwwj1JWwOCATvKC0kGDambTcpOJ4XjcjCWUyboc8s=;
 b=hoJDweQmSUHmNxqUh4Q9IWgIddU7mymxFNtb6Mb1GoCYHgdQUnzztg1OmQVxnfSLnh92EE
 0KEMO3o7kYEi9sxjhVf8XF7vudQPpwd8l0BtMi3ueGv6gY1iZRFDXOs2o0rbSd7es+4+sT
 nM5pmYKBOjHItLy/Kh6n8BJOCML/+IU=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-690-lo194K8iMqi8gpnyMGbGKA-1; Fri,
 1 Jan 2027 20:55:41 +0000
X-MC-Unique: lo194K8iMqi8gpnyMGbGKA-1
X-Mimecast-MFC-AGG-ID: lo194K8iMqi8gpnyMGbGKA_1798836940
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 954F2180054E; Fri,  1 Jan 2027 20:55:40 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 59F181956088; Fri,  1 Jan 2027 20:55:39 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Dennis=20Reu=C3=9Fwig?= <dennis@reusswig.codes>
Subject: [PULL 12/29] target/i386: Add vmx-ept-sss feature for supervisor
 shadow-stack control
Date: Fri,  1 Jan 2027 21:54:56 +0100
Message-ID: <20270101205514.2322866-13-pbonzini@redhat.com>
In-Reply-To: <20270101205514.2322866-1-pbonzini@redhat.com>
References: <20270101205514.2322866-1-pbonzini@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124; envelope-from=pbonzini@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dennis Reußwig <dennis@reusswig.codes>

IA32_VMX_EPT_VPID_CAP bit 23 reports supervisor shadow-stack control
for EPT (EPTP bit 7, EPT entry bit 60).  QEMU does not name the bit, so
it is dropped from the VMX capabilities of the guest even when KVM
supports it for nested guests.  Name it "vmx-ept-sss" so that
"-cpu host" passes it through, and drop it when the guest has no
shadow stacks (cet-ss=off).

Windows with Hyper-V/VBS appears to enable CET for its guests only
when it is offered MBEC, and with CET it does not boot unless this bit
is set.  KVM support for supervisor shadow-stack control in nested EPT
is posted at
https://lore.kernel.org/r/20261204-nested-sss-v1-0-57de06f58b2b@reusswig.codes

Signed-off-by: Dennis Reußwig <dennis@reusswig.codes>
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Link: https://lore.kernel.org/r/20261204-vmx-ept-sss-v1-1-5059141bd197@reusswig.codes
---
 target/i386/cpu.h | 1 +
 target/i386/cpu.c | 6 +++++-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/target/i386/cpu.h b/target/i386/cpu.h
index 0ceb4be7413..72cb84e2168 100644
--- a/target/i386/cpu.h
+++ b/target/i386/cpu.h
@@ -1374,6 +1374,7 @@ uint64_t x86_cpu_get_supported_feature_word(X86CPU *cpu, FeatureWord w);
 #define MSR_VMX_EPT_INVEPT                           (1ULL << 20)
 #define MSR_VMX_EPT_AD_BITS                          (1ULL << 21)
 #define MSR_VMX_EPT_ADVANCED_VMEXIT_INFO             (1ULL << 22)
+#define MSR_VMX_EPT_SSS                              (1ULL << 23)
 #define MSR_VMX_EPT_INVEPT_SINGLE_CONTEXT            (1ULL << 25)
 #define MSR_VMX_EPT_INVEPT_ALL_CONTEXT               (1ULL << 26)
 #define MSR_VMX_EPT_INVVPID                          (1ULL << 32)
diff --git a/target/i386/cpu.c b/target/i386/cpu.c
index 5d7375cfd64..bfded7f6da5 100644
--- a/target/i386/cpu.c
+++ b/target/i386/cpu.c
@@ -1753,7 +1753,7 @@ FeatureWordInfo feature_word_info[FEATURE_WORDS] = {
             NULL, NULL, NULL, NULL,
             NULL, NULL, NULL, NULL,
             "vmx-ept-2mb", "vmx-ept-1gb", NULL, NULL,
-            "vmx-invept", "vmx-eptad", "vmx-ept-advanced-exitinfo", NULL,
+            "vmx-invept", "vmx-eptad", "vmx-ept-advanced-exitinfo", "vmx-ept-sss",
             NULL, "vmx-invept-single-context", "vmx-invept-all-context", NULL,
             NULL, NULL, NULL, NULL,
             "vmx-invvpid", NULL, NULL, NULL,
@@ -2051,6 +2051,10 @@ static FeatureDep feature_dependencies[] = {
         .from = { FEAT_7_1_EAX,             CPUID_7_1_EAX_FRED },
         .to = { FEAT_VMX_ENTRY_CTLS,        VMX_VM_ENTRY_LOAD_IA32_FRED },
     },
+    {
+        .from = { FEAT_7_0_ECX,             CPUID_7_0_ECX_CET_SHSTK },
+        .to = { FEAT_VMX_EPT_VPID_CAPS,     MSR_VMX_EPT_SSS },
+    },
 };
 
 typedef struct X86RegisterInfo32 {
-- 
2.98.0



