Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44672606A684
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 12:33:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XuT9IvcA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi9uM-0005uT-H2; Mon, 28 Dec 2026 07:32:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <haseebashraf091@gmail.com>)
 id 1xi9uJ-0005u4-3f
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 07:32:55 -0500
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <haseebashraf091@gmail.com>)
 id 1xi9uG-0007BO-JT
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 07:32:54 -0500
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bcb9d0f8c0so38297375e9.0
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 04:32:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798461170; x=1799065970; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=evPj3PjkwdiL3HMrGyc1e7C4lwDYQ8UGpGdKFxKcdcQ=;
 b=XuT9IvcAJqGUMwXUic2/HWdymjF5mTW3QhpDqO26u90r6GrbeV9HxTgYJrn0peG/LH
 keMk+k8E0LmMxYgdVQuO2275dA3n84gAnmBR8bjXqgjWAR3WwNyJmKnj2t3uzDmredDC
 G+mMkJjopcjxDErImmPZ55m1HpaVvCBQLBUyM1O44CtNZ/JjL1Qj9cT3/kHOwvgrmMzz
 7Sac0iwtoS1Db6J5Doz8ROjj7M+qaljl16d30bcWoXB0SUgSKeQWk40DXOApl8ElYV1G
 mM+KJWw1T/1lb3qDr3OzzfSo6SYY+Yk2lSl3daf5f2Nv8WnB5hSqEg/IAJxbZSP/VoXb
 dl0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798461170; x=1799065970;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=evPj3PjkwdiL3HMrGyc1e7C4lwDYQ8UGpGdKFxKcdcQ=;
 b=UBeVNDV1T3SfmMDl6Cgh5y7IQm/LhTHVTUe5vKXBZXGfCSnFxvP9xDN83vt7t5UO/t
 XDQT4u29+N6QpMyzv+S4Vi7VAh1wXVzzqZO0x/o7CnNBfols+CTG24krBMsXh/gYk0Sx
 w4rRAFBSqgbEtRDnmYf3moXBFgx1uXg9AgmvzdrCr8ZMwApMjB8GAnoCRvorOdCwNynO
 I0NpyJ5ipfRlh1uXRTjAT5z0ScEDhPyL2X/rFwT+6O+V0eMeQ8L/4TrYYu5j+yf66/Pp
 UU3X8vgVrmDpVSfZzpOyUwNPJZHsK1WrC30uMqNlJqlK14c312fYodfHrxkA8LR4K/wy
 33vQ==
X-Forwarded-Encrypted: i=1;
 AL+hErExoShOkHMO6Tuolp4nScMqKI0fU5y9Z5ORyDmHGiZjoQvDpj4hBmXfvD05tufMEM9cxif9krQ/epov@nongnu.org
X-Gm-Message-State: AB4q+uFpI+r94ZytUrWq4I6Zsua8wzazM8trfvQEmHzgR6t7osZsbTlI
 ec4YIWU41rlvpBZ72YSlPSl4rrQrO2v2wMO5x5dDAeXgo/x4vYvIUy5M
X-Gm-Gg: AZFdTZeBLXZJayrP+0DlXTbOL2WeT8CY+c0MCLcnCOm6oeYj4gk+kzaO3P1H+SZIfab
 cid1Baz3eJTuOTHwaX9dFpm/++2tyP05RTqiwwV2en9YB2UTj9MTsBnFfkvAAvt9t0W23W6klBL
 cj3mvdna+PbjzdrsBb6XfWL0+ABahWPR77MSisB2j3VqNcUvndKxsqy+SDbAeHqOOmP9U5bIWih
 LkqMZrH8mFgO6EME+WaRB8U41N0dEnCxktdQWCvA96hxGNNRAumWpQg4ncepTRigbK0THNZcc7q
 XMy0dYZJaKRzsjX/WLCLfYkIV+zfccJnbbjVU7ReskV1nGnxpBfwiQrg3sAcvUdiiiYwh7Ao5Yy
 nD0Yq9H2IOVTG7brGPnL3I46E9LAUuf+ql/eBXb8hj9+M/1H3lLYJ82TPBHeNmnnAhIH6mYgyaR
 3IcqVNovXMKTQws78JPQoucJqbxhrY9x+OfaAsi0bjc4jt3UkNv8PTwAWlv1eS72oEXKGjlYtXM
 d7O58qMVjDcT/jStqlsDN5YAqXxv5CEvhfmwVcMdGj1+4e5nBwxESVxPuako+on3HPPyHM/V5ep
 xpuiznj7+1lqYEWTJkdpBMwyLkskjZW69kFTQo4RZIele8iNhD0eNHRMf+I4hmzGGiYiIUT3j/y
 QhWBLD4ebuunB4RI=
