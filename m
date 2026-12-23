Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A58F0606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:13:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DqhAj7iy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgHTH-0005bC-6L; Wed, 23 Dec 2026 03:13:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <3R1ArawkKCvQZejcaheodckkcha.Ykimaiq-Zarahjkjcjq.knc@flex--dingelish.bounces.google.com>)
 id 1xgE7b-0005OF-H2
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 23:38:41 -0500
Received: from mail-dl1-x1247.google.com ([2607:f8b0:4864:20::1247])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from
 <3R1ArawkKCvQZejcaheodckkcha.Ykimaiq-Zarahjkjcjq.knc@flex--dingelish.bounces.google.com>)
 id 1xgE7X-0004iq-Ed
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 23:38:39 -0500
Received: by mail-dl1-x1247.google.com with SMTP id
 a92af1059eb24-1383723dfddso2042966c88.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 20:38:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1798000712; x=1798605512; darn=nongnu.org;
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=fMOtdvkVFB6kyS2FtQVfDWS2ac9oAVVBIKPKhcp4K4M=;
 b=DqhAj7iyZoHqZJX69SiZCceWM5B8fosrcjdhsCPTtCNrI2sr6qJOXBHwNowqL/oitK
 z0EQ/QaQEms7HIrJPQ8MyUbNJzMWeIE7Pp844NfAJ2y7VtHPQKfyZ2TPDjiCD6O/tBYY
 4OYgvXnQ0izFe2FbCLBxZ2zKFFOQYG8Z8Z4kbA6HETe2lMciuwe8Gqhh1LLW0PiMtoso
 EYfoSC3myWF275ZKo3ds255Ze5YIBVPstvQR5NMI9TpMaE+4UQXdoMOHj51Q/1vSoJ+8
 GNKygw2GXhhWIZUVpYIXZgroYhf7aITboyQovri/mAJL3W0wkbCIh1J2o7Ksk6lqXeIO
 p+eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798000712; x=1798605512;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fMOtdvkVFB6kyS2FtQVfDWS2ac9oAVVBIKPKhcp4K4M=;
 b=n2OLP21FE+0dYvShBZAjfGefwur/xzhAE+8HB7/7rFCOsNGo4OUz1IuDxfRIyaCBgd
 TEbVM9TNcRPmSkJpoTAml0qqx9yXBmd9UcRorYw+zhVLeMi52Y78YKNQaj2pmYYRSk9n
 A5nqsjfviSw9yxv11FtnPMH3CZ1OOQfEpalT2u+gyq8EEk6QTl6kbAmWPp+WR6W6nlMA
 dKncRA/nNIxHfvTZN3jPNPU2SQ+EUGNV6hgbY4fRXYimfqPzivqd+L+15F19NumjTPyZ
 xsVVF7WgPwNxBdebpcMbGNIjYGO9aMG4jbyE1BxswfY+rdUgQspmD44wGepu0B3s1Qgb
 0wGg==
X-Gm-Message-State: AB4q+uEfYY5p7Bm/kMRJHzCxEqYQB6aDMDbiBovrIRJVuqULFQX5DFEq
 RNK/uUFTKsYFVpGsltuO9ZNeQumwbpiN5yGqiwizbHnxpK7pO1XzJ9IQWbjeIIn8Ngfq0ubkj2v
 BaF1uCrK29OzkpGjoJbqPmib0e5VivKgxtwO6fTHDJjvQM9zZOjX+M+3x+gOeglk5cq9ghwnp5/
 w0MduZVyUlwNqcjYsAMvSPcWvgFO1HqXoUDS7pSdKOeayCR0WO3bU=
