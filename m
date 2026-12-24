Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B78606A68B
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 03:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zul8rRc3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgZF0-0004An-EG; Wed, 23 Dec 2026 22:11:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruslichenko.r@gmail.com>)
 id 1xgZEv-0004AN-9b
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 22:11:38 -0500
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ruslichenko.r@gmail.com>)
 id 1xgZEs-0004uz-Hy
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 22:11:37 -0500
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4efcbe2087dso1528196f8f.3
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 19:11:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798081891; x=1798686691; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=P2hIrWBqjLYVYc/WVAWBl/vHBYCC1dfAPKu36hgilbI=;
 b=Zul8rRc3I1xAz04Fuq6Wa8OM4QnjTB2er4dbJoc5JbWAGexCR6j9VLxvvK90NFI/Yb
 BvoYnNPTeNCfBWh/9jxUlFdbwgCpTE3BWIsFmRIwthczxWAHNsF15GPrvDzvd0m6//ec
 3+U7UdM317TSKfD9IOm4rRxnag3ygK6NR0tjKJ8ZJviMQIYDj2y4UtwS7FovsC3iT5/h
 UrCD0Aq5jNYkY69iE/1emkQcSUHrxazmyXmlRQDe0usgJ/CdRdhSgBbLSWhOlTAuEXYP
 QXhfLx3kMANo8fTTf//1WokDps5kXQKnjMIcSLJG/6kf+wCoyQp6kon9JAEZ7V4BRiIG
 2ZOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798081891; x=1798686691;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=P2hIrWBqjLYVYc/WVAWBl/vHBYCC1dfAPKu36hgilbI=;
 b=htCfxM4cmI1wQNeHHIDaon5fuT8EOh82VXGLIK0urKeNbmZf28s/b+GuLGRbRkBV5V
 HMdV9ekkevIm/H8qIJovufEX7EtL9I6tJSD9HD61yCXJYtBY1OS5svQhgl+XguhV1ss/
 FjloR1h/0rqZ0jRA/lEr8JuhcCKYNEl0N0Bv9+4EMpDZEjxfAg8iiheT7f3NysYXxqr4
 CTqwblojpxnbxJR5Dt6K1FqBOUm0rVTr5Uz2r4ER/4A0iJNllb6I1SeKI+aryzQ2KFn0
 CZzO4+Gvyz3fAh+LttQ0IhpiZMKAinbW77UhibtAVmL0iXuOz9S7ylNcVva2ZBpOQzL3
 ydZQ==
X-Gm-Message-State: AB4q+uFMcpR0/gmh0vvIvo3REK6MJBBWouIVd/4F0Eebj+64KxOEVMel
 +Hazy7PkqjQIY+OMefPTO89lDcTogBzKyyCK6/zdM+hg2elX0lAlzwrVuoSOqmVYAhyDKA==
X-Gm-Gg: AZFdTZdroUv/VSVemnELP0pZS7XnsRs4bs2X9XlHWJ0/MVjhcSqJ6uXNjLnC7WuEXfU
 +Zsume9D5huqcpdghtMC/QZMp3dtPGqI2zf2t3CKZ6dTifpKh/wWrdEoHbHVz6rWjejaE6UAk/S
 ge3Er5ftleOE1zZ+3NATnSvPLtCj2RcIhF1T4G7X5JhaDf3GGLUwbuqf/qtEpB1efBGtd1PmZWu
 bh9a/n6b34rqtSHSV7fWW4dPqKOUMul97gSLu0D2hY4dkcBhvM9di1x+oCmo1Mk2prec9kmDXXQ
 hRv5Fd58Jr9XJGeNSrraE7LTOcPGe9GfHF3vwYV5EwHk+xaTFKs8V+5eqbRmeDL0jSvxwvepy3J
 ROyT7q4xrYjxIK7jz7CnJ8Z11VkM+AFcc31RwpFGyKdz1nxGexz4Dng7GukxA99lpt6ENWVKkie
 9nu5nbVBn1k+YxPge+fIftfOi/cG1i86Fl6wM3bFT0kG9J0QVRx33cfG2ZzPEuKiKC2N1PIp00L
 lb5cEPqDVDfqU1oQ3F3xqI5JDN5ykURQJMmEfg08vGx/t4f9koW85uIYJ7YGoy+ZxGGX3HY9fAc
 oeONWyO0TJi7k3htsW/3jK918uc7r/3ZJcwpRyRkIyxC7oOrL/Lfn8A+GW6iDI09DpTGeRGdQuF
 +2bOVNSIhs6oJjqNET1sW