X-Received: by 2002:a05:600c:c494:b0:4bd:9136:4190 with SMTP id
 5b1f17b1804b1-4bdcf8ab589mr298022435e9.11.1798461170263; 
 Mon, 28 Dec 2026 04:32:50 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([223.123.13.2])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2bab3baesm299542675e9.9.2026.12.28.04.32.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 04:32:49 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: Peter Maydell <peter.maydell@linaro.org>,
	qemu-arm@nongnu.org
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
 Eric Auger <eric.auger@redhat.com>, Marc Zyngier <maz@kernel.org>,
 Mohamed Mediouni <mohamed@unpredictable.fr>,
 Khushit Shah <khushit.shah@nutanix.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, qemu-devel@nongnu.org,
 kvm@vger.kernel.org
Subject: [PATCH v4 0/3] hw/arm/virt: Add a vhe option for nested virtualization
Date: Mon, 28 Dec 2026 17:32:40 +0500
Message-ID: <20261228123243.560011-1-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::334;
 envelope-from=haseebashraf091@gmail.com; helo=mail-wm1-x334.google.com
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

Hi,

KVM presents a VHE-only EL2 (HCR_EL2.E2H RES1) to a nested guest unless
KVM_ARM_VCPU_HAS_EL2_E2H0 is requested at vCPU initialization.  Guest
hypervisors which only support nVHE, such as Xen, cannot run in that
mode.  This series adds a tristate vhe option to the virt machine:

  -M virt,virtualization=on,vhe=off -accel kvm -cpu host

Why a dedicated option again
----------------------------