X-Received: from dybse15.prod.google.com ([2002:a05:7301:490f:b0:38a:b2af:d47])
 (user=dingelish job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:dc11:b0:376:13e5:e8fe with SMTP id
 5a478bee46e88-38b181e7552mr6269363eec.3.1798000711724; 
 Tue, 22 Dec 2026 20:38:31 -0800 (PST)
Date: Tue, 22 Dec 2026 20:38:23 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223043827.2150645-1-dingelish@google.com>
Subject: [PATCH 0/4] hw/i386/microvm: Keep PCIe MMIO64 below TDX/SEV attribute
 bits
From: Yu Ding <dingelish@google.com>
To: qemu-devel@nongnu.org
Cc: kvm@vger.kernel.org, Paolo Bonzini <pbonzini@redhat.com>,
 Sergio Lopez <slp@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Richard Henderson <richard.henderson@linaro.org>,
 Marcelo Tosatti <mtosatti@redhat.com>, 
 Zhao Liu <zhao1.liu@intel.com>, Xiaoyao Li <xiaoyao.li@intel.com>, 
 Tom Lendacky <thomas.lendacky@amd.com>, Michael Roth <michael.roth@amd.com>, 
 Yu Ding <dingelish@google.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1247;
 envelope-from=3R1ArawkKCvQZejcaheodckkcha.Ykimaiq-Zarahjkjcjq.knc@flex--dingelish.bounces.google.com;
 helo=mail-dl1-x1247.google.com
X-Spam_score_int: -100
X-Spam_score: -10.1
X-Spam_bar: ----------
X-Spam_report: (-10.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.498,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 USER_IN_DEF_DKIM_WL=-7.5 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 23 Dec 2026 03:12:51 -0500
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes 64-bit PCIe MMIO window placement in microvm for Intel
TDX and AMD SEV/SEV-ES/SEV-SNP-based confidential virtual machines, as
well as guests with guest_phys_bits < phys_bits.

Currently, microvm enables host-phys-bits=on and places GPEX's 64-bit
MMIO window in the top quarter of [0, 1 << phys_bits). For example, in a
TDX guest with GPAW-52, it is [0xc000000000000, 0xfffffffffffff]. That
placement breaks 64-bit BARs in two cases:

1. guest_phys_bits < phys_bits (hosts limited to 4-level EPT/NPT, or
   -cpu ...,guest-phys-bits=48): the window lies above the highest GPA
   that KVM can map.

2. Confidential guests, where the topmost physical address bit is an
   "attribute" rather than an address bit (bit 51 on 52-bit hosts, bit
   47 on 48-bit hosts):
   - Intel TDX (GPAW-52 / GPAW-48): bit 51 (or 47) is the shared bit.
     KVM's tdx_emulate_mmio() clears it before forwarding the access to
     QEMU (e.g., 0xc000000000000 -> 0x4000000000000), so the access
     lands in unmapped space.
   - AMD SEV, SEV-ES and SEV-SNP (cbitpos=51 / 47): the C-bit is
     removed from physical_mask by the Linux guest in sme_enable(), so
     it cannot map the BARs at all.
   In both cases modern virtio-pci devices fail to probe with "device
   uses modern interface but does not have VIRTIO_F_VERSION_1"
   (-EINVAL). As a result, both virtio-net-pci and vhost-vsock-pci are
   unusable in microvm,pcie=on confidential guests.

Project Oak users have had this issue since 2024
(https://github.com/project-oak/oak/issues/5044). They rely on my stupid
workaround in system/physmem.c. This series addresses it with a few
minor changes:

- Patch 1 makes microvm prefer cpu->guest_phys_bits over cpu->phys_bits.
- Patch 2 adds an optional usable_phys_bits() callback to
  X86ConfidentialGuestClass and clamps the microvm window to it.
- Patch 3 implements it for TDX: 51 for GPAW-52, 47 for GPAW-48.
- Patch 4 implements it for SEV/SEV-ES/SEV-SNP (SevCommonState):
  MIN(phys_bits - reduced_phys_bits, cbitpos).

On pc/q35, the 64-bit PCI hole starts above RAM and BARs are allocated
by firmware, so we only change microvm here. Regular guests with
guest_phys_bits == phys_bits (or 0, the default under TCG) are not
affected, so the microvm ACPI tables in tests/data/acpi are unchanged.
microvm does not support cross-version migration, so no compat property
is needed.

Patches 3 and 4 depend on patch 2. For stable backports, the series
needs QEMU 9.1 or later, which introduced guest-phys-bits,
X86ConfidentialGuest and sev-common. For 9.1 to 10.0, which do not
support Intel TDX, patch 3 should be dropped.

Testing
-------

Guest: Linux 6.12 kernel and stage1 (initramfs) from the Project Oak
containers stack (https://github.com/project-oak/oak), booted with Oak's
stage0 firmware on microvm,acpi=on,pcie=on with virtio-net-pci (and
vhost-vsock-pci for the full Oak runs).

Intel Xeon Silver 4509Y (phys_bits=52), Linux 7.3.7 host, TDX module
1.5.06:
  - TDX GPAW-52 (-cpu host): window moved from
    [0xc000000000000, 0xfffffffffffff] to
    [0x6000000000000, 0x7ffffffffffff]; virtio-net-pci and
    vhost-vsock-pci probe, and the full Oak container workload boots
    including TDX quote generation.
  - TDX GPAW-48 (-cpu host,guest-phys-bits=48): td_info.gpa_width=0x30,
    window at [0x600000000000, 0x7fffffffffff]; same result.
  - Non-confidential KVM: -cpu host unchanged at
    [0xc000000000000, 0xfffffffffffff]; -cpu host,guest-phys-bits=48
    gives [0xc00000000000, 0xffffffffffff].

AMD EPYC 9124 (phys_bits=52, cbitpos=51), Linux 6.16.3 host,
-cpu EPYC-Genoa:
  - Before the series (096b0687e6), SEV (sev-guest, policy=0x1) and
    SEV-SNP guests both get the window at
    [0xc000000000000, 0xfffffffffffff]; virtio-net-pci BAR 4 is
    assigned at 0xc000000000000 and the probe fails with -EINVAL.
  - With the series and reduced-phys-bits=1, the window moves to
    [0x6000000000000, 0x7ffffffffffff]; with reduced-phys-bits=6, to
    [0x300000000000, 0x3fffffffffff]. In all four combinations (SEV
    and SEV-SNP, each with both values) virtio-net-pci probes and eth0
    comes up.

AMD EPYC 7601 (phys_bits=48, cbitpos=47), Linux 7.3.8 host, SEV
firmware 0.17.49, -cpu host:
  - Before the series (096b0687e6), SEV (policy=0x1) and SEV-ES
    (policy=0x5) guests with cbitpos=47,reduced-phys-bits=1 both get
    the window at [0xc00000000000, 0xffffffffffff]; virtio-net-pci
    BAR 4 is assigned at 0xc00000000000 and the probe fails with
    -EINVAL.
  - With the series and reduced-phys-bits=1, the window moves to
    [0x600000000000, 0x7fffffffffff]; with reduced-phys-bits=5, to
    [0x60000000000, 0x7ffffffffff]. In all four combinations (SEV and
    SEV-ES, each with both values) virtio-net-pci probes and eth0
    comes up.

Build and automated tests:
  - Each patch builds on its own (KVM-enabled x86_64-softmmu); a
    --disable-kvm build is also clean.
  - qtest bios-tables-test /x86_64/acpi/microvm* (7/7, including
    pcie) and qom-test /x86_64/qom/microvm pass.

Yu Ding (4):
  hw/i386/microvm: Use guest_phys_bits for PCIe MMIO64 when non-zero
  i386/cgs: Add usable_phys_bits() and use it in microvm
  i386/tdx: Implement usable_phys_bits() for TDX guests
  i386/sev: Implement usable_phys_bits() for SEV guests

 hw/i386/microvm.c                | 19 ++++++++++++++++++-
 target/i386/confidential-guest.h | 23 +++++++++++++++++++++++
 target/i386/kvm/tdx.c            | 12 ++++++++++++
 target/i386/sev.c                | 24 ++++++++++++++++++++++++
 4 files changed, 77 insertions(+), 1 deletion(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog


