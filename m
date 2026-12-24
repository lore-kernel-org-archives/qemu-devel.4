Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EBC4606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 13:17:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F2lGtsmS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J/6LRF3k
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgigg-00062f-1T; Thu, 24 Dec 2026 08:16:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgiga-00061v-61
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 08:16:51 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgigX-0005GX-NV
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 08:16:47 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BOD3sK6538159
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 13:16:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 3eKrlN9hmKKSa7nw41oJwYzlbc9Hp180pWlomFHF7zc=; b=F2lGtsmSx13ZfLqE
 hguGde9Kpja+tqyqDpjziiGoUWfMF/pBu7ZVaiWpKzTEqic5JPEse1CzSSOsmjha
 r2QAgLughbQ8ggnJk9Gt5srJpACh0SQJ9hlKLBwf4VZn47Rv10MHUBI2CXWzTS/C
 JeMWh63jcAmmajTKLBi8O7FZ58zE2R38guZtxKz++sjlZLxZCOx2GHRBhTEv66RH
 QXMRl5rg/ueb2mreTddxQc2Ly5O3PlUrrmA8PkMxiZMD2XZp3kb0ZxF4aAQ7cDL5
 Tbw7o5x4l87ujBCsJ3wY2Bxb7okyDRUuipip4TaZ6br9Tc1unHflV/HS1UUxxklq
 G0WkXQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfbcuvdj-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 13:16:41 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-56051c3d25dso33577881cf.3
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 05:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798118201; x=1798723001; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=3eKrlN9hmKKSa7nw41oJwYzlbc9Hp180pWlomFHF7zc=;
 b=J/6LRF3kvv5z+IKbegs73mnc6qMylvvFxkFj81LNSe7zEuX76iqcx//91TfVsDrhOH
 ZfiJtEsMd+uOROBsYxy3lamaNlvKrsMhyJRFftmQIYGnR8uzdAc47qZQITSD3KO8XIL4
 hVzFP/HRc6epboTZ0/6v6M1WO6yBj6R3DQy27naTkliCP8+UR8HBt0ditonVKF80w1o9
 BPYVzrj3qBcuxdR5KAS///5nKiNLxzKboJJSAgTtWrR+s1E+slboCBLWOolWeN6t5cxM
 ZFhSKtdEcfqsp6PwEitcH+BRMFN2ni/P5zZ2W7heKuRplcvqIByFBKW5jGljo6EErFa6
 98wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798118201; x=1798723001;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3eKrlN9hmKKSa7nw41oJwYzlbc9Hp180pWlomFHF7zc=;
 b=a7h3irgtMQPRqu4iyhgKM8cEABHDAiv3BI4YGIdlYMUhm744dzje3A5LSIqMpRgL1p
 zt4FjhwoDR1yJ1MepxailQ/oUAglpWX/Bu54tMl/l7LoCVrho7xJNr0fdm2/HPLhJ/+P
 bDF/Z+EH9hHvr3j1Jbsxd7+NNOChnRbYq26M/zYzvR7Pcv4+1lYyrzoPIgG9zFNuzjpU
 I3wJlrevjIm1DhRha0qN9dQgEbuQtY9uqIl+6QIDG7F3471yOFFkqV5ibR5INdqGeKWB
 3ROL/zNpeExvyRuIrYOS1s4PGfFU67nTNXpDW2PCF6CKzfsIeCvIiMhEjPmHYiZjHyKg
 ecLg==
X-Forwarded-Encrypted: i=1;
 AL+hErFgSYBcciVs6BRdOq+xyC0qkqaPzgYRy5fHJjKJQVdzD+WzA4ety/tUZBNnV3ZexLEghzXN2M3X7UoL@nongnu.org
X-Gm-Message-State: AB4q+uE8M7qzNPFSdN8HD2LgVoU0hzWPEvJzx4kOcYgEJOZKBh0qAy0G
 TpYM0DV1o0dNytkuuH7BLCilM/2oczLPDahZhz6l1xkbC8fzxd4uT05/q+cdc8z0DnHrpYhCo7p
 MRFGyyeP0mdZz/JQGsp4i9IfBo/z6qm5pfaESRLpyWZCdi+vPTgON1psvXA==
X-Gm-Gg: AZFdTZeuym5Q1Y+oj9vusg6kTNLmvKpbAA5Ra/knbRuEXLVJpy1oSpr4pLIDSYUtvYr
 W0SpkeZK2/JQml+MbxcAJMWA8S84puTfjgKXdq9Zi8KIMpDqPEv2jB7sWH5aW42O0ELLxuxSHea
 elnUNh3fRbLAqGThlA2wJ9ZTlQ+5uvyAUp6WZu1x/5VdGQno2gQFIVzmSwO62gzL8LXfr1HcUkC
 krRPPFf/QkF22qwWxciTxsbngbM4OqGG9BtBMGCwzulbCbAMmtruIObseVsVbdohcJJGnv3hOoG
 Vszjkx8TKFjaAJk0TJgO2tSqvZmMYNZJbkrOpAfaO7lzANhr4FFNTUOtgfpxxFcmi99bDcczYUe
 oS3yQwsPKJZTzhYeUnvIeMHryDI//VdNBQvJsEFBh1+1s9uwgGddwvuNbxnlDcklLk8rtyK9C0I
 ANVuxH/kHTn2F7oqKsDeNt