v2 and v3 followed Marc's suggestion and selected the mode through
SYSREG_ID_AA64MMFR1_EL1_VH from Eric's ID register framework.  v4 goes
back to a dedicated option.  This is because:

 - VH does not match what Eric's framework was planning to provide.
   For the host CPU it exposes only KVM-writable ID register fields,
   and VH is not one of them; it is selected at vCPU init.  It needed a
   hardcoded exception, and as Eric pointed out, this blurs the model
   of SYSREG properties being applied at the end of the init chain.
 - Eric's series [4] is not fully merged, so v2/v3 could not be applied
   to master on their own.  v4 is based on current master. This would
   officially make it possible to run Xen on KVM.
 - Other features chosen at vCPU init, such as SVE and pointer
   authentication, already have higher-level options, as Khushit noted.
 - It is a machine option, not a CPU property, because HVF needs the
   EL2 mode before QEMU parses -cpu (Mohamed's timing point).

The direction question on the v3 thread got no reply, so I am posting
the option-based version to move this forward.  If the framework later
supports fields selected at vCPU init, vhe can be mapped onto it.

Behaviour
---------

 - auto (default): unchanged behaviour, the CPU model and accelerator
   default.  It does not detect what the guest needs: with KVM, EL2 is
   VHE-only, so Xen needs an explicit vhe=off.
 - off: nVHE-only EL2.  TCG hides FEAT_VHE from the CPU model, KVM
   requests KVM_ARM_VCPU_HAS_EL2_E2H0 (needs KVM_CAP_ARM_EL2_E2H0).
 - on: requires FEAT_VHE; fails if the CPU model or accelerator does
   not provide it.
 - With HVF, the VH value reported by the host decides: off is accepted
   and on is rejected while HVF only provides nVHE.
 - on/off without virtualization=on is rejected.

With KVM, QEMU checks after vCPU init that the guest sees the requested
ID_AA64MMFR1_EL1.VH value.

Questions
---------

 - Marc objected to a separate property in v1.  Given the reasons above,
   is a dedicated option acceptable?
 - If so, is a machine option fine, or would you prefer a user-visible
   CPU property (-cpu ...,vhe=on|off|auto)?  The CPU side is already a
   separate internal "x-vhe" property, so either is easy to provide.

Changes since v3 [3]:

 - Dropped the dependency on Eric's framework and the
   SYSREG_ID_AA64MMFR1_EL1_VH exception; returned to a vhe option.
 - Made the option a tristate, default auto (Mohamed's v1 comment).
 - HVF: vhe=off is accepted and vhe=on is checked against the host ID
   registers, instead of the misleading "does not support disabling
   VHE" error from v1 (Mohamed).
 - Dropped the explicit ID register refresh (Khushit, Eric); QEMU now
   only checks the guest-visible VH after vCPU init.
 - vhe=on/off without virtualization=on is rejected instead of ignored.
 - Split into three patches: CPU and KVM support, virt option, tests.
 - Existing functional tests are unchanged; new vhe=off tests for TCG
   and KVM check that the guest hypervisor initializes in nVHE mode.

Testing
-------

AmpereOne A192-32X, host kernel 6.18.29-arm64, QEMU master 90f510207ed9:

 - Builds: TCG-only, KVM-only, TCG+KVM, aarch64-linux-user; each patch
   also builds TCG-only and KVM-only
 - All 37 qtest-aarch64 tests pass
 - test_kvm.py: KVM-only build 4 pass; TCG-only build 3 pass, 1 skip
   (the KVM test)
 - Guest boots:

     guest                       off          on         auto
     KVM Linux 6.12.67           nVHE         VHE        VHE
     KVM QNX Hypervisor 8.0      nVHE         VHE        VHE
     KVM Xen 4.23-unstable       dom0 login   no output  no output
     TCG Linux 6.12.67           nVHE         VHE        VHE
     TCG QNX Hypervisor 8.0      nVHE         VHE        VHE
     TCG Xen 4.23-unstable       dom0 login   dom0 login dom0 login

   All Linux and QNX boots reach login.  "no output" is no console
   output within 45s.
 - Rejected: vhe=on with TCG cortex-a72; vhe=off with TCG cortex-a15;
   vhe=on/off without virtualization=on (TCG, KVM)
 - TCG migration to and from a file completes with off, on and auto.
   KVM migration is already blocked by QEMU for nested virtualization.

Not tested: HVF.

[1] v1: https://lore.kernel.org/qemu-devel/20261121095636.289814-1-haseebashraf091@gmail.com/
[2] v2: https://lore.kernel.org/qemu-devel/20261121204601.741616-1-haseebashraf091@gmail.com/
[3] v3: https://lore.kernel.org/qemu-devel/20261126052741.90607-1-haseebashraf091@gmail.com/
[4] Eric's ID register series: https://patchew.org/QEMU/20261030131406.461599-1-eric.auger@redhat.com/

Thanks,
Haseeb

Haseeb Ashraf (3):
  target/arm: Let boards select a VHE or nVHE-only EL2
  hw/arm/virt: Add a vhe option
  tests/functional: Add nVHE-only EL2 tests for aarch64 virt

 docs/system/arm/virt.rst             | 21 +++++++++++++
 hw/arm/virt.c                        | 44 ++++++++++++++++++++++++++++
 include/hw/arm/virt.h                |  1 +
 target/arm/cpu.c                     | 41 ++++++++++++++++++++++++++
 target/arm/cpu.h                     |  5 ++++
 target/arm/kvm-stub.c                |  5 ++++
 target/arm/kvm.c                     | 32 ++++++++++++++++++++
 target/arm/kvm_arm.h                 | 13 ++++++++
 tests/functional/aarch64/test_kvm.py | 30 +++++++++++++++++--
 9 files changed, 190 insertions(+), 2 deletions(-)


base-commit: 90f510207ed9b3dbef2ac81bd89fcbe0e8b07093
-- 
2.47.3