X-Received: by 2002:a05:6000:41c4:b0:4a8:2fb7:e610 with SMTP id
 ffacd0b85a97d-4effb77152bmr14136898f8f.2.1798081890804; 
 Wed, 23 Dec 2026 19:11:30 -0800 (PST)
Received: from thinkpad-t470s.. (93-138-233-189.adsl.net.t-com.hr.
 [93.138.233.189]) by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4ef02241455sm34503511f8f.23.2026.12.23.19.11.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 19:11:29 -0800 (PST)
From: Ruslan Ruslichenko <ruslichenko.r@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, artem_mygaiev@epam.com, volodymyr_babchuk@epam.com,
 alex.bennee@linaro.org, peter.maydell@linaro.org,
 francisco.iglesias@amd.com, edgar.iglesias@gmail.com, berrange@redhat.com,
 eugene@nuvacore.ai, Ruslan_Ruslichenko@epam.com,
 takahiro.nakata.wr@renesas.com, itai.handler@gmail.com,
 philmd@oss.qualcomm.com, mburton@qti.qualcomm.com,
 clement.mathieu--drif@bull.com, pbonzini@redhat.com
Subject: [PATCH v3 00/15] hw/core: Introduce Remote Port Co-simulation Protocol
Date: Thu, 24 Dec 2026 04:11:05 +0100
Message-ID: <20261224031120.1124583-1-ruslichenko.r@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42a;
 envelope-from=ruslichenko.r@gmail.com; helo=mail-wr1-x42a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ruslan Ruslichenko <Ruslan_Ruslichenko@epam.com>

This patch series introduces the Remote Port (RP) subsystem, a framework designed to connect
QEMU with external simulation environments (such as SystemC models or RTL simulators).

The v3 patch series is simplified and reduced to core functionality and can now be tested on
its own. Thus propose to continue the review and discussion on support for remote simulators in QEMU.

Updates in v3:

- Dropped ATS requests, stream device support and FDT patches from series
- Added experimental support for ARM virt board to instantiate RP memory master and gpio devices dynamically
- Fixed issues found by Itai and Philippe on v2:
  https://lists.nongnu.org/archive/html/qemu-devel/2026-09/msg04688.html
- Other minor cleanups and fixes

Updates in v2:

- Removed global 'machine-path' and 'sync-quantum' cmdline options
- Added EventNotifier for communication between IO and CPU threads, instead of pipes and sockets
- Made chrdev_id mandatory and simplified chardev configuration
- MemoryTransaction .access handler dropped and reworked RPMemoryTransaction to use existing .read/write_with_attrs
- Reduced coupling with HW Device Tree by making rp devices register themselves within rp core using rp-chan property
- Dropped debug macros and added tracepoints instead
- Added reference to sample project using QEMU with SystemC
- Addressed review comments from v1 patch series:
  https://lists.gnu.org/archive/html/qemu-devel/2026-02/msg01760.html

Origin:
The Remote Port protocol was originally developed by Edgar E. Iglesias.
The original source code is available in the QEMU repository at AMD: https://github.com/Xilinx/qemu.

Integration with SystemC Ecosystem

To connect the simulation side, the open-source libsystemctlm-soc library [1] is used.
It acts as a bridge, translating Remote Port protocol packets into standard SystemC/TLM-2.0 transactions [2].
This allows users to attach existing TLM-2.0 compliant models to QEMU.

Validation:

The complete setup with Remote Port and arm-generic-fdt machine [3] can be
tested on sample project: https://github.com/renesas/SysC_Island_MIT.

The project is based on QEMU v11.1.0 stable version and demonstrates
QEMU/Remote Port and SystemC emulated PL011 UART module.

Alternatively this patch series on its own can be tested with ARM virt machine and sample project.

First build project with:

BUILD_QEMU=0 ./build_env.sh

Then add following commands and drop existing QEMU command at start_qemu.sh:

<path_to_qemu>/qemu-system-aarch64 -M virt,dumpdtb=<path_to_dtb>/virt.dtb -cpu cortex-a53 -smp 4 -m 2G
fdtput -t x <path_to_dtb>/virt.dtb /pl011@9000000 reg 0 0xc000000 0 0x1000
fdtput -t x <path_to_dtb>/virt.dtb /pl011@9000000 interrupts 0 0x70 4

<path_to_qemu>/qemu-system-aarch64 -M virt -cpu cortex-a53 -smp 4 -m 2G \
    -display none -serial none -monitor stdio \
    -dtb <path_to_dtb>/virt.dtb -kernel <path_to_kernel> \
    -append "earlycon=pl011,0x0C000000 console=ttyAMA0,115200 root=/dev/vda rw rootwait" \
    -drive if=none,id=rootfs,format=raw,file=<path_to_rootfs> \
    -device virtio-blk-device,drive=rootfs \
    -chardev socket,id=pl-rp,path=/tmp/qemu-rport-$USER/virt/qemu-rport-_cosim@0 \
    -device remote-port,id=rp0,chrdev-id=pl-rp,sync=on,sync-quantum=100000 \
    -device remote-port-memory-master,rp-adaptor0=rp0,rp-chan0=0,map-num=1,map-offset=0x3c000000,map-size=0x1000 \
    -device remote-port-gpio,rp-adaptor0=rp0,rp-chan0=2,num-gpios=1

Links:
[1] libsystemctlm library: https://github.com/Xilinx/libsystemctlm-soc

[2] SystemC TLM description: https://systemc.org/overview/systemc-tlm/

[3] FDT-driven machine patch series: https://lists.nongnu.org/archive/html/qemu-devel/2026-04/msg00415.html

base-commit: 096b0687e608d8b29fb16768af27c46bb4a44da1

Ruslan Ruslichenko (15):
  hw/core: Add Remote Port protocol packet definition
  hw/core: Add Remote Port header helpers
  hw/core: Add Remote Port session state and hello protocol
  hw/core: Implement Remote Port bus access helpers
  hw/core: Implement Remote Port irq and sync helpers
  hw/core: Add Remote Port object skeleton
  hw/core: Add Remote Port protocol thread and handshake
  hw/core: Implement Remote Port response handling
  hw/core: Implement Remote Port time synchronization
  hw/core: Add Remote Port Memory Master object skeleton
  hw/core: Implement Remote Port Memory Master bus transactions
  hw/core: Add Remote Port memory slave device
  hw/core: Add Remote Port GPIO/Interrupt bridge
  hw/core: Add Remote Port files to build
  hw/arm/virt: add support of dynamic remote port devices

 hw/arm/Kconfig                              |   1 +
 hw/arm/virt.c                               |   4 +
 hw/core/Kconfig                             |   4 +
 hw/core/meson.build                         |   8 +
 hw/core/remote-port-gpio.c                  | 196 +++++
 hw/core/remote-port-memory-master.c         | 304 ++++++++
 hw/core/remote-port-memory-slave.c          | 225 ++++++
 hw/core/remote-port-proto.c                 | 420 +++++++++++
 hw/core/remote-port.c                       | 792 ++++++++++++++++++++
 hw/core/sysbus-fdt.c                        |   4 +
 hw/core/trace-events                        |  18 +
 include/hw/core/remote-port-gpio.h          |  34 +
 include/hw/core/remote-port-memory-master.h |  73 ++
 include/hw/core/remote-port-memory-slave.h  |  35 +
 include/hw/core/remote-port-proto.h         | 501 +++++++++++++
 include/hw/core/remote-port.h               | 164 ++++
 16 files changed, 2783 insertions(+)
 create mode 100644 hw/core/remote-port-gpio.c
 create mode 100644 hw/core/remote-port-memory-master.c
 create mode 100644 hw/core/remote-port-memory-slave.c
 create mode 100644 hw/core/remote-port-proto.c
 create mode 100644 hw/core/remote-port.c
 create mode 100644 include/hw/core/remote-port-gpio.h
 create mode 100644 include/hw/core/remote-port-memory-master.h
 create mode 100644 include/hw/core/remote-port-memory-slave.h
 create mode 100644 include/hw/core/remote-port-proto.h
 create mode 100644 include/hw/core/remote-port.h

-- 
2.43.0


