Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD1F606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 27 Dec 2026 08:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=itczp+WG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhjSJ-0003vr-N4; Sun, 27 Dec 2026 03:18:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <459498995@qq.com>) id 1xheXX-0003ME-D2
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 22:03:19 -0500
Received: from out162-62-57-210.mail.qq.com ([162.62.57.210])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <459498995@qq.com>) id 1xheXS-0001KO-St
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 22:03:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1798340583; bh=RXc/jvtaX9jUe6t7PTugXMkxFQHehBffXdiDXE+mRKw=;
 h=From:To:Cc:Subject:Date;
 b=itczp+WG/ewZc8q5WvhG+yL3FAwzFiVjNFavsZiHOZFhaSB9bR1dcLlpgBN4yCgt4
 JW2aMLIBfV8r76WABhtKgXVZLlPcdHRJrTOXtV+DDqk1jkGZnIMh3dKujm7BYgRQ+i
 ja2RLQ3JUJeHNK+1rN/rxGAYubimlqw2zyXMUSOw=
Received: from localhost.localdomain ([14.22.11.163])
 by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
 id B5B16FA; Sun, 27 Dec 2026 11:02:53 +0800
X-QQ-mid: xmsmtpt1798340573t2b4u3n62
Message-ID: <tencent_A450AC67B7988B2CC9288F6683A39AF7690A@qq.com>
X-QQ-XMAILINFO: OBlHcmIAkWj95tCcdPomfbfRwvTdAxO3NGfuAcrv46r2mZPYayCifV7D7ZpEuz
 scpSufzC2qGmt3d/6qHKHuwxExhtpl+y8l7kg7u+pCeL24h4IVGqqXbqkERR5z2pEgcWc3xjQ+3c
 nNK3Jt8YBIZcZuvZMsTt9A7FQenfgkHLy3aVjxINtqhIz1gUE7/4nORG3lNE2wssBeAYDUX9t0jz
 l0YeXecNKquyYMh4OuYSj67fXHvlhnfioP/Dh/d2td99y1PaiRNsMfVb1ND/k/37CBgBbEKA5wbr
 b5rFTxcNbDU273LiUaSBXK6t/YVhuWyF7CF9Sdxb91a+SRr0mJjgXjhRGIU2d0PK25oNe3sj3p5O
 6KwzcO65wJhyyf2j5IwKFZYWjBhgrw4+W3AMVajPIeDD1m8NdfgTMnm38pt02p7YMUX51jV7fK2Z
 jaemnZhclfelNaiom63PqhIDOh6G6Cv2M1EjfcR6zaIO+rN9TZIwOFgTY+cjnVyftMjNuzGd0ITR
 mylgQbcbvSWibMiOG1QySuc28Kuwc8wwwDeufGZnQijUy3y8HWddjOTtsRUUufDJFZblMjuWjnfq
 2S/yLxNRceq2/g6IpaRoflCm7eb8q9i9iX/XmmCJGo9+m1PaT9A02uayGbjYwqLurvCLlc76Cnom
 +QfmaEelHvM7Py2+RzcOvySZbCwqQBQxfqxEbUJzBcyTSWllCGZDehgstltLCjQsoSW3qDI7dZBk
 KABSA3rrBc2HT0UhTyO5w/iEIc+4LSechTDGTRj7wwsl3MYDcA9wM4TAIGZsvw+NRyDQ3RrMxWXf
 kz17N/VD6Kzm84Axgn3VSyb0asCl310YQ7Hd2PiboGCkCh45S8bZUwkHuPAbEV8akVRs9Oc6tmBA
 quO/4o+mPU7ea6D75D+mpGSDglYjaOXLViujuB7lqFD9i7+FooTqoa3C86JQCME7gXLO49mLNygB
 edJfJD0gl/Ctuk+BTRXechmLNNLnrARJXNvUpNCaqJKKgXV1OZlxKnbk0yFYjifNgOweAuopPUx6
 f+GrwgkK+djqGLB/1bFKdzBawZL6FpxEeLF2YOfyNFrJQWlbUFK3q3wMXtQJtd4uH2hDIM7jXLyO
 nApYv0j1ltRn/IIk4hsPBctBpQwPzLDO3afrmRguOt8yl9N1s=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: xin guo <459498995@qq.com>
To: qemu-devel@nongnu.org
Cc: pbonzini@redhat.com, mtosatti@redhat.com, kvm@vger.kernel.org,
 459498995@qq.com
Subject: [PATCH] target/i386/kvm: Set HV_PERF_MONITOR_AVAILABLE when vPMU is
 enabled
Date: Sun, 27 Dec 2026 11:02:51 +0800
X-OQ-MSGID: <20261227030251.2362607-1-459498995@qq.com>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=162.62.57.210; envelope-from=459498995@qq.com;
 helo=out162-62-57-210.mail.qq.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HELO_STATIC_HOST=-0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 27 Dec 2026 03:17:55 -0500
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When vPMU is available, set HV_PERF_MONITOR_AVAILABLE (CPUID
0x40000003 EDX[2]) in the Hyper-V features leaf.
Windows HAL checks this bit to select the hardware PMU profile source
over DefaultProfileInterface.

Signed-off-by: xin guo <459498995@qq.com>
---
 target/i386/kvm/kvm.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/target/i386/kvm/kvm.c b/target/i386/kvm/kvm.c
index 302621f30a..46a945d1e4 100644
--- a/target/i386/kvm/kvm.c
+++ b/target/i386/kvm/kvm.c
@@ -1614,6 +1614,9 @@ static int hyperv_fill_cpuids(CPUState *cs,
 
     /* Not exposed by KVM but needed to make CPU hotplug in Windows work */
     c->edx |= HV_CPU_DYNAMIC_PARTITIONING_AVAILABLE;
+    if (cpu->enable_pmu) {
+        c->edx |= HV_PERF_MONITOR_AVAILABLE;
+    }
 
     c = &cpuid_ent[cpuid_i++];
     c->function = HV_CPUID_ENLIGHTMENT_INFO;
-- 
2.43.7


