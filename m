Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A65B8606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 19:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VaIr8Cde;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wqtxe42P
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgRxM-0001WX-Ru; Wed, 23 Dec 2026 14:25:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgRx7-0001Ks-IM
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 14:24:53 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgRx5-0004Dm-Dv
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 14:24:45 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BNJLv3N158784
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 19:24:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Qw5RpB+TPQE8VtOzXsKG8ZECgu7UKMbhF6GKNNkqnzc=; b=VaIr8CdeRuK7GibI
 jD4cVxqTiwsFBRY7cLNEwFBYq2DXk2gtTztq94GYoxlpIGqg5c1QARW99RUxOKBl
 GDPUplFlKk8EGbs2g9ultAtBd4nxaLTOSz/sDtdXJdbVTgz9O1loPndYqW53ZcJV
 g7+IXxhiewVXNWt9zi3brhu9ElN1lfIWQoYe8mHc81zideJ10XtwUxR542lvP3Z3
 jscBK5aGeXqVkf7+j8SXYMkcfKDb4fqGT/g6nDQxJygGQXMAwCeY2IeRsPfB1lJc
 bMq6RPEPDmBzTumiB3UxNnZSZVLm91l6bb82rpE3qWz7EkjSf5TQUjtLfbjEuIdV
 EH/X3w==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr6c5u3n3-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 19:24:41 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-92179251e32so32571096d6.1
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 11:24:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798053881; x=1798658681; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Qw5RpB+TPQE8VtOzXsKG8ZECgu7UKMbhF6GKNNkqnzc=;
 b=Wqtxe42PdP5Mf0qs69QaiJFMrmj6Oa1mdevA0ghjT8OlWw1hgbBeFwPpSmwsyDS/BR
 hLaGCgi5YJrZ7Wp3ORXSTKHfK+tnSA5/PRsZoTixoi62kOS7tQmi1g2vx3NKz5sNB5e7
 n//761R87JnCKq53oqt49/Pj+rO1jnQpTL64VIgKGVaHSp9L0Nq7EvaWh4clgLSbHl83
 pftY/75mh13RBxS7wifqeCf/q/nv4ZkQ/vzMNbzPBy5fzXQRKxSE3R1s5i9htFWXoJcg
 c/Jb/DQEC3m4qpYhnx6GcaopkuiXg+9zy447V/rqKY94jppb/J1egOVVm8KtMUKjekPP
 wfiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798053881; x=1798658681;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Qw5RpB+TPQE8VtOzXsKG8ZECgu7UKMbhF6GKNNkqnzc=;
 b=hdzXlsVbUB/EzXM2LH4Qqx+kFtpnvtGCSt8SoLVdNiHMipobQbqUfd0IXdH9/bkn9R
 wm+BWmHflrz59LTFQfrABW8pInX/ALQtGGsclo66W6AIEkkVEleKd8R854/lbDHxfqaJ
 AMBsJSUINT7kqCk+IpBC0cFqHSHkXM5/WIG+anjlYoTDJWojVbyn9TZNcYYebkRWnXIf
 hmJJgridXOjfYAukQ1aJmMcGZwAnWRF+oWw/muj5z+g22Fb9+FFvhcWxJK5JxL9s4Kh8
 bTu+ORSMF3MLqmDxKMZgWqyU68NhEpwMiR2B0r6DMjgO77d1ds2X9h+iZGDjHRx8TtUE
 bVHA==
X-Forwarded-Encrypted: i=1;
 AL+hErEKSPEQcAme8SiTgxatCVCRUkWBCZ7EehDgmMHK5zdhd7EkF6/KUSNj+vI3zfjVkb+gCtD8LJSXVrqo@nongnu.org
X-Gm-Message-State: AB4q+uF4VTuSOSmM8nCfa1Os7uW7p04GZcgsy1luvv8nBIDPQKDxOfJY
 QODqHrGil6/H5RQp4MqTDFMoNPOY72xrL7hnPA/gK6oISgSN99j9iTR/WS/0k1ND8CzfUMCppct
 UnumLmGfgu1YgS3Tlef2OtILaEzLWE8p6O/eNnkhSAh3XFgbj8K8PUSp8pA==
X-Gm-Gg: AZFdTZdNVJoYThz9bdydn+0IZkfTz/7UsqYg0QvnYckdjl1frY9umSv4fND5cqHfMmW
 ZBkMouSx1u8BLvrChHrF6OhErfBSDWoWymRFMr4LxyMyLYzEhkCmM+VpgaA7lnDwsTuawE6MSC7
 trmQ3pxZkylSyLM5DIV7WEpPdIrOJuZpxkxFFazTxjKvuCnQzs8tv7IrGkcmEcbW1oC13eCr3m+
 q0At9sAtOqSGL6kh9swrnIIbgTXTFnbduLeG8KfXu2lfM/MQq2z7mlqJjhY/xQlTAzOazmfwKlo
 jYGfwYT2Adpr7P0dLul/qhQDaGXepTQ819/R3WF7SvR7slO1YBNi6REfhmWxKximqwVOSGGq0w/
 yZmOx+ifaQrLHf1PusIj8xaj24P4fgf0PFMDbHUioIaTp8f3c8YXnb+e1DlYZ8UJbpDKjH6WIgn
 GRPfYgeSdoiznd3XDulCeW
X-Received: by 2002:a05:6214:8309:10b0:924:97ff:b26c with SMTP id
 6a1803df08f44-9249fdedee9mr82994086d6.50.1798053880532; 
 Wed, 23 Dec 2026 11:24:40 -0800 (PST)
X-Received: by 2002:a05:6214:8309:10b0:924:97ff:b26c with SMTP id
 6a1803df08f44-9249fdedee9mr82993796d6.50.1798053880054; 
 Wed, 23 Dec 2026 11:24:40 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9248204e122sm99913706d6.20.2026.12.23.11.24.37
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 11:24:39 -0800 (PST)
Message-ID: <b19d0524-6d15-418d-a3a8-0ef5d52297fb@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:24:36 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v16 04/10] hw/riscv/virt: add opt-in RPMI base support
To: Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
References: <20261113075906.715870-1-subrahmanya.lingappa@oss.qualcomm.com>
 <20261113075906.715870-5-subrahmanya.lingappa@oss.qualcomm.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261113075906.715870-5-subrahmanya.lingappa@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA3NSBTYWx0ZWRfX3HNcMpSlTBmM
 gyetL2JrWJ8noPcz9XAQpoV7sHLsvGMk2QnSSb+OhjjjjEOSLFzsKQ4cJWok1h9Gd1EKi2RoKgM
 htE4aIdHR2M5CDr5IqoBdbLsy8z9zAUnZPGSeKFrkYhJVh5+YLupcmP3BPL5Ubn9tsfsoxhpZlA
 2OOeFtFKmBGApk4ULG2Qvc/hN0sQL+YqoHk5P5+n7xvb3UgLC8MeBjYhHrr5Y+cvg5Hle25pBeW
 IwYPUi3IHo4gc+xVUGGXPNbdOq2dXaF3jS7YHuZDDtdIYo7Psl0YhQivogbZaI1UUoR74jOj5TN
 yRar2baz+Fg7+ktbCgE2cTW2DopmjOM5ZA1iZekMdMdz+I9PnF5+vQOCKHsyYBkas1Q+Lsu/nC5
 YW3QQeRQ7tQuemhV4VJJHCNlI8WhJFDkOCni7nR7gNRGI2ai1XKwfT6Jpst+R47D6EhcV5c19Au
 VjuVmW270BMOVp2AN9g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA3NSBTYWx0ZWRfX7AXp+6y/M1I5
 gsNaxy012x5QMdcXN/veZsBHEUvWZ3a1gNgIURfh3VlB8AbBLi1pVOEhNjJUHZk6tKBWLyZGAmN
 iGFHr2SC5vxmxQOe1bHcfCaUzXwPfKs=
X-Proofpoint-GUID: 2ODNsmTYzjIjia0zvFRGsCu_14auPJUQ
X-Authority-Analysis: v=2.4 cv=RbYFmFtv c=1 sm=1 tr=0 ts=6b2c1ff9 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=QaC23mGSh3G_0Hz8NDYA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: 2ODNsmTYzjIjia0zvFRGsCu_14auPJUQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230075
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/13/2026 4:58 AM, Subrahmanya Lingappa wrote:
> Add the virt machine rpmi=on/off option and wire the initial RPMI
> Base transport into machine realization for firmware clients that use RPMI
> platform management.
> 
> The option remains disabled by default. Enabling it requires a
> librpmi-enabled TCG build; KVM and builds without librpmi reject the
> configuration. The RPMI mailbox node is emitted when enabled, while the
> legacy reset and poweroff nodes remain available until the later service
> patches select the RPMI reset path.
> 
> Size each A2P queue from one quarter of shared memory after
> reserving 8 KiB: 30 KiB per queue on virt.
> 
> Signed-off-by: Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   hw/riscv/Kconfig        |  1 +
>   hw/riscv/virt.c         | 90 +++++++++++++++++++++++++++++++++++++++++++++++++
>   include/hw/riscv/virt.h |  3 ++
>   3 files changed, 94 insertions(+)
> 
> diff --git a/hw/riscv/Kconfig b/hw/riscv/Kconfig
> index d89fdfcc86..28d108faf8 100644
> --- a/hw/riscv/Kconfig
> +++ b/hw/riscv/Kconfig
> @@ -49,6 +49,7 @@ config RISCV_VIRT
>       imply VIRTIO_VGA
>       imply TEST_DEVICES
>       imply TPM_TIS_SYSBUS
> +    imply RISCV_RPMI
>       select DEVICE_TREE
>       select RISCV_NUMA
>       select GOLDFISH_RTC
> diff --git a/hw/riscv/virt.c b/hw/riscv/virt.c
> index de1c92463a..8a2ed43029 100644
> --- a/hw/riscv/virt.c
> +++ b/hw/riscv/virt.c
> @@ -46,6 +46,8 @@
>   #include "hw/intc/riscv_aplic.h"
>   #include "hw/intc/sifive_plic.h"
>   #include "hw/misc/sifive_test.h"
> +#include "hw/misc/riscv_rpmi.h"
> +#include "hw/riscv/rpmi-fdt.h"
>   #include "hw/core/platform-bus.h"
>   #include "chardev/char.h"
>   #include "system/device_tree.h"
> @@ -107,6 +109,8 @@ static const MemMapEntry virt_memmap[] = {
>       /* UART1 supports page isolation from UART0 */
>       [VIRT_UART1] =        { 0x1000a000,         0x100 },
>       [VIRT_FW_CFG] =       { 0x10100000,          0x18 },
> +    [VIRT_RPMI_SHMEM] =   { 0x10200000,       0x20000 },
> +    [VIRT_RPMI_DOORBELL] = { 0x10230000,        0x1000 },
>       [VIRT_FLASH] =        { 0x20000000,     0x4000000 },
>       [VIRT_IMSIC_M] =      { 0x24000000, VIRT_IMSIC_MAX_SIZE },
>       [VIRT_IMSIC_S] =      { 0x28000000, VIRT_IMSIC_MAX_SIZE },
> @@ -115,6 +119,10 @@ static const MemMapEntry virt_memmap[] = {
>       [VIRT_DRAM] =         { 0x80000000,           0x0 },
>   };
>   
> +#define VIRT_RPMI_A2P_REQ_SIZE \
> +    ((virt_memmap[VIRT_RPMI_SHMEM].size - 0x2000) / 4)
> +#define VIRT_RPMI_P2A_REQ_SIZE 0
> +
>   /* PCIe high mmio is fixed for RV32 */
>   #define VIRT32_HIGH_PCIE_MMIO_BASE  0x300000000ULL
>   #define VIRT32_HIGH_PCIE_MMIO_SIZE  (4 * GiB)
> @@ -470,6 +478,35 @@ static void create_fdt_iommu(RISCVVirtState *s, uint16_t bdf)
>       s->pci_iommu_bdf = bdf;
>   }
>   
> +static RiscvRpmiConfig virt_rpmi_config(RISCVVirtState *s,
> +                                        const uint32_t *hart_ids,
> +                                        uint32_t hart_count)
> +{
> +    return (RiscvRpmiConfig) {
> +        .doorbell_base = s->memmap[VIRT_RPMI_DOORBELL].base,
> +        .shmem_base = s->memmap[VIRT_RPMI_SHMEM].base,
> +        .shmem_size = s->memmap[VIRT_RPMI_SHMEM].size,
> +        .a2p_req_size = VIRT_RPMI_A2P_REQ_SIZE,
> +        .p2a_req_size = VIRT_RPMI_P2A_REQ_SIZE,
> +        .platform_info = "QEMU RISC-V virt RPMI",
> +        .hart_ids = hart_ids,
> +        .hart_count = hart_count,
> +    };
> +}
> +
> +static void create_fdt_rpmi(RISCVVirtState *s, uint32_t *phandle)
> +{
> +    RiscvRpmiFdtMboxConfig cfg = {
> +        .shmem_base = s->memmap[VIRT_RPMI_SHMEM].base,
> +        .doorbell_base = s->memmap[VIRT_RPMI_DOORBELL].base,
> +        .a2p_req_size = VIRT_RPMI_A2P_REQ_SIZE,
> +        .p2a_req_size = VIRT_RPMI_P2A_REQ_SIZE,
> +        .doorbell_size = s->memmap[VIRT_RPMI_DOORBELL].size,
> +    };
> +
> +    riscv_rpmi_fdt_add_mbox(MACHINE(s)->fdt, &cfg, phandle, NULL);
> +}
> +
>   static void finalize_fdt(RISCVVirtState *s)
>   {
>       uint32_t phandle = 1, irq_mmio_phandle = 1, msi_pcie_phandle = 1;
> @@ -506,6 +543,9 @@ static void finalize_fdt(RISCVVirtState *s)
>                               s->memmap[VIRT_TEST].base,
>                               s->memmap[VIRT_TEST].size,
>                               FINISHER_RESET, FINISHER_PASS, true);
> +    if (s->have_rpmi) {
> +        create_fdt_rpmi(s, &phandle);
> +    }
>   
>       create_fdt_uarts(s, irq_mmio_phandle);
>   
> @@ -739,6 +779,18 @@ static void virt_machine_init(MachineState *machine)
>           exit(1);
>       }
>   
> +    if (s->have_rpmi) {
> +#ifndef CONFIG_LIBRPMI
> +        error_report("RISC-V RPMI support is not compiled in");
> +        exit(1);
> +#else
> +        if (kvm_enabled()) {
> +            error_report("RISC-V RPMI support is not available with KVM");
> +            exit(1);
> +        }
> +#endif
> +    }
> +
>       /* Initialize sockets */
>       mmio_irqchip = virtio_irqchip = pcie_irqchip = NULL;
>       for (i = 0; i < socket_count; i++) {
> @@ -897,6 +949,21 @@ static void virt_machine_init(MachineState *machine)
>       /* SiFive Test MMIO device */
>       sifive_test_create(s->memmap[VIRT_TEST].base);
>   
> +    if (s->have_rpmi) {
> +        MachineClass *mc = MACHINE_GET_CLASS(machine);
> +        const CPUArchIdList *possible_cpus = mc->possible_cpu_arch_ids(machine);
> +        g_autofree uint32_t *rpmi_hart_ids =
> +            g_new0(uint32_t, machine->smp.cpus);
> +        RiscvRpmiConfig rpmi_cfg;
> +
> +        for (i = 0; i < machine->smp.cpus; i++) {
> +            rpmi_hart_ids[i] = possible_cpus->cpus[i].arch_id;
> +        }
> +
> +        rpmi_cfg = virt_rpmi_config(s, rpmi_hart_ids, machine->smp.cpus);
> +        riscv_rpmi_create(&rpmi_cfg, &error_fatal);
> +    }
> +
>       /* VirtIO MMIO devices */
>       for (i = 0; i < VIRTIO_COUNT; i++) {
>           sysbus_create_simple("virtio-mmio",
> @@ -1050,6 +1117,20 @@ static void virt_set_aclint(Object *obj, bool value, Error **errp)
>       s->have_aclint = value;
>   }
>   
> +static bool virt_get_rpmi(Object *obj, Error **errp)
> +{
> +    RISCVVirtState *s = RISCV_VIRT_MACHINE(obj);
> +
> +    return s->have_rpmi;
> +}
> +
> +static void virt_set_rpmi(Object *obj, bool value, Error **errp)
> +{
> +    RISCVVirtState *s = RISCV_VIRT_MACHINE(obj);
> +
> +    s->have_rpmi = value;
> +}
> +
>   bool virt_is_iommu_sys_enabled(RISCVVirtState *s)
>   {
>       return s->iommu_sys == ON_OFF_AUTO_ON;
> @@ -1166,6 +1247,15 @@ static void virt_machine_class_init(ObjectClass *oc, const void *data)
>                                             "enable/disable emulating "
>                                             "ACLINT devices");
>   
> +
> +    object_class_property_add_bool(oc, "rpmi", virt_get_rpmi,
> +                                   virt_set_rpmi);
> +    object_class_property_set_description(oc, "rpmi",
> +                                          "Set on/off to enable/disable "
> +                                          "RISC-V RPMI devices; requires "
> +                                          "librpmi and is unavailable with "
> +                                          "KVM");
> +
>       object_class_property_add_str(oc, "aia", virt_get_aia,
>                                     virt_set_aia);
>       object_class_property_set_description(oc, "aia",
> diff --git a/include/hw/riscv/virt.h b/include/hw/riscv/virt.h
> index 6e4fbf4b64..c9fb118fc8 100644
> --- a/include/hw/riscv/virt.h
> +++ b/include/hw/riscv/virt.h
> @@ -55,6 +55,7 @@ struct RISCVVirtState {
>   
>       int fdt_size;
>       bool have_aclint;
> +    bool have_rpmi;
>       RISCVVirtAIAType aia_type;
>       int aia_guests;
>       char *oem_id;
> @@ -82,6 +83,8 @@ enum {
>       VIRT_VIRTIO,
>       VIRT_UART1,
>       VIRT_FW_CFG,
> +    VIRT_RPMI_SHMEM,
> +    VIRT_RPMI_DOORBELL,
>       VIRT_IMSIC_M,
>       VIRT_IMSIC_S,
>       VIRT_FLASH,