X-Received: by 2002:a05:622a:1206:b0:560:7bf3:7726 with SMTP id
 d75a77b69052e-5608f4e197cmr143391361cf.21.1798118200580; 
 Thu, 24 Dec 2026 05:16:40 -0800 (PST)
X-Received: by 2002:a05:622a:1206:b0:560:7bf3:7726 with SMTP id
 d75a77b69052e-5608f4e197cmr143390661cf.21.1798118199971; 
 Thu, 24 Dec 2026 05:16:39 -0800 (PST)
Received: from [192.168.68.102] ([187.101.184.254])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-56092fcebf6sm63203871cf.11.2026.12.24.05.16.37
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 24 Dec 2026 05:16:39 -0800 (PST)
Message-ID: <d3054602-29a5-4958-93ec-8244bfc2da68@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 10:16:35 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] hw/riscv/virt: Add device memory region support
To: Qingwei Hu <qingwei.hu@bytedance.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com, david@kernel.org, mst@redhat.com,
 pbonzini@redhat.com
References: <cover.1798018851.git.qingwei.hu@bytedance.com>
 <4a47d1acd65839f33b2ae4c7de58dd8479ecf89e.1798018851.git.qingwei.hu@bytedance.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <4a47d1acd65839f33b2ae4c7de58dd8479ecf89e.1798018851.git.qingwei.hu@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1MSBTYWx0ZWRfXwZoYRwsj9UGB
 hCrtdcX9OK+aui7UHYXQHkwp+epgLO6QjbTW89SDgDYZMa6pAgZlU6nHdFPKqUZuGMX9G/Cg69l
 kygwTiAZ4DvvrMq08xY3ucSUkbE6EyA=
X-Proofpoint-ORIG-GUID: RdpIjV3e9B9lz6G2jeohNvn2njzXRJGL
X-Proofpoint-GUID: RdpIjV3e9B9lz6G2jeohNvn2njzXRJGL
X-Authority-Analysis: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b2d1b39 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=qAKiuLvaSKVNwkkSVXEQxw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=968KyxNXAAAA:8 a=ptmV6Ov9DGWqPZdjmOgA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1MSBTYWx0ZWRfX9Hm9KrZMJErz
 9VL7Zv28+D5YHSrQqrcgD1DbN+xNXg+AZnV4kNh8A47E3/wfo/0SjXT/3e/xE/H8MAg7H9Nd7UW
 cbtey+fV5AoWtZ3ViQUwT6k7k2nZBVYvCRolQ3qgS5vLVJ0cwmOvoVOxoEcvfGHbfmXk7i9oGkM
 i2L4+Ag/iU2xQEFRNC6XD7m4v/eQ2Kv3oARTRF5MiPURXJjSUJ/LQ1WmDunXgkiG6pDoUzb8ChL
 veDpALxj/8Le38Xbvy4GkRadq92AtYebSdxZ2u9kzzbO4OIdT9uDo0sjT3FthvpKL5/Jt5SBTo3
 5FBVVnXyjkLYErOByjCdgrAxF8C3z1WZVw036os1ueiVbabet4qrFm/zlwf4hsWEF9ab5LQBktM
 8e2nIofnyBW0o9k3ParTiBMs0GxJeh9PmHCwEpbihGVP1cdVGw+U1iw9w4Rhfa2eenisP86PUGl
 5AmZjLzwKelDEqKapzg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240051
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/23/2026 7:04 AM, Qingwei Hu wrote:
> Reserve space for memory devices above DRAM on RV64. Calculate the
> 1 GiB-aligned base and the size in virt_get_device_memory_range(),
> including 1 GiB of alignment space per slot as on PC.
> 
> Have virt_init_device_memory() validate the RAM and device memory
> ranges and return the end of memory. Account for slot padding and
> base alignment when checking the limit. On RV64, reserve space for
> the high PCIe MMIO window within the 56-bit physical address space
> and align the window above the returned end address.
> 
> AI-used-for: code
> Signed-off-by: Qingwei Hu <qingwei.hu@bytedance.com>
> ---

LGTM overall.  A few nits:


