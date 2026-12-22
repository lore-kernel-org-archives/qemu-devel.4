Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 598D060A261A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:44:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sjtu.edu.cn header.i=@sjtu.edu.cn header.a=rsa-sha256 header.s=default header.b=OJ9mKLTy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg09Q-0002pF-D6; Tue, 22 Dec 2026 08:43:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <muliang.shou@sjtu.edu.cn>)
 id 1xfvWT-0003WM-RO
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 03:47:07 -0500
Received: from smtp186.sjtu.edu.cn ([202.120.2.186])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <muliang.shou@sjtu.edu.cn>)
 id 1xfvWR-0006ps-HM
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 03:47:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=sjtu.edu.cn;
 s=default; t=1797929166;
 bh=JgTw9j/FBetbbrn5/ooFYK4Fzjp0cB7gMr5HSZtNkxI=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=OJ9mKLTytnaDbe/kRgFJUpRZrwJdGU1VHa2/a9PPrNMvgQuSM1YQDwz/rCyi+NlZK
 U4VKw1kYxqwLoECtXVDjx21Th1OkpM0kXiBfBLkN/In3aNPWrW0GL92+4xZ4aQZ5CX
 EAiqUZ/ftK1F/1mVtcjBeM6mf/CVE4sSyNdqEBfM+9CVOCr2PnhTy3xiA7E8iAt4yh
 6KemQmqDRw5+lvjtNplgV1oXpYjKa+xvxBNwFsF/WjEuS8xaQHOkvq6G5kQaDPJJv9
 APiVq1GcC+FPVk2H63QykAM8ziNXGR8Wihk4edn7LhLZkz0T/Fhq0bAAyATlOZkKnr
 sTQssEl4WYSSQ==
Received: from proxy188.sjtu.edu.cn (smtp188.sjtu.edu.cn [202.120.2.188])
 by smtp186.sjtu.edu.cn (Postfix) with ESMTPS id 20F612FEE32;
 Tue, 22 Dec 2026 08:46:06 +0000 (UTC)
Received: from mshou-H610M-K-DDR4.. (unknown [202.120.40.100])
 by proxy188.sjtu.edu.cn (Postfix) with ESMTPSA id 09B63143653;
 Tue, 22 Dec 2026 16:46:05 +0800 (CST)
From: Muliang Shou <muliang.shou@sjtu.edu.cn>
To: qemu-devel@nongnu.org
Cc: kvm@vger.kernel.org, pbonzini@redhat.com, mtosatti@redhat.com,
 richard.henderson@linaro.org, mst@redhat.com, david@kernel.org,
 imammedo@redhat.com, cohuck@redhat.com, philmd@oss.qualcomm.com,
 zhao1.liu@intel.com, marcandre.lureau@redhat.com, berrange@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, alex.bennee@linaro.org,
 liulingling@sjtu.edu.cn
Subject: [RFC PATCH 3/4] linux-headers: add GVM interrupt forwarding ABI
Date: Tue, 22 Dec 2026 16:45:57 +0800
Message-ID: <20261222084558.1329887-4-muliang.shou@sjtu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222084558.1329887-1-muliang.shou@sjtu.edu.cn>
References: <20261222084558.1329887-1-muliang.shou@sjtu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=202.120.2.186;
 envelope-from=muliang.shou@sjtu.edu.cn; helo=smtp186.sjtu.edu.cn
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 22 Dec 2026 08:43:26 -0500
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Import the KVM capability, exit definitions and APIC reinjection
ioctls required for GVM interrupt forwarding.

Signed-off-by: Muliang Shou <muliang.shou@sjtu.edu.cn>
---
 linux-headers/linux/kvm.h | 48 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/linux-headers/linux/kvm.h b/linux-headers/linux/kvm.h
index aea4ab5c69..947345fe63 100644
--- a/linux-headers/linux/kvm.h
+++ b/linux-headers/linux/kvm.h
@@ -187,6 +187,11 @@ struct kvm_exit_snp_req_certs {
 #define KVM_EXIT_LOONGARCH_IOCSR  38
 #define KVM_EXIT_MEMORY_FAULT     39
 #define KVM_EXIT_TDX              40
+#define KVM_EXIT_DSM_APIC_BASE    47
+/* Unified forwarding ABI used by GVM-kernel shared-memory/v7.3. */
+#define KVM_EXIT_DSM_IRQ_FORWARD  44
+#define KVM_DSM_IRQ_FORWARD_XAPIC_ICR   1
+#define KVM_DSM_IRQ_FORWARD_X2APIC_ICR  2
 #define KVM_EXIT_ARM_SEA          41
 #define KVM_EXIT_ARM_LDST64B      42
 #define KVM_EXIT_SNP_REQ_CERTS    43
@@ -236,6 +241,22 @@ struct kvm_run {
 	__u64 psw_addr; /* psw lower half */
 #endif
 	union {
+		struct {
+			__u32 vcpu_id;
+			__u32 type;
+			__u32 val;
+			__u32 val2;
+			__u32 dest_id;
+			__u32 pad;
+			__u64 data;
+		} dsm_irq_forward;
+		/* KVM_EXIT_DSM_APIC_BASE */
+		struct {
+			__u32 id;
+			__u8 host;
+			__u32 index;
+			__u64 data;
+		} x2msr_base;
 		/* KVM_EXIT_UNKNOWN */
 		struct {
 			__u64 hardware_exit_reason;
@@ -979,6 +1000,7 @@ struct kvm_enable_cap {
 #define KVM_CAP_ARM_EL2 240
 #define KVM_CAP_ARM_EL2_E2H0 241
 #define KVM_CAP_RISCV_MP_STATE_RESET 242
+#define KVM_CAP_X86_DSM_IRQ_FORWARD 253
 #define KVM_CAP_ARM_CACHEABLE_PFNMAP_SUPPORTED 243
 #define KVM_CAP_GUEST_MEMFD_FLAGS 244
 #define KVM_CAP_ARM_SEA_TO_USER 245
@@ -1342,6 +1364,32 @@ struct kvm_s390_keyop {
 #define KVM_GET_DEVICE_ATTR	  _IOW(KVMIO,  0xe2, struct kvm_device_attr)
 #define KVM_HAS_DEVICE_ATTR	  _IOW(KVMIO,  0xe3, struct kvm_device_attr)
 
+/* GVM APIC reinjection requires the matching kernel. */
+struct kvm_dipi_params {
+	int vcpu_id;
+	__u32 val;
+	__u32 val2;
+	__u32 dest_id;
+};
+#define KVM_DSM_IPI               _IOW(KVMIO, 0xf3, struct kvm_dipi_params)
+
+struct kvm_x2apic_params {
+	__u32 vcpu_id;
+	__u32 pad;
+	__u64 data;
+};
+#define KVM_DSM_X2APIC            _IOW(KVMIO, 0xf4, struct kvm_x2apic_params)
+
+struct kvm_apic_base_params {
+	__u32 vcpu_id;
+	__u8 host;
+	__u8 pad0[3];
+	__u32 index;
+	__u32 pad1;
+	__u64 data;
+};
+#define KVM_DSM_APIC_BASE         _IOW(KVMIO, 0xf5, struct kvm_apic_base_params)
+
 /*
  * ioctls for vcpu fds
  */
-- 
2.43.0


