Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 705AA606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=tIV3kLSW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfz7O-00045r-Nr; Tue, 22 Dec 2026 07:37:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xfz7N-00044a-0n; Tue, 22 Dec 2026 07:37:25 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xfz7K-0002xE-6s; Tue, 22 Dec 2026 07:37:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797943039; bh=AXxRiJNXLn1weipVFzJhf9Ium4+0w+EyOCExElWxoA0=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=tIV3kLSWqytXLl6zPJpsRYHNb9JTiBHgNy0KVwkU2i7vq0EX2Bxneh9kcsk2HDEJc
 xgzm0nSfryWiY01hZrPY1K1nAqT7w/qV0zx365wAFUAcy7xgmoMHFPzne3EcLYRU+S
 RoMfRTq3VcO6IPu/wN7XgyWm/4WBkBtJPwXSubNMNVOEsSLI2jvc4pkng/RAnaT55S
 pK96UuONLStBKFivbOFWExgwAIRRHFYMKNR3m0m/IssBE/WTBnafhYpXUUAlRhPmR4
 /Vtt4jH9RBX8A3UXKxFuX5boOFgp9LOx04DtIDCTLjWw+8sJOOn+IUHCIaG+EngbLY
 5xrzSHpN6bSUA==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 67AFA1F2625;
 Tue, 22 Dec 2026 15:37:19 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 592D347E430;
 Tue, 22 Dec 2026 15:37:19 +0300 (MSK)
Message-ID: <b4848d71-6d42-4a98-a6ec-f8503899ff85@tls.msk.ru>
Date: Tue, 22 Dec 2026 15:37:19 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 00/91] riscv-to-apply queue
To: alistair23@gmail.com, qemu-devel@nongnu.org
Cc: Alistair Francis <alistair.francis@wdc.com>,
 QEMU Stable <qemu-stable@nongnu.org>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=212.248.84.144; envelope-from=mjt@tls.msk.ru;
 helo=isrv.corpit.ru
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 03:49, alistair23@gmail.com wrote:

> RISC-V PR for 12
> 
> * Honor MSI vector masksin IOMMU
> * Use improve performance of vsetivli exits
> * Handle SBI console backend failures
> * Fix Xilinx AXI DMA and Ethernet
> * Add SBI STA register sync and migration support
> * Describe only the PLIC contexts that exist
> * Add in-kernel irqchips save and restore function support
> * Boot the K230 from qemu-machine-images
> * Translate MSI addresses through the IOMMU
> * Save ELP in MPELP for NMIE=0 exceptions
> * Apply pointer masking to SSPUSH/SSPOPCHK
> * Report WRS.NTO opcode in tval on illegal instruction
> * AIA mode is an uint32_t
> * riscv-server-ref refinements
> * Make mstatush.MPELP writable
> * Change mstatus bits to read-only based on modes
> * Fix hideleg write masks
> * Raise access fault for Zicbom MMIO-like accesses
> * Fix msicfgaddrH in split mode
> * Keep cycle overflow deadlines in virtual nanoseconds
> * A large collection of Gitlab issue fixes
> * Add the RCPU to Tenstorrent Atlantis
> * Limit SBI DBCN transfers to 4 KiB
> * Only save vmstate_debug when TCG is enabled
> * Preserve interrupt-pending state under qtest
> * Add SiFive S7-AD CPU model
> * Add K230 DWC SSI Standard PIO support
> * Reject shadow-stack accesses in Bare mode
> * Improve performance of vsetvli
> * Generate access fault if sc comparison fails
> * Fix WPRI handling in mhpmevent CSRs
> * Fix exception handling for SIREG2-SIREG6 accesses

 From this large patch set, with a lot of fixes all over, only

  88/91 target/riscv: Generate access fault if sc comparison fails

is Cc'ed to qemu-stable.  Are the other fixes not worh picking up,
or not needed, for the stable qemu series (10.0.x, 11.1.x, 11.2.x)?

Thanks,

/mjt

> ----------------------------------------------------------------
> Alistair Francis (2):
>        target/riscv: Generate access fault if sc comparison fails
>        tests/tcg/riscv64: Add a sc.w and lr.w test case
> 
> BillXiang (1):
>        hw/intc/aplic: Fix msicfgaddrH in split mode
> 
> Chao Liu (2):
>        tests/functional/riscv64: boot K230 from qemu-machine-images
>        docs/system/riscv: simplify the K230 U-Boot boot flow
> 
> Christian S. Lima (2):
>        target/riscv: change mstatus bits for read-only if S or U unsupported
>        target/riscv: make mstatus.SPELP read-only when S-mode is not present
> 
> Daniel Henrique Barboza (35):
>        hw/riscv: allow machines to set 'hpm-counters' for riscv-iommu-sys
>        hw/riscv: make UART FDT helper consider baud rate
>        hw/riscv/server_platform_ref: fix UART baud rate
>        hw/riscv/virt.c: fix base baud in serial_mm_init()
>        MAINTAINERS: add contact for the RISC-V server-ref machine
>        target/riscv: make mstatush.MPELP writable
>        target/riscv: fix hideleg write masks
>        target/riscv: make pmpcfg R=0|W=1 bit combo reserved
>        target/riscv/tcg/op_helper: avoid env_archcpu() to access cbom_blocksize
>        target/riscv: do not write SXL < UXL
>        target/riscv: avoid amocas.* x0 clobbering
>        target/riscv/tcg/csr: filter bits when r/w HVIP(H)
>        target/riscv: fix hedeleg writable mask
>        target/riscv: clear hgatp bits from write mask
>        target/riscv: allow hvip.VSTIP writes when (m|h)envcfg.STCE is set
>        target/riscv: allow zicbo insns to run without RVS
>        target/riscv: filter out reserved (m|h)envcfg.CBIE value
>        target/riscv: sanitize mnstatus.MNPP field
>        target/riscv: do not write RVG in misa CSR
>        target/riscv: do not clear mstatush after mstatus write
>        target/riscv: clear mstatus.MIE if mstatush.MDT is set
>        target/riscv/tcg/pmp.c: remove no-op in mseccfg_csr_write()
>        target/riscv/tcg: refactor mseccfg_csr_write()
>        target/riscv/tcg/csr.c: add mseccfgh CSR
>        target/riscv/csr.c: make htinst writable
>        target/riscv: do not write hstatus WPRI bits
>        target/riscv/pmp.c: move pmpaddr read masking to pmpaddr_csr_read()
>        target/riscv/tcg/pmp.c: mask WARL zero bits in pmpaddr_csr_write()
>        target/riscv: remove fault_pte_addr from get_physical_address()
>        target/riscv: check excp_cause before using env->guest_phys_fault_addr
>        target/riscv/tcg/cpu_helper.c: set write_gva for EXCP_BREAKPOINT
>        target/riscv/tcg: use 'write_gva' to write mstatus.GVA
>        target/riscv/tcg: do not change hstatus/htinval/htinst in VS-mode traps
>        target/riscv/tcg: check HENVCFG_(ADUE|PBMTE) for HLV and friends
>        target/riscv: accept zfh and zvfh for fli.h
> 
> Dmitry Kokorev (2):
>        target/riscv: fix WPRI handling in mhpmevent CSRs
>        target/riscv: fix exception handling for SIREG2-SIREG6 accesses
> 
> Gary Zancanelli (1):
>        target/riscv: Add SiFive S7-AD CPU model
> 
> Heinrich Schuchardt (1):
>        target/riscv/kvm: aia mode is an uint32_t
> 
> Jay Chang (6):
>        hw/dma/xilinx_axidma: Support 64-bit descriptor addressing in stream processing
>        hw/dma/xilinx_axidma: Add 64-bit MMIO access support
>        hw/dma/xilinx_axidma: Fix DMASR register handling
>        hw/dma/xilinx_axidma: Reset both channels on DMACR_RESET
>        hw/dma/xilinx_axidma: Don't start transfer on TAILDESC write when halted
>        hw/net/xilinx_axienet: Fix packet double-buffering issue
> 
> Kangjie Huang (3):
>        hw/ssi: Add Synopsys DWC SSI standard PIO controller
>        hw/riscv/k230: Instantiate DWC SSI controllers and route IRQs to PLIC
>        hw/riscv/k230: Attach a standard SPI NOR flash
> 
> Philippe Mathieu-Daudé (1):
>        target/riscv: Keep cycle overflow deadlines in virtual nanoseconds
> 
> Portia Stephens (8):
>        hw/riscv/atlantis: Update fdt functions to take generic parameters
>        hw/riscv/atlantis: Move Ascalon into cluster struct
>        hw/riscv/atlantis: Store Ascalon memory in cluster struct
>        hw/riscv/atlantis: Create CPU cluster for Atlantis cpus
>        target/riscv: Add Tenstorrent Real-time CPU
>        hw/riscv/atlantis: Add the RCPU to the Atlantis SoC
>        tests/functional/riscv64: Add RCPU to tt-atlantis tests
>        docs/atlantis: Update Atlantis documentation to include the RCPU
> 
> Ralf Ramsauer (4):
>        target/riscv: add riscv_cpu_has_supervisor_mode()
>        hw/riscv/virt: only describe PLIC contexts that exist
>        hw/riscv/sifive_u: derive PLIC contexts from the harts
>        hw/riscv: share the PLIC interrupt cells between boards
> 
> Rishab Pradeep (2):
>        target/riscv: Factor out pointer-masking address adjustment
>        target/riscv: Apply pointer masking to SSPUSH/SSPOPCHK addresses
> 
> Tan Chi (1):
>        target/riscv/kvm: Translate MSI addresses through the IOMMU
> 
> WX Chen (2):
>        target/riscv: Use gen_goto_tb() for vsetivli exits
>        target/riscv: use gen_goto_tb for vsetvli
> 
> Wang Yechao (6):
>        target/riscv/kvm: Detect SBI STA extension support
>        target/riscv/kvm: Sync SBI STA shmem registers with KVM
>        target/riscv: Add SBI STA state to vmstate
>        target/riscv: Fix incorrect MMU_USER_IDX value
>        include/qemu/bitops: Move BITS_TO_U64S to bitops.h
>        target/riscv: Only save vmstate_debug when TCG is enabled
> 
> Xuemei Liu (3):
>        target/riscv/kvm: create kvm_riscv_aia_access_reg
>        hw/intc/riscv_aplic: Add in-kernel aplic save and restore function
>        hw/intc/imsic: Add in-kernel imsic save and restore function
> 
> Zephyr Li (6):
>        hw/riscv/iommu-sys: honor MSI vector masks
>        target/riscv/kvm: Handle SBI console backend failures
>        target/riscv: save ELP in MPELP for NMIE=0 exceptions
>        target/riscv: report WRS.NTO opcode in tval on illegal instruction
>        target/riscv/kvm: Limit SBI DBCN transfers to 4 KiB
>        target/riscv: Reject shadow-stack accesses in Bare mode
> 
> ZhengXiang Qin (1):
>        target/riscv: raise access fault for Zicbom MMIO-like accesses
> 
> Zixin Wang (2):
>        target/riscv: preserve interrupt-pending state under qtest
>        tests/qtest: add a RISC-V mip regression test

