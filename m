Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FCE7606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 02:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=npdYa4YX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xijUN-0003LG-UY; Tue, 29 Dec 2026 21:32:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <koazy271@gmail.com>)
 id 1xijUI-0003KX-Ht
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 21:32:27 -0500
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <koazy271@gmail.com>)
 id 1xijUG-0003ai-EI
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 21:32:25 -0500
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-8f262056765so3331260b3a.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 18:32:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798597940; x=1799202740; darn=nongnu.org;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=e3wkGQtXKGz3MCmwqedgieNjsg3MvfFXiv2a3GhAl44=;
 b=npdYa4YXrJneNHFSARb2ToZvsNRAb//9dDth8qctUBXe/+6s196HnTs6mkPGMqemWB
 /Asqvks7pKAIamgNzKHofJxPtYysxBNyrYOCKuKZfbRQZaBvgYd5znkF+hXw4GPs44I2
 HX/SDyZGoWkC4uYR2/zV+Val8aCpOjWcoDvBnuo/S5ty7wo6YObJYtGwU/HTkHezAicm
 UboYcxQF11oEwxQPYqv2qMkhoPo/+Cf538h1m5zmQUHbKf8Z0WKaYVVWzwuro8J87Hy9
 8V2i+12rQVq9k6W/zLcNz/MXhiY3OGtPlpylem2yd6ya7f1G6peO269S3liB/okuT3Ya
 voGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798597940; x=1799202740;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=e3wkGQtXKGz3MCmwqedgieNjsg3MvfFXiv2a3GhAl44=;
 b=rKG4N3KmRT3CHRHm3yqlN1gk2dBD9pA/hYOPrW15pPsXwl2RrUQMO/ym4rYXdkE8Vy
 6oc4LKA5g0aD/EbfxlrRiAuHGhJp8oKkRkUif8Q8GNmGkSrf3L863bEnNKZ6I/NF+VO9
 TIaJX08sSSetSgYelAKlVXeHGkG40myhePdno7eYZFdwzgTyy5Sr4X0CoMvvta3SsRaR
 XbXCwe+vt4csrkt2PLEiPy2z/i8Jcf24j6DeRrpIDq+SvDeiTNdTEKCsBHRh1ceJFFPD
 bpOywBldEt8JVo3cPPcUo45XitMsZCi5YXize76Lw8VOq40W91JN+KUI+w7PmQG37x6o
 4TzA==
X-Gm-Message-State: AB4q+uETkI/f85pDsLU1dk6j/ONA3TcMZBywYEj6CLUsWNFW4yJG4aiE
 p4lMmJAQeoGoVnkJxspBVqomyV4ls4I+o/RZq1vQFZetv8zCaGi4spaq7P/RkY2UE+KTnA==
X-Gm-Gg: AZFdTZf5AFWH1JoR2Q1U3cQCC2ThdjtP/Enxk5zsF1H/ZTH8+Y6dgkG7AAXOnySwBmr
 cSPbJEB31KDR4vXRZFE2GGO8oMnOj0ALwyWGkpM6dBthnRiIsyPRV/BAv8KwUl6KocVFEhZTmcU
 RoNrqM+K695Hoy8n8rZuAaPIAa4eUap9N8vJ3ikuRSO5xk+JCw9qQIP6Mrt2VAcewnumVgLVwrz
 l+PckzElpEjjrSrtlF782UghL9YNcSB6dxH+k+LpxBejOxA7+37YI3RHqB2W2DjP5g6dFHM2WTJ
 sFYe8cpMhL3SPE3/AW3PiivMiYO6HFmOFUkcVEUczX0AeG4ss5AVj9REsWfuCrclMuRJfxkjHmQ
 xPRJJHlViZUe8gt+J8F07s3WD1uxL7/1uExOZIDHL9BqeVDy41QMtTL8mf9trIYqahST9fN0gxC
 zwUoly2wSFXOxaLXpcC26EPvqUAwH2GKN2ASKr8mOyE6sleypB7FONTp1mQkKqVGDePgJn6J52l
 ZM2sr0nkuWChGSEJ/HrPv59/fZFpXCX5OE1wpIKIeVq0IkT+P67fmmMxjETXZ2GtNGsdss5FbCH
 5APfd7yWLdzvyYqcs5K3+HON9B7ryWftp0b1tlmaYVsRZs/deJ7wfnVNT8SjaxDYQEVQJ/A4HYV
 njhVEYG70yCtm
X-Received: by 2002:a17:90b:3c83:b0:3b9:730d:678c with SMTP id
 98e67ed59e1d1-3bbbb42112dmr15727786a91.20.1798597940288; 
 Tue, 29 Dec 2026 18:32:20 -0800 (PST)
