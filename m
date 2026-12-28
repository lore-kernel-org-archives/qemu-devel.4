Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B74606A682
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 14:11:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fGVI4zOf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fk/3ZNYj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiBRO-0001QN-Pm; Mon, 28 Dec 2026 09:11:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xiBQy-0001Os-HU
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 09:10:46 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xiBQu-0007SB-9Q
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 09:10:44 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BSBrGqx1911743
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 14:10:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 0QQKNN/4bHhpa8XLSMDdTkaz5JOfQ8HtKz3IwJ1HUbY=; b=fGVI4zOfkDKNV45g
 4dLxccpsna8KwCXUF7TEka5oPHPKspfovl/xG/LYtH/RrMzVPn0ciolduBWDMIvE
 AH+hVCpe8V0F3U3WJ/K3ipg4IdSFZAvfEBRrlR6P2FV04D4+WTksnnkMje1eUccy
 m0DoF6oG3ZU4HaIMValwAi9JhMMtYj91yGqsjLjup1yniSOWqNYGAJQ8nJiZc2Bd
 gpKwQT+uip6Y5PXslCn37eL4VPPA6pv3LUXeMiLheEQbV/mUz/NHoL3/LGGqR24v
 0t2HXOcBGrwENFue36U4nHW0NaLSdFDDUldQZJVfOvCatKh9NQWZ2xtxgDDf3Cg3
 Kb2I2w==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com
 [209.85.128.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6bfncf9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 14:10:34 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id
 00721157ae682-8b97e577ec9so5592367b3.1
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 06:10:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798467034; x=1799071834; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=0QQKNN/4bHhpa8XLSMDdTkaz5JOfQ8HtKz3IwJ1HUbY=;
 b=fk/3ZNYjF7HCvAl/HcYxv1U2mLPZvstmo0KgIrlY/AItU+sq2gZbaId9RkkAb1Ws/s
 mlFtO8sveW4q7SX7Hl+tS/nExzcI5XdCzpYrYL6Giug48bsIP86ljQTja4pf+I+vS7R+
 b+Q/hru8pagGffOWn2vreD2tHeZT9LmjptnkmTdbU3rxhEY1kcBYXHV4nOa9I5zSkALh
 JCzPEx7IU5MLG94viR0D5UlGYvJDWM8OXfMy2g0m7y+E3wyZCK6FVfBTRdqNFyu4/UhV
 dT8Q5cJjLOMllkf6zJsqbQpD5sY+nPsBRLCR6hppm/Cf9mc1qsWCdq7Q27MA0ZH73IJy
 FRjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798467034; x=1799071834;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0QQKNN/4bHhpa8XLSMDdTkaz5JOfQ8HtKz3IwJ1HUbY=;
 b=xhI43ekDY3aPrnvu7X+bhKYeqtdfdhxys8oYt8J/x2yGp7CV2Xg/bBQOKmTSWiVAGF
 kaBm2nFPCbHc9vC3V9SltLGto6uX+aSUeFykPp44Kj12q3ieKzSCdFpI1cPxtaiyUA3J
 lSEgA3gOWMpnmqCeKdJkCxF++uApPMzH8TuFSZxoKtxoQUkqi1MyRJ2zNCDr/dD3Siap
 ZcCyKmOMcF/8AXW2Kc1VpuwX+OILHYKtjLIth9O0Mi7x7koVvSZn7zI7/rR3cItedv0v
 tGT/VTPGSe+jv9lJFsLrFJvmg/4CI0vDMnuD7DNZYeRhO6xvER1L4X51VqhXjRrWhQ7l
 0waw==
X-Forwarded-Encrypted: i=1;
 AL+hErFISiZ55IOeAbo3lHXUXw/fdfFw19pPiBep56V/4sV9Qh2PDNEi8s+74Txr/iipUtesnk5RQziCghAS@nongnu.org
X-Gm-Message-State: AB4q+uH2YGks1DiBjA1jSiYO8oRz6Na5lB7BBUdX1/b8e4Yl/3ZOFK9F
 xJLnAIp0vPKXGP0co7alnZOOieNIHdgA8rxM4qNPrZjHDGEjQLz0oqwLA+wp48eiMKqc5u1uPEc
 ipwxteQ0E/xzH2sAy6YICdPphdfdY3HOWyxCYRGkAbO3RwtehYTIyXLwyHg==
X-Gm-Gg: AZFdTZcxBNj02HEYl+xokv82yEFmyy8Eszs2uGjkhiAV1yf9NG7LGlCFVC4SZbaSRRT
 /nfOCltk0LfVdU8Q3DbGxFKdQTfvuRYfQ5vIPfD0unqo+oYkZu36nvw1lKyfuGzWiPIR9Mwllvl
 uVE1MbWMtFZvwuF+u0b5zWU5m/q2LLODJkOCCipQdcEBJAIWevrnsNC8RpUyLlalVRpVRMfuAbK
 uQgqzldOkQN1XmfvvRahkl6IjyfSdEUsMgQs1nAzwTJ+O+eTRf+7UKlx9vQgNmQjehs2dpn/Sfx
 qEDuCJUH6wMSw/dZCTKKlpFZyYJ73y03JCWJ+j1pII6+iH43vJOvyQ5lQ5vNZqzdxFDyC1/LXWF
 6KcSVv1feupgZG0VL4G3UANzSVm5fPsG+I+vDvuds0svkyPr5oQoav+jnJyHqemHKjGcUlJiMXP
 kXiwqjRBr6GKxhIgzdhNAa
X-Received: by 2002:a05:690c:f13:b0:8b9:4f81:e273 with SMTP id
 00721157ae682-8b94f81e993mr22667137b3.12.1798467033478; 
 Mon, 28 Dec 2026 06:10:33 -0800 (PST)
X-Received: by 2002:a05:690c:f13:b0:8b9:4f81:e273 with SMTP id
 00721157ae682-8b94f81e993mr22666987b3.12.1798467032782; 
 Mon, 28 Dec 2026 06:10:32 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b90024d6besm103737577b3.28.2026.12.28.06.10.30
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 28 Dec 2026 06:10:32 -0800 (PST)
Message-ID: <9a46cfb1-6c36-40d7-9440-41dfacce73e9@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:10:28 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] hw/riscv: riscv-iommu-sys: make wired interrupt count
 configurable
To: Zixin Wang <w1355457260@gmail.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Chao Liu <chao.liu@processmission.com>
References: <20261228102045.34835-1-w1355457260@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261228102045.34835-1-w1355457260@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1NSBTYWx0ZWRfXzaqtQ3PDMi4C
 HqjEQ/lQi+KovZP76HDgXs8EbWEcH5RqWQbRIDIC3aziMkVsIpj/JU1BmtKTTjM9mCl7RPMT+JP
 WOyBH6Zijx9y5V45ezErEEXKhu2fmW4TajXLttl7JIrgPC4UTrjHjKs5O9KYijxqrZ10sMHZNDC
 VphsPFpYwfhdqAT94bFJMYRTE21IcqcKIubq/+31j+DY6ItpgWzEALqX+NwXdRun4ZlgpFrDCSR
 4f7LerLZh3kVqDioaP0aftbz/lW+aEAKSNFdEkW6Xsk71H881Ry68UDiujZQABbMpryXUAssXAg
 txYxctX1rSflbAxyxm5KV8phHXusPTnBxnJUL8XZiZt2S8FLTlpaXwY7mUj2x+iEZGQHjVEeByT
 M/xAfKOQiUOetVsmfL0OJ3KIYvyZcOq8sKAhlPtHtGZftP+u2NqzFUn0FCU3EuT/6PzB1xymoV+
 m33LynDBpQ/XtAjpsEA==
X-Authority-Analysis: v=2.4 cv=YYUodARf c=1 sm=1 tr=0 ts=6b326dda cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=t9496tuAAAAA:8 a=V1jnuoLLAAAA:20 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=GWB9ulVs7hiY9CZyhgEA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22 a=4wQ91nGE5lQcD7eh5OX0:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-GUID: l79ru_3rmMGwF5H6Gk22WshavMgBVXEe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1NSBTYWx0ZWRfX5Ea1pcyB3iJR
 obn2HCDErdt20M8FPgfwJUy/2a9QWNos/MThkieRKsE2OLD67GQqPocZE8wyUa+iUYI0+aITmCR
 Oawxgefeq7fR0+KmaJAKeptjWYJ8hVE=
X-Proofpoint-ORIG-GUID: l79ru_3rmMGwF5H6Gk22WshavMgBVXEe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 adultscore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280055
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/28/2026 7:20 AM, Zixin Wang wrote:
> The RISC-V IOMMU system platform device always exposes four wired
> interrupts (RISCV_IOMMU_INTR_COUNT) and advertises four available
> vectors through ICVEC (0x3333).  A platform IOMMU with a different
> number of wired interrupts cannot be modelled with the wrapper: the
> SpacemiT K3 T100 IOMMU, for example, has a single wired interrupt, so a
> fixed count of four would claim unused APLIC sources and report four
> available vectors to software.
> 
> Add an "irq-count" property to the system platform device, defaulting
> to RISCV_IOMMU_INTR_COUNT, and an "icvec-avail-vectors" property to the
> RISC-V IOMMU device, defaulting to 0x3333, so existing users (virt,
> server_platform_ref) are unchanged.  Validate both values and that
> icvec-avail-vectors does not allow vectors beyond the configured
> irq-count, create/connect only the requested number of wired IRQs, and
> propagate qdev_realize() failure instead of continuing with a partially
> realized IOMMU.
> 
> Link: https://lore.kernel.org/qemu-devel/20261221-spacemit_k3-v3-0-aa515cbd887b@oss.tenstorrent.com/
> Signed-off-by: Zixin Wang <w1355457260@gmail.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