>   hw/riscv/Kconfig |  1 +
>   hw/riscv/virt.c  | 60 ++++++++++++++++++++++++++++++++++++++++++++----
>   2 files changed, 57 insertions(+), 4 deletions(-)
> 
> diff --git a/hw/riscv/Kconfig b/hw/riscv/Kconfig
> index ccdd27d250..8046745f79 100644
> --- a/hw/riscv/Kconfig
> +++ b/hw/riscv/Kconfig
> @@ -56,6 +56,7 @@ config RISCV_VIRT
>       select DEVICE_TREE
>       select RISCV_NUMA
>       select GOLDFISH_RTC
> +    select MEM_DEVICE
>       select PCI
>       select PCI_EXPRESS_GENERIC_BRIDGE
>       select PFLASH_CFI01
> diff --git a/hw/riscv/virt.c b/hw/riscv/virt.c
> index ca4d5bc05b..4a61e1be5b 100644
> --- a/hw/riscv/virt.c
> +++ b/hw/riscv/virt.c
> @@ -19,6 +19,7 @@
>    */
>   
>   #include "qemu/osdep.h"
> +#include "qemu/bitops.h"
>   #include "qemu/units.h"
>   #include "qemu/error-report.h"
>   #include "qemu/guest-random.h"
> @@ -57,6 +58,7 @@
>   #include "hw/pci/pci.h"
>   #include "hw/pci-host/gpex.h"
>   #include "hw/display/ramfb.h"
> +#include "hw/acpi/acpi.h"
>   #include "hw/acpi/aml-build.h"
>   #include "qapi/qapi-type-infos-common.h"
>   #include "hw/virtio/virtio-iommu.h"
> @@ -715,6 +717,55 @@ static void virt_machine_done(Notifier *notifier, void *data)
>       }
>   }
>   
> +static void virt_get_device_memory_range(RISCVVirtState *s,
> +                                         hwaddr *devmem_base,
> +                                         ram_addr_t *devmem_size)

I suggest changing the function to use a MachineState *ms instead of RISCVVIRTState,
while adding a new 'hwaddr ram_base' parameter to get the s->memmap[VIRT_DRAM].base
val.  It makes the code generic enough to be reused later by other machines.


> +{
> +    MachineState *ms = MACHINE(s);
> +    ram_addr_t size;
> +    hwaddr addr;
> +
> +    size = ms->maxram_size - ms->ram_size;
> +    addr = ROUND_UP(s->memmap[VIRT_DRAM].base + ms->ram_size, GiB);
> +
> +    /* Allow for up to 1 GiB alignment per memory slot. */
> +    size += ms->ram_slots * GiB;
> +
> +    *devmem_base = addr;
> +    *devmem_size = size;
> +}
> +
> +static hwaddr virt_init_device_memory(RISCVVirtState *s, hwaddr mem_limit)
> +{
> +    MachineState *ms = MACHINE(s);
> +    const hwaddr ram_base = s->memmap[VIRT_DRAM].base;
> +    hwaddr devmem_base;
> +    ram_addr_t devmem_size;
> +
> +    if (MAX(ms->ram_size, ms->maxram_size) > mem_limit - ram_base) {
> +        error_report("maxmem leaves no room for high PCIe MMIO");
> +        exit(EXIT_FAILURE);
> +    }
> +    if (ms->maxram_size <= ms->ram_size) {
> +        return ram_base + ms->ram_size;
> +    }


I am not aware of any case where ms->maxram_size will be smaller than ms->ram_size.
Care to give an example?



> +
> +    if (ms->ram_slots > ACPI_MAX_RAM_SLOTS) {
> +        error_report("Unsupported number of memory slots: %" PRIu64
> +                     " (maximum: %d)", ms->ram_slots, ACPI_MAX_RAM_SLOTS);
> +        exit(EXIT_FAILURE);
> +    }
> +
> +    virt_get_device_memory_range(s, &devmem_base, &devmem_size);
> +    if (devmem_size > mem_limit - devmem_base) {
> +        error_report("maxmem and slots leave no room for high PCIe MMIO");
> +        exit(EXIT_FAILURE);
> +    }
> +
> +    machine_memory_devices_init(ms, devmem_base, devmem_size);
> +    return devmem_base + devmem_size;
> +}
> +
>   static void virt_machine_init(MachineState *machine)
>   {
>       RISCVVirtState *s = RISCV_VIRT_MACHINE(machine);
> @@ -877,11 +928,12 @@ static void virt_machine_init(MachineState *machine)
>           virt_high_pcie_memmap.base = VIRT32_HIGH_PCIE_MMIO_BASE;
>           virt_high_pcie_memmap.size = VIRT32_HIGH_PCIE_MMIO_SIZE;
>       } else {
> +        const hwaddr mem_limit = BIT_ULL(56) - VIRT64_HIGH_PCIE_MMIO_SIZE;

Instead of BIT_ULL(56) please add a macro with a meaningful name.


Thanks,
Daniel
> +        hwaddr mem_end = virt_init_device_memory(s, mem_limit);
> +
>           virt_high_pcie_memmap.size = VIRT64_HIGH_PCIE_MMIO_SIZE;
> -        virt_high_pcie_memmap.base = s->memmap[VIRT_DRAM].base +
> -                                     machine->ram_size;
> -        virt_high_pcie_memmap.base =
> -            ROUND_UP(virt_high_pcie_memmap.base, virt_high_pcie_memmap.size);
> +        virt_high_pcie_memmap.base = ROUND_UP(mem_end,
> +                                              VIRT64_HIGH_PCIE_MMIO_SIZE);
>       }
>   
>       /* register system main memory (actual RAM) */