Received: from [192.168.1.100] ([175.152.159.8])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb815599a7sm49021562a91.5.2026.12.29.18.32.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 18:32:20 -0800 (PST)
From: koazy <koazy271@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, mjt@tls.msk.ru, pbonzini@redhat.com,
 mtosatti@redhat.com, zhao1.liu@intel.com, kvm@vger.kernel.org
Subject: [RFC PATCH stable-10.0] hide unsupported CET features
Date: Wed, 30 Dec 2026 10:27:32 +0800
Message-ID: <179859765290.16416.14577085476427611956@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::431;
 envelope-from=koazy271@gmail.com; helo=mail-pf1-x431.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With -cpu host,migratable=off, stock v10.0.16 exposed SHSTK
(CPUID.7.0:ECX[7]) and XSAVES, but did not enumerate CET_USER.
CPUID.0xD.1:ECX[11] was clear and CPUID.0xD.11:EAX was zero.

The proposed fix does not add CET state support. In
kvm_arch_get_supported_cpuid() it masks off the SHSTK and IBT bits
for CPUID leaf 7 subleaf 0.

This deliberately disables guest CET protection (both SHSTK and
IBT). It avoids new migration state, but still changes guest-visible
CPU features, which may itself affect migration between hosts or
versions.

Verification so far is limited to build and synthetic checks.
The patched QEMU 10.0.17 builds for x86_64 KVM, all 42 existing
cases in test-x86-cpuid-compat passed, and a 5,276-vector CPUID
check confirms that only the SHSTK and IBT bits change.

AI-used-for: code
Signed-off-by: koazy <koazy271@gmail.com>
---
 target/i386/cpu.h     | 4 ++++
 target/i386/kvm/kvm.c | 6 ++++++
 2 files changed, 10 insertions(+)

diff --git a/target/i386/cpu.h b/target/i386/cpu.h
index d5484f0..a884ee7 100644
--- a/target/i386/cpu.h
+++ b/target/i386/cpu.h
@@ -887,6 +887,8 @@ uint64_t x86_cpu_get_supported_feature_word(X86CPU *cpu, FeatureWord w);
 #define CPUID_7_0_ECX_WAITPKG           (1U << 5)
 /* Additional AVX-512 Vector Byte Manipulation Instruction */
 #define CPUID_7_0_ECX_AVX512_VBMI2      (1U << 6)
+/* CET shadow stack */
+#define CPUID_7_0_ECX_CET_SHSTK         (1U << 7)
 /* Galois Field New Instructions */
 #define CPUID_7_0_ECX_GFNI              (1U << 8)
 /* Vector AES Instructions */
@@ -930,6 +932,8 @@ uint64_t x86_cpu_get_supported_feature_word(X86CPU *cpu, FeatureWord w);
 #define CPUID_7_0_EDX_TSX_LDTRK         (1U << 16)
 /* Architectural LBRs */
 #define CPUID_7_0_EDX_ARCH_LBR          (1U << 19)
+/* CET indirect branch tracking */
+#define CPUID_7_0_EDX_CET_IBT           (1U << 20)
 /* AMX_BF16 instruction */
 #define CPUID_7_0_EDX_AMX_BF16          (1U << 22)
 /* AVX512_FP16 instruction */
diff --git a/target/i386/kvm/kvm.c b/target/i386/kvm/kvm.c
index 3896b12..7ebd9d8 100644
--- a/target/i386/kvm/kvm.c
+++ b/target/i386/kvm/kvm.c
@@ -490,12 +490,18 @@ uint32_t kvm_arch_get_supported_cpuid(KVMState *s, uint32_t function,
         if (host_tsx_broken()) {
             ret &= ~(CPUID_7_0_EBX_RTM | CPUID_7_0_EBX_HLE);
         }
+    } else if (function == 7 && index == 0 && reg == R_ECX) {
+        /* QEMU lacks the CET state needed for shadow stacks. */
+        ret &= ~CPUID_7_0_ECX_CET_SHSTK;
     } else if (function == 7 && index == 0 && reg == R_EDX) {
         /* Not new instructions, just an optimization.  */
         uint32_t edx;
         host_cpuid(7, 0, &unused, &unused, &unused, &edx);
         ret |= edx & CPUID_7_0_EDX_FSRM;
 
+        /* IBT also requires the CET control registers. */
+        ret &= ~CPUID_7_0_EDX_CET_IBT;
+
         /*
          * Linux v4.17-v4.20 incorrectly return ARCH_CAPABILITIES on SVM hosts.
          * We can detect the bug by checking if MSR_IA32_ARCH_CAPABILITIES is
-- 
2.52.0.windows.1