> Changes in v2:
> - Add an "icvec-avail-vectors" property (default 0x3333) to the
>    RISC-V IOMMU device instead of deriving the mask from irq-count, as
>    suggested by Daniel Henrique Barboza, and validate it.
> - Validate that icvec-avail-vectors does not select vectors beyond
>    irq-count, and document both properties.
> 
>   docs/specs/riscv-iommu.rst |  8 ++++++++
>   hw/riscv/riscv-iommu-sys.c | 30 ++++++++++++++++++++++++------
>   hw/riscv/riscv-iommu.c     | 13 +++++++++++++
>   3 files changed, 45 insertions(+), 6 deletions(-)
> 
> diff --git a/docs/specs/riscv-iommu.rst b/docs/specs/riscv-iommu.rst
> index 571a6a6cc9..0136df58fd 100644
> --- a/docs/specs/riscv-iommu.rst
> +++ b/docs/specs/riscv-iommu.rst
> @@ -74,6 +74,9 @@ Several options are available to control the capabilities of the device, namely:
>   - "g-stage": enable g-stage support
>   - "hpm-counters": number of hardware performance counters available. Maximum value is 31.
>     Default value is 31. Use 0 (zero) to disable HPM support
> +- "icvec-avail-vectors": highest selectable interrupt vector number for each
> +  interrupt cause, encoded as four 4-bit fields (CIV, FIV, PMIV and PIV).
> +  Each field must be between 0 and 3. Default value is 0x3333
>   - "vendor-id"/"device-id": pci device ID. Defaults to 1b36:0014 (Redhat)
>   
>   riscv-iommu-sys device
> @@ -99,6 +102,11 @@ riscv-iommu options:
>   - "off": on (DMA disabled)
>   - "s-stage": enabled
>   - "g-stage": enabled
> +- "irq-count": number of wired interrupts exposed by the device. Must be
> +  between 1 and 4. Default value is 4
> +- "icvec-avail-vectors": highest selectable interrupt vector number for each
> +  interrupt cause; each 4-bit field must be less than "irq-count". Default
> +  value is 0x3333
>   
>   .. _iommu1.0.0: https://github.com/riscv-non-isa/riscv-iommu/releases/download/v1.0.0/riscv-iommu.pdf
>   
> diff --git a/hw/riscv/riscv-iommu-sys.c b/hw/riscv/riscv-iommu-sys.c
> index cc1c2b8cae..90ff77f419 100644
> --- a/hw/riscv/riscv-iommu-sys.c
> +++ b/hw/riscv/riscv-iommu-sys.c
> @@ -31,8 +31,6 @@
>   
>   #include "riscv-iommu.h"
>   
> -#define RISCV_IOMMU_SYSDEV_ICVEC_VECTORS 0x3333
> -
>   #define RISCV_IOMMU_PCI_MSIX_VECTORS 5
>   
>   /* RISC-V IOMMU System Platform Device Emulation */
> @@ -41,6 +39,7 @@ struct RISCVIOMMUStateSys {
>       SysBusDevice     parent;
>       uint64_t         addr;
>       uint32_t         base_irq;
> +    uint32_t         irq_count;
>       DeviceState      *irqchip;
>       RISCVIOMMUState  iommu;
>   
> @@ -259,7 +258,25 @@ static void riscv_iommu_sys_realize(DeviceState *dev, Error **errp)
>       PCIBus *pci_bus;
>       qemu_irq irq;
>   
> -    qdev_realize(DEVICE(&s->iommu), NULL, errp);
> +    if (s->irq_count < 1 || s->irq_count > RISCV_IOMMU_INTR_COUNT) {
> +        error_setg(errp, "irq-count must be between 1 and %u",
> +                   RISCV_IOMMU_INTR_COUNT);
> +        return;
> +    }
> +
> +    for (unsigned int i = 0; i < RISCV_IOMMU_INTR_COUNT; i++) {
> +        unsigned int avail = (s->iommu.icvec_avail_vectors >> (4 * i)) & 0xf;
> +
> +        if (avail >= s->irq_count) {
> +            error_setg(errp, "icvec-avail-vectors must be less than "
> +                       "irq-count for each interrupt cause");
> +            return;
> +        }
> +    }
> +
> +    if (!qdev_realize(DEVICE(&s->iommu), NULL, errp)) {
> +        return;
> +    }
>       sysbus_init_mmio(SYS_BUS_DEVICE(dev), &s->iommu.regs_mr);
>       if (s->addr) {
>           sysbus_mmio_map(SYS_BUS_DEVICE(s), 0, s->addr);
> @@ -273,8 +290,8 @@ static void riscv_iommu_sys_realize(DeviceState *dev, Error **errp)
>       s->iommu.notify = riscv_iommu_sysdev_notify;
>       s->iommu.msi_enabled = riscv_iommu_sysdev_msi_enabled;
>   
> -    /* 4 IRQs are defined starting from s->base_irq */
> -    for (int i = 0; i < RISCV_IOMMU_INTR_COUNT; i++) {
> +    /* Wired IRQs are defined starting from s->base_irq */
> +    for (unsigned int i = 0; i < s->irq_count; i++) {
>           sysbus_init_irq(sysdev, &s->irqs[i]);
>           irq = qdev_get_gpio_in(s->irqchip, s->base_irq + i);
>           sysbus_connect_irq(sysdev, i, irq);
> @@ -291,7 +308,6 @@ static void riscv_iommu_sys_init(Object *obj)
>       object_initialize_child(obj, "iommu", iommu, TYPE_RISCV_IOMMU);
>       qdev_alias_all_properties(DEVICE(iommu), obj);
>   
> -    iommu->icvec_avail_vectors = RISCV_IOMMU_SYSDEV_ICVEC_VECTORS;
>       riscv_iommu_set_cap_igs(iommu, RISCV_IOMMU_CAP_IGS_BOTH);
>   }
>   
> @@ -327,6 +343,8 @@ DeviceState *riscv_create_iommu_sys(DeviceState *mmio_irqchip,
>   static const Property riscv_iommu_sys_properties[] = {
>       DEFINE_PROP_UINT64("addr", RISCVIOMMUStateSys, addr, 0),
>       DEFINE_PROP_UINT32("base-irq", RISCVIOMMUStateSys, base_irq, 0),
> +    DEFINE_PROP_UINT32("irq-count", RISCVIOMMUStateSys, irq_count,
> +                       RISCV_IOMMU_INTR_COUNT),
>       DEFINE_PROP_LINK("irqchip", RISCVIOMMUStateSys, irqchip,
>                        TYPE_DEVICE, DeviceState *),
>   };
> diff --git a/hw/riscv/riscv-iommu.c b/hw/riscv/riscv-iommu.c
> index 5209ed2c23..4d6ab6ce5f 100644
> --- a/hw/riscv/riscv-iommu.c
> +++ b/hw/riscv/riscv-iommu.c
> @@ -2716,6 +2716,16 @@ static void riscv_iommu_realize(DeviceState *dev, Error **errp)
>   {
>       RISCVIOMMUState *s = RISCV_IOMMU(dev);
>   
> +    /*
> +     * ICVEC has four 4-bit vector fields; QEMU currently supports up to
> +     * four vectors per interrupt cause (0b11 in each field).
> +     */
> +    if (s->icvec_avail_vectors & ~UINT64_C(0x3333)) {
> +        error_setg(errp, "icvec-avail-vectors must be between 0 and 3 for "
> +                   "each interrupt cause");
> +        return;
> +    }
> +
>       /* Report QEMU target physical address space limits. */
>       s->cap = set_field(s->cap, RISCV_IOMMU_CAP_PAS, s->pas_bits);
>   
> @@ -2880,6 +2890,9 @@ static const Property riscv_iommu_properties[] = {
>       DEFINE_PROP_UINT32("version", RISCVIOMMUState, version,
>           RISCV_IOMMU_SPEC_DOT_VER),
>       DEFINE_PROP_UINT32("pas-bits", RISCVIOMMUState, pas_bits, 0),
> +    /* 4 available vectors per interrupt cause (0b11 in each field). */
> +    DEFINE_PROP_UINT64("icvec-avail-vectors", RISCVIOMMUState,
> +                       icvec_avail_vectors, 0x3333),
>       DEFINE_PROP_UINT32("bus", RISCVIOMMUState, bus, 0x0),
>       DEFINE_PROP_UINT32("ioatc-limit", RISCVIOMMUState, iot_limit,
>           LIMIT_CACHE_IOT),


